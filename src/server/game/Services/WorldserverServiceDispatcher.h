/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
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

#ifndef WorldserverServiceDispatcher_h__
#define WorldserverServiceDispatcher_h__

#include "WorldSession.h"
#include "MessageBuffer.h"
#include "Log.h"
#include "account_service.pb.h"
#include "authentication_service.pb.h"
#include "challenge_service.pb.h"
#include "channel_service.pb.h"
#include "connection_service.pb.h"
#include "friends_service.pb.h"
#include "WorldserverGameUtilitiesService.h"
#include "presence_service.pb.h"
#include "report_service.pb.h"
#include "resource_service.pb.h"
#include "user_manager_service.pb.h"

namespace Battlenet
{
    class WorldserverServiceDispatcher
    {
    public:
        void Dispatch(WorldSession* session, uint32 serviceHash, uint32 token, uint32 methodId, MessageBuffer buffer);

        static WorldserverServiceDispatcher& Instance();

    private:
        WorldserverServiceDispatcher();

        // The client calls a service by either hash: the original one, or the hash of its name (the character screen
        // asks ResourcesService.GetContentHandle by name). A call by a hash nobody registered gets no answer at all, and
        // the client waits for it until its own timeout (~25 s at the character screen) before it enters the world.
        // The answer carries the hash the call used.
        template<class Service>
        void AddService()
        {
            _dispatchers[Service::OriginalHash::value] = &WorldserverServiceDispatcher::Dispatch<Service, true>;
            _dispatchers[Service::NameHash::value] = &WorldserverServiceDispatcher::Dispatch<Service, false>;
        }

        template<class Service, bool UseOriginalHash>
        static void Dispatch(WorldSession* session, uint32 token, uint32 methodId, MessageBuffer buffer)
        {
            Service(session, UseOriginalHash).CallServerMethod(token, methodId, std::move(buffer));
        }

        using ServiceMethod = void(*)(WorldSession*, uint32, uint32, MessageBuffer);
        std::unordered_map<uint32, ServiceMethod> _dispatchers;
    };
}

#define sServiceDispatcher Battlenet::WorldserverServiceDispatcher::Instance()

#endif // WorldserverServiceDispatcher_h__
