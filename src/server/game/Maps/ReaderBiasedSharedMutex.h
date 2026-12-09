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

#ifndef TRINITY_READERBIASEDSHAREDMUTEX_H
#define TRINITY_READERBIASEDSHAREDMUTEX_H

#include "Define.h"
#include <array>
#include <atomic>
#include <mutex>
#include <thread>

namespace Trinity
{
    // A shared mutex for data read by many threads at once and written rarely (the object store of a partitioned map:
    // a lookup on every GetCreature/GetUnit, an insert or erase per spawn/despawn). std::shared_mutex makes every reader
    // write the same lock word, so with 16 threads reading, that cache line bounces between cores on each lookup. Here a
    // reader only writes a counter in its own slot (one cache line per slot, slots picked per thread) and reads the
    // writer flag, which stays in every core's cache while nobody writes.
    // Writer: takes the writer mutex, raises the flag, waits until every slot is empty. Reader: counts itself in its
    // slot, then checks the flag; if a writer is there it backs out and waits. Both sides use sequentially consistent
    // operations, so either the reader sees the flag or the writer sees the reader (no reader runs inside a write).
    // Same interface as std::shared_mutex for std::shared_lock / std::unique_lock. Not recursive, as std::shared_mutex:
    // a thread must not take it again while holding it.
    class ReaderBiasedSharedMutex
    {
    public:
        ReaderBiasedSharedMutex() = default;
        ReaderBiasedSharedMutex(ReaderBiasedSharedMutex const&) = delete;
        ReaderBiasedSharedMutex& operator=(ReaderBiasedSharedMutex const&) = delete;

        void lock_shared()
        {
            std::atomic<uint32>& readers = _slots[SlotIndex()].Readers;
            for (;;)
            {
                readers.fetch_add(1, std::memory_order_seq_cst);
                if (!_writer.load(std::memory_order_seq_cst))
                    return;

                readers.fetch_sub(1, std::memory_order_seq_cst);
                WaitWhileWriter();
            }
        }

        void unlock_shared()
        {
            _slots[SlotIndex()].Readers.fetch_sub(1, std::memory_order_release);
        }

        void lock()
        {
            _writerMutex.lock();
            _writer.store(true, std::memory_order_seq_cst);
            for (Slot& slot : _slots)
            {
                uint32 spins = 0;
                while (slot.Readers.load(std::memory_order_seq_cst) != 0)
                    Backoff(spins);
            }
        }

        void unlock()
        {
            _writer.store(false, std::memory_order_seq_cst);
            _writerMutex.unlock();
        }

    private:
        static constexpr std::size_t SlotCount = 64;

        struct alignas(64) Slot
        {
            std::atomic<uint32> Readers{ 0 };
        };

        static std::size_t SlotIndex()
        {
            static std::atomic<uint32> nextIndex{ 0 };
            thread_local std::size_t const index = nextIndex.fetch_add(1, std::memory_order_relaxed) % SlotCount;
            return index;
        }

        static void Backoff(uint32& spins)
        {
            if (++spins > 64)
                std::this_thread::yield();
        }

        void WaitWhileWriter() const
        {
            uint32 spins = 0;
            while (_writer.load(std::memory_order_acquire))
                Backoff(spins);
        }

        std::array<Slot, SlotCount> _slots;
        alignas(64) std::atomic<bool> _writer{ false };
        std::mutex _writerMutex;
    };
}

#endif // TRINITY_READERBIASEDSHAREDMUTEX_H
