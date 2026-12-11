# Map partitioning: how it works, how we test it, where we are

This is a write-up of the map tick work: what the partitioned map update does, which numbers the server reports, how the bot tests are run, what came out of them, and what the hardware we test on can and cannot tell us. If you're about to touch `Map.cpp` around the fan-out, read this first. It'll save you a few evenings.

The long version with every build and every dead end is in the local journal (`ARGUSCORE_FIXES.md`, the Map Partitioning sections at the end). This file is the short tour.

## The problem in one paragraph

Stock TrinityCore updates one `Map` on one thread. Maps run in parallel with each other, but everything inside a map is single-threaded. That's fine for dungeons. It's not fine for a continent with a few thousand players on it, because then Kalimdor is one thread doing all the work while the other 15 cores watch. Here's what that looks like on our test box. Same binary (pb-build53), 4000 bots on Kalimdor, one world (no layering), same start positions, network simulation on, measured 2026-12-10:

| | Partitioning off (one thread per map) | Partitioning on |
|---|---|---|
| Kalimdor map tick | 3288 ms | 225 ms |
| Whole world tick | 3680 ms | 250 ms |
| Bots logged in after 7 min | 3462 of 4000 | 4000 of 4000 |
| CPU | 13% (one thread at 91%, the rest idle) | 39%, spread over all threads |

With it off, a 3.3 second tick means every step, spell and mob reaction lands seconds late, and even logging in stalls because the login waits on that same map thread. That's the gap this whole thing is about.

### Old TrinityCore model vs ArgusCore at 550 players

The same comparison at a smaller size, this time also with the players spread over the world, and with RAM and CPU. "Old TrinityCore" here is the plain stock model: partitioning off and `MapUpdate.Threads = 1`, so every map is updated one after the other on one thread. Same binary (pb-build57), traffic simulation on, 2 minute steady window, measured 2026-12-10:

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/tick-old-trinitycore-vs-partitioning-dark.svg">
  <img alt="World tick, old TrinityCore model vs ArgusCore partitioning" src="images/tick-old-trinitycore-vs-partitioning.svg">
</picture>

| 550 bots | Old TrinityCore, on Kalimdor | ArgusCore, on Kalimdor | Old TrinityCore, spread | ArgusCore, spread |
|---|---|---|---|---|
| World tick | 127 ms | **31 ms** | 385 ms | **23 ms** |
| Slowest map tick | 121 ms (Kalimdor) | 30 ms (Kalimdor) | 82 ms (Northrend) | 20 ms (Broken Isles) |
| Bots that got in | 550 | 550 | **478** (72 logins didn't complete) | 550 |
| CPU, whole machine | 8% | 27% | 8% | 54% |
| worldserver RAM | 10.1 GB | 10.6 GB | 28.4 GB + 2.1 GB swap | 28.8 GB + 2.2 GB swap |

What the table says:

- **On one map** the old model has one thread doing all of Kalimdor; ArgusCore splits it over the cores. 4x faster tick for 3x the CPU, which is the point: the CPU was there, the old model just couldn't use it.
- **Spread out it's worse for the old model,** because with one map thread the eight continents are updated one after the other. The world tick is the *sum* of all map ticks (42 + 62 + 51 + 82 + 5 + 18 + 80 + 28 ms), and logins wait on it, so some never finished. ArgusCore runs the maps in parallel (`MapUpdate.Threads = 8`), so the world tick is about the *slowest* map instead. At 69 bots per continent the partitioning itself barely kicks in (`MinPopulationForFanout = 50`); this gain is mostly the parallel maps.
- **The CPU number goes up, and that's good.** Same work, done on more cores at once, so it finishes sooner. The higher spread CPU also includes the bot AI running on the workers (~63 ms of CPU per tick), which real players don't cost the server.
- **RAM is the same in both models** (within 0.5 GB). Partitioning costs CPU bookkeeping, not memory. What decides RAM is how much of the world is loaded, see Memory.

## How the partitioned update works

All of this sits behind `Map.Partitioning.Enabled` (off by default). With it off, the code path is the old one, byte for byte in behaviour.

When it's on and a map is listed in `Map.Partitioning.MapIds` with enough players (`MinPopulationForFanout`), the map tick is split up like this:

1. **Prepare (serial).** Every player is an *anchor*. For each anchor we work out its footprint: the grids it can touch this tick (its own grid plus view distance plus the reach of whatever it might do, which is `FanOutReachCells`). Anchors whose footprints overlap end up in the same *component* (union-find in `BuildFanOutPlan`). One component = a bunch of players that can affect each other this tick, so they have to run on the same thread.
2. **Phases.** The map is tiled into a chessboard of `PhaseTileGrids` x `PhaseTileGrids` grid tiles, coloured `PhaseAxis` x `PhaseAxis` (so 9 colours with the default axis of 3). All tiles of one colour run together as one phase. Between two tiles of the same colour there's a gap of `ceil(2 * (reach + 1) / 8)` grids. That gap is the whole safety argument: two slots running at the same time can never write into the same cell. Don't shrink it to make a number look better, it's not a tuning knob.
3. **Fan-out (parallel).** Inside a phase the components are packed onto the worker slots, biggest first (LPT). Each slot updates its players, the creatures around them, their spells, auras, AI, movement.
4. **Cross-slot stuff gets deferred.** If code on a slot wants to touch an object owned by another slot (threat lists, auras on someone else, kill credit, summons...), it doesn't. It checks `Map::IsUnsafeForCurrentThreadToTouch`, captures GUIDs, and queues the operation for the serial barrier with `AddFarSpellCallback`. The replay re-resolves the GUIDs and runs it single-threaded. `GuardAndDeferCrossPartitionPair` is the helper for new guards.
5. **Relocation.** Movement is gathered on the workers and replayed afterwards (visibility, cell moves). The replay can run in parallel too (`ParallelRelocationReplay`), using the same phase scheme.
6. **Serial tail.** The rest of `Player::Update` that isn't safe to split up, sending, bookkeeping.

The cost of one fan-out is basically **the sum over the 9 phases of the slowest slot in each phase**. The server now reports exactly that (`map_fanout_critical_us`), and that number is what you should look at, not the average.

### Things that helped a lot (and why)

Roughly in the order we found them:

- **Bots can skip building packets.** A bot has no client, so everything sent to it was built and then thrown away. With `WorldSession::SkipsClientPackets()`, `Object::BuildFieldsUpdate`, `UpdateVisibilityOf` and the visibility notifier skip that work but still keep the bot's set of known GUIDs exact, so every visibility decision stays the same. The send phase went from 12 ms to 1.6 ms. Careful though: a real player *does* pay that cost, so a run with skipped packets makes the server look better than it is. For capacity numbers, turn on `PlayerBots.SimulateClientTraffic` (see "Making bots cost what players cost" below).
- **Bot AI on the workers.** Bots think on the slot that owns them (`PrepareWorkerDrive` -> `DriveOnWorker` returns Done / Idle / Serial). Anything that needs an object from another slot says "Serial" and runs on the world thread instead. At 4000 bots, 99.97% of the thinking now happens on workers. Healers too: if the ally they want to heal belongs to another slot, they fall back to serial.
- **Behaviour polling once a second.** Invites, queues, duels and LFG state were polled on every 200 ms think. Now it's once a second, with a random offset per bot.
- **Reader-biased locks** (`ReaderBiasedSharedMutex.h`). The object store lock and the dynamic tree lock were `std::shared_mutex`. With 16 threads hammering read locks, the lock's cache line bounced between cores all day (5.5% of CPU in `pthread_rwlock`). The new lock gives each thread its own reader counter on its own cache line, and the writer waits for them to drain. **It is not recursive**: taking a read lock twice on the same thread deadlocks if a writer shows up in between. That's why `HashMapHolder<Player>` still uses the old one (it's read recursively under the save-all loop).
- **Same-cell player moves on the slot.** A player moving inside its own cell (no vehicle, no water, owned by this slot) is applied right away instead of being deferred to the barrier. Cell changes and anything with water still get deferred.
- **Bot visibility as a flag.** Forced visibility updates for bots (resurrect, teleport) just set the notify flag. The next relocation pass on the workers handles it.
- **`BuildFanOutPlan` without hash maps.** It runs 18 times a tick (9 fan-out phases + 9 replay phases), serially. Group ids and component roots are dense indices, so vectors do the job. It also skips link footprints that fall inside the anchor's own rectangle.

### Things that didn't work (so you don't redo them)

- **Smaller gap / smaller reach.** Reach 3 would allow a gap of 1 grid and a 16-phase scheme with a much shorter critical path on paper (398 vs 562 anchors). But some spell area searches go out to ~140 yd, outside what reach 3 covers, and we had two crashes from exactly that before. Not doing it.
- **Other tilings.** 1x3, 1x4, 1x5, 2x4, 3x3, adaptive greedy colouring: none beat the plain 3x3 chessboard on the real bot positions. We simulated all of them, the scripts are referenced in the journal.
- **Cell-sized instead of grid-sized footprints.** Same components. The footprints are wider than a grid anyway.
- **Moving `RegenerateAll` to the worker part.** It's 37% of the serial player rest, but moving it changes the order of regen vs. pending-cast retry vs. melee inside one tick. That's a gameplay change, so it stays where it is for now.

The honest conclusion: **the scheduling is about as good as it gets**. What's left in the fan-out is the work of the densest crowds themselves (the densest grid in our test has 54 bots in it). The next gains have to come from making each player cheaper, not from shuffling them around.

## What the server reports

With `Metric.Enable = 1` the map tick sends a lot of numbers to InfluxDB. The ones you'll actually use:

| Metric | What it tells you |
|---|---|
| `map_update_time_diff` | The map tick. This is what players feel. |
| `world_update_time_total` | The whole world tick (sessions + maps + BG/LFG). |
| `map_fanout_parallel_us` | Wall time of the whole fan-out. |
| `map_fanout_critical_us` | Sum over phases of the slowest slot. The real floor of the fan-out. |
| `map_fanout_balanced_us` | What the fan-out would cost with perfect balancing. If critical is way above balanced, one crowd is holding everyone up. |
| `map_fanout_single_component_critical_us` | The part of the critical path where the slowest slot held a single component. If this is ~ the critical path, packing can't help you, only cheaper work can. |
| `map_fanout_largest_component` | Biggest group of players that had to run on one thread. |
| `map_fanout_components`, `_slots_used`, `_slot_busy_us` | How the work was spread. |
| `map_fanout_deferred_ops` | How much got pushed to the serial barrier. |
| `map_fanout_searches_beyond_reach`, `_foreign_cell_accesses` | Safety alarms. Should be zero or very close. If they climb, something is reaching outside its proven area. |
| `map_relocation_gather_us`, `_replay_us`, `_collect_us` | The movement/visibility pipeline. |
| `map_fanout_prepare_us` | Classifying players and building the plan. |
| `map_update_player_rest_ms` | The serial part of `Player::Update`. |
| `map_update_send_objects_ms` | Building and sending update packets. |

Two warnings about reading them:

- **Don't compare single runs on the raw tick.** The per-tick work depends a lot on how the bots happen to cluster. Before we fixed the start positions, the same binary measured 168 ms on one run and 222 ms on the next. Compare per unit of work (gather time per mover, slot busy per anchor) at the same minute after the ramp.
- **The first ~6 minutes are warm-up.** Bots spread out, pull mobs, die, resurrect. The load keeps growing for a while after the ramp ends.

## The bot test

The bots come from `mod-playerbots` (its own repo, next to the core). They're real server-side players with a fake session: they log in through the normal login path, walk around, pull mobs, fight, cast spells, loot, heal each other, die, resurrect, group up, queue. That matters, because a test with bots standing still tells you nothing. In a typical 6 minute window at 5000 bots we see about 528k spell casts, 60k kills and 26k loots.

How a run goes (`~/bench.sh <tag> [bots] [steady seconds]` on the dev VM):

1. Stop the server cleanly.
2. Put every bot character back where it stood in the snapshot (`characters.bench_positions`, a dev-VM-only table taken on 2026-12-09). Without this, every run starts from wherever the last one ended and you're comparing apples to pears.
3. Install the freshly built `worldserver`, start it. Tested binaries are kept in `~/bins/` so we can go back and re-run an old build.
4. `.bot spawn <n> 1` spawns them on Kalimdor. Wait for all of them to be active (with a cap so a run never hangs forever; whole runs are kept under 15 minutes).
5. Let it run for the steady window (default 300 s), averaging the metrics over the last minutes.
6. Measure whole-machine CPU over 30 s and print the busiest threads.
7. Grep the log for asserts, slot violations and crashes.

For digging deeper, we profile with `perf record --call-graph dwarf` on the running binary and attribute samples per function. One thing that cost us time: profile the binary that's actually running. The bench copies a new one in each run, and the old symbols stop resolving.

Login also got fixed along the way (more about login further down). Not every bot used to make it in (3600 to 3750 of 4000), because the manager sent the login before the character list had come back, so the server refused it. Now the login only goes out after the list arrives. 4000/4000 and 5000/5000 log in, and no sessions were lost in any of the later runs.

## Making bots cost what players cost

A bot is cheaper than a real player in one way and more expensive in another, and both skew the numbers:

- **Cheaper:** no packets. A real player gets every update built, framed, compressed and pushed through a socket. With `PlayerBots.SimulateClientTraffic = 1` the bot session builds all of its packets like a real one (`SetBotBuildsClientPackets`), and the module hands them to its own little network pool. That pool has `Network.Threads` threads, frames the packets like `WorldSocket`, zlib-compresses anything over 1 KB like the real thing, and then drops the bytes instead of writing to a socket. It reports `bot_traffic_packets`, `bot_traffic_bytes` and `bot_traffic_busy_us`. At ~5500 active bots that was around 35k packets/s and 3.6 MB/s.
- **More expensive:** the bot AI. A real player's brain runs on their own PC; the bot's runs on our server. The module reports what that costs, `bot_ai_world_us` (on the world thread) and `bot_ai_worker_us` (on the fan-out slots), so you can take it out of the result. At ~5500 bots it's about 0.9 s of CPU per second, mostly on the workers.

So "what would real players cost" is roughly: tick with traffic simulation on, minus the bot AI time. All the core gives the module for this is generic hooks on `WorldSession` (`SetBotBuildsClientPackets`, `SetBotUserData`). The simulation code itself lives in `mod-playerbots`, not in the core.

## Results

All on the same VM, bots on Kalimdor, no traffic simulation (bots skip packets), Map/World = average tick in ms at steady state.

| Build | Bots | Map | World | CPU used | What changed |
|---|---|---|---|---|---|
| pb-build37 | 3870 | 328 | 380 | 58% of 8 | bot AI on workers, 8 vCPUs |
| pb-build38 | 3747 | 231 | 269 | 35% of 16 | same binary, 16 vCPUs |
| pb-build39 | 3594 | 163 | 192 | | no packets for bots, parallel collect |
| pb-build40 | 4000 | 193 | 232 | 37% | all bots log in now (more load) |
| pb-build43 | 4000 | 215 | 250 | | same-cell moves on slot, poll throttle |
| pb-build44 | 4000 | 175 | 193 | 39% | healers on workers, bot visibility flag |
| pb-build46 | 4000 | 168 | 186 | 42% | fixed start positions, dynamic tree lock, plan without hash maps |
| pb-build47 | 5000 | ~410 | ~430 | 38% | one Kalimdor, no layering |
| pb-build47 | 5000 | ~200 per layer | 240 | 78% | layering, 1000 players per layer |

### About the layering number

The 240 ms looks great, but be honest about it when you quote it. With layering on, 5000 bots and a cap of 1000 per layer, the server runs about five separate copies of Kalimdor. Players on different layers **don't see each other**: no fighting, no grouping, nothing. Groups get put on the same layer when they form, so party members still see each other.

So part of that improvement is real (the server finally uses most of the CPU instead of 38% of it), but most of it is that each copy is much less crowded. That's a trade-off in gameplay, not faster code. Layering is a legit production setting (the shipped default is 400 per layer), but **"5000 players in one world" is still at ~430 ms**. That's the number to beat, and from now on it's the main benchmark.

At 5000 without layering, the slow part is the starting zones. New characters pile up there and the biggest component hit 213 to 352 bots, all running one after another on one thread while the other cores wait.

### Players spread over the whole world

The Kalimdor runs answer "how many people fit in one crowded world". The other question is what happens when people are everywhere. `.bot spread <n>` hands bots out in rounds of 50 to every map in `PlayerBots.SpreadMapIds` (the eight continents by default). `~/ramp.sh [step] [minutes]` adds a step at a time, waits for everyone to be in, measures 20 s (CPU, world tick, worst map, RAM, swap, character DB queue), and stops at 300 ms, low RAM, more than 1 GB of swap, or the time limit.

pb-build53, traffic simulation on, 32 GB VM, 100 bots per step:

| Bots | World tick | Worst map | CPU | RAM used | Swap |
|---|---|---|---|---|---|
| 100 | | | | 14.4 GB | 0 |
| 200 | 11 ms | 10 ms | 29% | 23.3 GB | 0 |
| 300 | 19 ms | 14 ms | 28% | 25.7 GB | 215 MB |
| 400 | 34 ms | 17 ms | 45% | 27.7 GB | 366 MB |
| 500 | 22 ms | 19 ms | 58% | 29.3 GB | 593 MB |
| 600 | 25 ms | 21 ms | 58% | 29.5 GB | 1.4 GB, stopped |

The tick is fine the whole way. The box just runs out of RAM.

The same picture with a fixed 550 and a recorder that samples RAM, tick and CPU every 10 s (pb-build57, 2026-12-10): 550 spread bots end at 23 ms world tick and 54% CPU, but 28.8 GB of RAM plus 2.2 GB in swap. 700 spread got to 578 bots before the RAM guard stopped it, 4000 spread to 762. The same 550 or 700 on Kalimdor alone: 10.4 to 10.6 GB, 31 to 37 ms. Which brings us to...

## Memory

Short version: **memory follows how much of the world is loaded, not how many players are online.**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/ram-550-one-map-vs-spread-dark.svg">
  <img alt="Server RAM while 550 bots log in" src="images/ram-550-one-map-vs-spread.svg">
</picture>

Same 550 bots, same binary. On Kalimdor the RAM curve flattens after the first ~200, because new bots land in areas that are already loaded: 10.2 GB at the end. Spread over eight continents almost every bot opens new ground, and the curve keeps climbing until the VM is full: 27.1 GB at the end of login, plus 2.2 GB pushed into swap. Per bot that's ~19 MB on one map vs ~50 MB spread, and the spread number is still rising when the RAM runs out.

- Fresh server after startup: ~2.7 GB.
- A heap profile (heaptrack on a build with `-DNOJEM=1`, because heaptrack can't see into the bundled jemalloc) with 60 bots on Kalimdor: 7.7 GB peak heap, of which **4 GB is navmesh tiles** (`MMapManager::loadMap`). The rest is mostly the creatures and gameobjects of the loaded grids, and the DB2 stores.
- Every grid (533 yd square) someone is near loads its navmesh tile, terrain, vmap and its spawns, and stays loaded for `GridCleanUpDelay` (5 minutes) after the last player leaves. On disk the terrain data alone is ~10.7 GB (7 GB navmesh, 2.7 GB vmaps, 1 GB maps), and the creatures come on top.
- One player alone in an area costs ~115 MB of world around them. Players in the same area share it. In the ramp above, the first 100 scattered bots cost ~11 GB, and later ones only ~30 MB each, because they increasingly land in areas that are already loaded.

### All of a continent loaded

To get the ceiling, we loaded every grid of every continent (`.debug loadcells <map>` with `GridUnload = 0`, one bot per continent so the maps exist, fresh server for each batch so swap doesn't skew it):

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/ram-per-continent-fully-loaded-dark.svg">
  <img alt="Extra RAM per continent, every grid and navmesh tile loaded" src="images/ram-per-continent-fully-loaded.svg">
</picture>

| Continent | Extra RAM, fully loaded | Creatures in the world DB | Navmesh on disk |
|---|---|---|---|
| Broken Isles (1220) | 10.4 GB (8.6 GB + 1.8 GB that went to swap) | 27,593 | 270 MB |
| Draenor (1116) | 9.4 GB | 1,399 | 365 MB |
| Eastern Kingdoms (0) | 7.9 GB | 53,796 | 400 MB |
| Kalimdor (1) | 7.2 GB | 54,255 | 478 MB |
| Pandaria (870) | 2.1 GB | 555 | 191 MB |
| Northrend (571) | 1.4 GB | 35,752 | 302 MB |
| Outland (530) | 1.2 GB | 30,973 | 297 MB |
| Argus (1669) | 0.4 GB | 5,269 | 114 MB |
| **All eight** | **~40 GB, plus ~6.5 GB base = ~46 GB** | | 2.4 GB |

Two things stand out:

- **It's the terrain, not the creatures.** Outland has 31k creatures and costs 1.2 GB; Draenor has 1.4k and costs 9.4 GB. The new continents (Draenor, Broken Isles) have far more detailed terrain and building models than the old ones, and that's what fills the RAM.
- **Pandaria and Draenor are nearly empty in the world DB** (555 and 1,399 creatures, against 30k to 54k on the other big continents). With their real spawns they'd cost more. That's a content gap on its own.

So all eight continents fully loaded need **~46 GB** on their own, more than this 32 GB VM has.

### Everything else: dungeons, raids, battlegrounds

**This part is an estimate, not a measurement.** Instance maps only exist while a group is inside, so they can't be preloaded the same way. What we have is their size on disk and their spawns, and the continents tell us how disk size turns into RAM:

| Map type (client Map.db2) | Maps | Navmesh on disk | Creatures in the DB |
|---|---|---|---|
| Other open-world maps (garrisons, class halls, phased copies, small zones) | 282 | 985 MB | (part of 235k) |
| Dungeons | 121 | 865 MB | 24,863 |
| Raids | 41 | 654 MB | 13,296 |
| Battlegrounds | 18 | 215 MB | 1,698 |
| Arenas | 12 | 80 MB | 3 |
| Scenarios | 143 | 1,719 MB | 256 |

On the continents, RAM came out at about 17x the navmesh size on disk on average (from 3.5x on Argus to 38x on the Broken Isles). Terrain and navmesh are loaded once per map id and shared by every instance of that map; each extra copy of a dungeon only adds its creatures and objects, which on Outland cost at most ~30 KB each.

| Scenario | Estimated RAM |
|---|---|
| All 8 continents fully loaded (measured) | ~46 GB |
| + every other map loaded at once (4.5 GB navmesh x ~17) | +~75 GB (anywhere from ~16 to ~170 GB), ~120 GB total. Never happens in practice. |
| Busy realm: all continents loaded, ~50 different instance maps running at once (~150 MB each), a few copies of the popular ones | ~55 GB |

What to take from it: **64 GB is the minimum for a full realm with the whole open world in use, 96 GB is comfortable.** Below that the open world has to be partly unloaded (which `GridCleanUpDelay` does on its own), and the player limit should follow the RAM, not the CPU.

### Grid unload delay

We thought about unloading grids after 1 minute instead of 5. We kept 5: people walking along a grid border, or coming back out of a dungeon, would keep reloading the same tiles, and that hitch is worse than the RAM.

One bot-only thing that inflated memory: bots used to log in at their old spot and then get teleported, so each one loaded two areas. Now the module writes the target position into the character before login, so they log in where they should be, like a player logging in where they logged out. That took 100 spread bots from 20 GB to 14.4 GB.

What this means in practice: on 32 GB a playerbase spread evenly over all continents tops out around 500 to 600 (550 spread measured at 28.8 GB plus 2.2 GB swap), with the CPU at about half. Real players clump (cities, hubs, quest areas), so they fit better than evenly spread bots. More RAM moves the limit back to the CPU.

## Login

The 10k spread runs made logins crawl, and some of what we found hit real players too:

- **Battle.net service calls by name hash got no answer.** The client can call a service by either of two hashes. The world server only registered one, so the call by the other one was never answered and the client sat on its ~25 s timeout before entering the world. `WorldserverServiceDispatcher::AddService` now registers both. That was most of the "30 seconds to log in" on an empty server.
- **Missing auth DB indexes.** `battlenet_accounts.email` / `LoginTicket` and the battle pet tables were full scans on every login (`sql/updates/auth/master/2026_12_09_00_auth.sql`). The login DB queue went from 60 to 120 down to 0 to 3.
- **`Player::LearnSkillRewardedSpells`** walked the whole SkillLineAbility store for every skill of every player at login. It now uses the per-skill lookup, same entries in the same order.
- **Navmesh tile join.** Loading a tile links it to its neighbours (`dtNavMesh::connectExtLinks`), which compared every border edge to every poly of the neighbour. Detour now builds a per-side index of the portal edges first. Same links in the same order (checked on all 625 maps), Broken Isles went from 3.9 s to 0.75 s to load, the worst single tile from 108 ms to 9 ms. Before this, bots pouring into new areas could freeze the world long enough for the freeze detector to kill the server.
- **Realm address.** `SMSG_CONNECT_TO` uses `realmlist.address` / `localAddress`. If that's 127.0.0.1 and the client isn't on the same box, the instance connection fails and the client falls back after ~3 s. Set it to the address clients actually use.

### Is there a queue?

Two different things:

- `Login.MaxProcessingTimePerTick` is a throttle: only so much login work per tick, so a burst of logins can't freeze the server. People over the budget just wait longer on "connecting", without a position.
- `PlayerLimit` is the real queue with a position, like retail. It's off (0) by default. Set it a bit below what the ramp says your box can hold (around 500 on our 32 GB VM for spread-out players), so extra people wait in line instead of making everyone lag.

## The hardware we're testing on

Keep this in mind before you compare our numbers to anything else.

| | |
|---|---|
| CPU | Intel Xeon E5-2630 v4, 2.2 GHz base / 3.1 GHz turbo. Broadwell, released 2016. |
| Cores | The VM has 16 vCPUs. The host has 10 real cores (20 threads) and shares them with 7 other VMs. |
| Memory | 32 GB for the VM (it was 22 GB for the Kalimdor runs above, where 5000 bots put 2.2 GB into swap), plus 4 GB swap. |
| Disk | 148 GB, nearly full (2.9 GB free on 2026-12-10). |

What that means:

- **Single-core speed is low.** A current desktop or server CPU does roughly twice the work per core. The one-world case (430 ms) is mostly limited by one crowded component on one core, so it scales almost directly with per-core speed. My guess, not measured: a modern 8 to 16 core box would run the same test at about half the tick.
- **16 vCPUs isn't 16 cores.** Two vCPUs on the same physical core give you a lot less than twice the throughput, and the other VMs on the host take their share when they're busy. In the layered run we're at 78%, which on this host is basically full.
- **Swap causes random spikes.** When the server touches a page that went to swap, that thread waits for the disk. On a box with enough RAM those spikes just aren't there. With players spread over the world, RAM is the first limit on this VM (see Memory).

The good news is that everything we've fixed so far was real work removed or spread out, so it helps on any machine. We keep testing on this VM on purpose, so builds stay comparable with each other. Just don't read our absolute milliseconds as "what the server can do". Read them as "what it does on an 11 year old CPU in a shared VM".

## Config used in the tests

```
MapUpdate.Threads = 8
Map.Partitioning.Enabled = 1
Map.Partitioning.MapIds = "0:4x4,1:4x4,530:4x4,571:4x4,870:4x4,1116:4x4,1220:4x4,1669:4x4"
Map.Partitioning.MinPopulationForFanout = 50
Map.Partitioning.PhaseAxis = 3
Map.Partitioning.PhaseTileGrids = 2
Map.Partitioning.FanOutReachCells = 5
Map.Partitioning.ParallelRelocationReplay = 1
Layer.MaxPlayersPerLayer = 1000      # 1000000 for the one-world and spread runs
Network.Threads = 4
GridCleanUpDelay = 300000
PlayerBots.MaxBots = 10000
PlayerBots.SimulateClientTraffic = 1 # 0 for the Kalimdor table above
PlayerBots.StartsPerTick = 30
PlayerBots.MaxLoginsInFlight = 200
PlayerBots.SpreadMapIds = "0,1,530,571,870,1116,1220,1669"
```

The `.conf.dist` defaults are more conservative (tiles of 4 grids, reach 9). Reach 5 with 2-grid tiles is what we run on the dev box. It's covered by the same gap rule, but it has had less mileage than the defaults.

## Bugs the bots found along the way

Running thousands of bots that actually play turns up gameplay bugs nobody hits alone:

- **Fixed:** `SpellScript::IsHitCrit` never found the target for spells with travel time (Arcane Shot, Incinerate, Judgment...), so every crit-dependent effect of a missile spell silently never fired. It also had an `ASSERT` that took the whole server down. Fixed, and the error count dropped from hundreds per run to zero.
- **Open:** "possible infinite proc loop" on the rogue procs: Deadly Poison, Crippling Poison, Main Gauche and Swordplay. Between a few hundred and ~2000 log lines per run, depending on how many rogue bots are fighting.
- **Open:** "Unknown type pet 78116 is summoned by player class 8", the mage Water Elemental, ~400 to 600 per run.
- **Open:** `CastSpell: unknown spell 117197` (~1400 per run), unknown item spell 28414 (~1400), and Shadowform (232698) triggering the unknown spell 210195 (~270).
- **Open:** missing `gameobject_loot_template` / `spell_loot_template` / `item_loot_template` rows and ~1800 empty spawn pools, logged once at startup.

None of these change between partitioning on and off; they're content and spell data bugs the bots happen to hit.

## What's next

1. Memory per loaded area. The terrain of the new continents (Draenor, Broken Isles) is what fills the RAM; navmesh was half the heap in the heaptrack run. That's the first place to look, measuring before touching anything in the pathfinding.
2. The character DB queue climbs into the thousands under heavy bot load. Part of that is bots being re-geared and re-levelled when they move to a new continent (a bot thing), but it needs a proper look.
3. Make each player in a crowd cheaper. The densest components are the floor now, so per-anchor work (area searches, aura target updates, visibility) is where the time is.
4. Chip away at the serial map-thread work: relocation replay (~12 ms), player rest (~10 ms), plan building (~10 ms), bookkeeping (~7 ms) per tick at 4000.
5. A barrier-free schedule (a component only waits for the earlier-phase components it actually overlaps) would take ~16% off the fan-out on paper. In progress behind `Map.Partitioning.PipelinedPhases` (off by default): step A (per-tick task ids, cell visit stamps) and step B (all phase plans built up front) are done and showed no extra deferrals or spills at 4000 bots; step C, the scheduler that actually drops the waits, is next.
6. Re-run the Kalimdor table with traffic simulation on, so the one-world numbers include the network cost too.
