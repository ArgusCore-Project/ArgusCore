# Contributing to ArgusCore

So, you want to contribute? Great!
Contributing is not only about creating fixes, but also reporting bugs. Before reporting a bug, please make sure you are using the latest core and database revision.


## Reporting Issues

Use the issue templates — they will guide you through the required information:

- **Bug Report** — crashes, broken mechanics, logic errors
- **Database Bug Report** — wrong NPC/quest/item/spell/GO data
- **Feature Request** — new features or improvements

Before creating a ticket, check whether a report for the same bug already exists to avoid duplicates.


## Creating Pull Requests

1. Fork the repository
2. Create a branch: `git checkout -b my-fix`
3. Make your change — keep it small and focused, one fix per PR
4. Commit following the convention: `fix(DB/World): describe what changed and why`
5. Push: `git push origin my-fix`
6. Open a Pull Request against the main branch — the PR template will guide you

**Guidelines:**
- Follow the existing code style of the file you are editing
- For C++ fixes: one branch per fix so you can submit independent PRs without blocking each other
- For SQL files: name them `YYYY_MM_DD_NN_database.sql` and place them under `sql/updates/<database>/master/`
- When changing `auth` or `characters` schemas, update the base files under `sql/base/` as well
- SQL-only fixes can be submitted as standalone PRs

**Test with map partitioning disabled and enabled (merge rule):**

A PR that changes anything under `src/` or `sql/` is only merged when it was tested both ways, and both boxes in the PR template's Testing section are ticked. The `PR checklist` check stays red until they are. PRs that touch neither folder pass it without the boxes.

1. Disabled, the default: `Map.Partitioning.Enabled = 0` in `worldserver.conf`.
2. Enabled, with the map of your change opted in and fanning out with a single player on it:

   ```
   Map.Partitioning.Enabled = 1
   Map.Partitioning.MapIds = "0:2x2"
   Map.Partitioning.MinPopulationForFanout = 1
   ```

   Replace `0` with the id of the continent map your change is on. Restart the server after changing these keys, and confirm in game with `.partition status` that the map is opted in.

Instances, battlegrounds, arenas, Garrisons and Order Halls are never partitioned, and a map with an OutdoorPvP or Battlefield script must not be opted in. For a change on such a map, opt in the continent you enter it from, and say so in the PR.

Say in the PR what you did in each run. A script that works alone can still break when the map is partitioned, because objects far apart are then updated on different threads. Look for two things in a script you touch: mutable `static` state, and code that changes a different object from an update (another creature's AI, auras, movement). Such code goes through `Trinity::MapPartitioning::GuardAndDeferCrossPartitionPair`.

See [ROADMAP.md](ROADMAP.md) for current development priorities and what kinds of changes are in scope for each phase.


## Requirements

Software requirements are listed in [README.md](README.md).
