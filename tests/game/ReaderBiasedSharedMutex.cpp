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

#include "tc_catch2.h"

#include "ReaderBiasedSharedMutex.h"
#include <atomic>
#include <mutex>
#include <shared_mutex>
#include <thread>
#include <vector>

TEST_CASE("ReaderBiasedSharedMutex: readers share, a writer excludes everyone")
{
    Trinity::ReaderBiasedSharedMutex mutex;
    std::atomic<int> readersInside{ 0 };
    std::atomic<int> writersInside{ 0 };
    std::atomic<bool> violation{ false };
    std::atomic<bool> stop{ false };
    // Written only under the exclusive lock, read under the shared lock: a torn or racing pair shows up as a mismatch
    uint64 first = 0;
    uint64 second = 0;

    std::vector<std::thread> threads;
    for (int t = 0; t < 8; ++t)
    {
        threads.emplace_back([&]()
        {
            while (!stop.load())
            {
                std::shared_lock<Trinity::ReaderBiasedSharedMutex> lock(mutex);
                ++readersInside;
                if (writersInside.load() != 0 || first != second)
                    violation = true;
                --readersInside;
            }
        });
    }
    for (int t = 0; t < 2; ++t)
    {
        threads.emplace_back([&]()
        {
            for (int i = 0; i < 2000; ++i)
            {
                std::unique_lock<Trinity::ReaderBiasedSharedMutex> lock(mutex);
                if (writersInside.fetch_add(1) != 0 || readersInside.load() != 0)
                    violation = true;
                ++first;
                ++second;
                writersInside.fetch_sub(1);
            }
        });
    }

    threads[8].join();
    threads[9].join();
    stop = true;
    for (int t = 0; t < 8; ++t)
        threads[t].join();

    REQUIRE_FALSE(violation.load());
    REQUIRE(first == 4000);
    REQUIRE(second == 4000);
}
