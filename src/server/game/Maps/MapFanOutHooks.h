/*
 * This file is part of the ArgusCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef TRINITY_MAPFANOUTHOOKS_H
#define TRINITY_MAPFANOUTHOOKS_H

#include "Define.h"

class Player;

namespace Trinity::MapPartitioning
{
    // Called on the fan-out slot that updates `player`, right after the player's Unit part (Map::UpdateFanOut), once per
    // fan-out tick for every player a slot updates. It runs under the same rules as everything else on a slot: the player,
    // its links and the grids around it belong to this slot, anything else must be checked with
    // Map::IsUnsafeForCurrentThreadToTouch and left alone or deferred. Global state (groups, guilds, queues, other maps,
    // database) must not be touched from it. Set once at startup, before the maps update; nullptr (the default) calls
    // nothing.
    using PlayerSlotUpdateHook = void (*)(Player* player, uint32 diff);

    TC_GAME_API void SetPlayerSlotUpdateHook(PlayerSlotUpdateHook hook);
    TC_GAME_API PlayerSlotUpdateHook GetPlayerSlotUpdateHook();
}

#endif // TRINITY_MAPFANOUTHOOKS_H
