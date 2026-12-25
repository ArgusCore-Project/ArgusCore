# This file is part of the ArgusCore Project. See AUTHORS file for Copyright information
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.
#
# This program is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY, to the extent permitted by law; without even the
# implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

include(CheckSymbolExists)

if(CMAKE_SYSTEM_NAME MATCHES "Linux" AND NOT NOJEM)
  # We need to generate the jemalloc_def.h header based on platform-specific settings
  check_symbol_exists(MADV_FREE "sys/mman.h" HAVE_MADV_FREE)
  
  if (PLATFORM EQUAL 32)
    set(JEM_SIZEDEF 2)
    set(JEM_TLSMODEL)
	set(JEM_VADDRBITS 32)
  else()
    set(JEM_SIZEDEF 3)
    set(JEM_TLSMODEL "__attribute__\(\(tls_model\(\"initial-exec\"\)\)\)")
	set(JEM_VADDRBITS 48)
  endif()

  if (HAVE_MADV_FREE)
    set(JEM_MADFREE_DEF "#define")
  else()
    set(JEM_MADFREE_DEF "#undef")
  endif()

  # MADV_COLLAPSE needs kernel headers 6.1 or newer
  check_symbol_exists(MADV_COLLAPSE "sys/mman.h" HAVE_MADV_COLLAPSE)
  if (HAVE_MADV_COLLAPSE)
    set(JEM_MADVCOLLAPSE_DEF "#define")
  else()
    set(JEM_MADVCOLLAPSE_DEF "#undef")
  endif()

  # __int128 exists on 64-bit targets only
  if (PLATFORM EQUAL 32)
    set(JEM_INT128_DEF "#undef")
  else()
    set(JEM_INT128_DEF "#define")
  endif()

  if(TRINITY_SYSTEM_PROCESSOR MATCHES "arm")
    set(JEM_CPU_SPINWAIT "")
    set(JEM_HAVE_CPU_SPINWAIT 0)
    set(JEM_RDTSCP_DEF "#undef")
  else()
    set(JEM_CPU_SPINWAIT "__asm__ volatile\(\"pause\"\)")
    set(JEM_HAVE_CPU_SPINWAIT 1)
    set(JEM_RDTSCP_DEF "#define")
  endif()

  # Create the header, so we can use it
  configure_file(
    "${CMAKE_SOURCE_DIR}/dep/jemalloc/jemalloc_internal_defs.h.in.cmake"
    "${CMAKE_CURRENT_BINARY_DIR}/include/jemalloc/internal/jemalloc_internal_defs.h"
    @ONLY
  )

  # Done, let's continue
  set(jemalloc_STAT_SRC
    ${CMAKE_CURRENT_SOURCE_DIR}/src/arena.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/arenas_management.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/background_thread.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/base.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/bin.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/bin_info.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/bitmap.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/buf_writer.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/cache_bin.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/ckh.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/conf.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/counter.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/ctl.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/decay.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/div.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/ecache.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/edata.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/edata_cache.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/ehooks.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/emap.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/eset.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/exp_grow.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/extent.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/extent_dss.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/extent_mmap.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/fxp.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/hpa.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/hpa_central.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/hpa_hooks.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/hpa_utils.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/hpdata.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/inspect.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/jemalloc.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/jemalloc_cpp.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/src/jemalloc_fork.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/jemalloc_init.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/large.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/log.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/malloc_dispatch.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/malloc_io.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/mutex.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/nstime.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/pa.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/pa_extra.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/pac.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/pages.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/peak_event.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof_data.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof_log.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof_recent.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof_stats.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/prof_sys.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/psset.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/rtree.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/safety_check.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/san.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/san_bump.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/sc.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/sec.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/stats.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/sz.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/tcache.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/test_hooks.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/thread_event.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/thread_event_registry.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/ticker.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/tsd.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/util.c
    ${CMAKE_CURRENT_SOURCE_DIR}/src/witness.c
  )

  add_library(jemalloc STATIC ${jemalloc_STAT_SRC})

  target_include_directories(jemalloc
    PRIVATE
      ${CMAKE_CURRENT_BINARY_DIR}/include
      ${CMAKE_CURRENT_SOURCE_DIR}/include)

  target_compile_definitions(jemalloc
    PRIVATE
      _GNU_SOURCE
      _REENTRAN)

  target_link_libraries(jemalloc
    PRIVATE
      trinity-dependency-interface
    PUBLIC
      threads
      valgrind
	  ${CMAKE_DL_LIBS})

  # jemalloc is written for C11 (its own build uses -std=gnu11); newer compilers default to C23
  set_target_properties(jemalloc
      PROPERTIES
        C_STANDARD 11
        C_EXTENSIONS ON
        FOLDER
          "dep")

else()
  # Provide a dummy target for jemalloc which is used when jemalloc
  # is disabled or not supported.
  add_library(jemalloc INTERFACE)
  target_link_libraries(jemalloc
    INTERFACE
      valgrind)

endif()
