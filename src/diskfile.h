// Output that survives a power loss or a blue screen. fflush / fclose only hand the data to the
// operating system; the functions here also make it write them to the disk.
#pragma once
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <string>
#ifdef _WIN32
#include <io.h>
#include <windows.h>
#else
#include <unistd.h>
#endif

// f's data on the disk. Consoles and pipes cannot be synced; that is not an error here.
static inline void syncFile(FILE* f) {
    fflush(f);
#ifdef _WIN32
    _commit(_fileno(f));
#else
    fsync(fileno(f));
#endif
}
// The same for stdout, for lines that can come many times a second: at most one sync per second
// (every line still goes to the operating system at once). One caller at a time is not required.
static inline void syncOutSometimes() {
    using clock = std::chrono::steady_clock;
    static thread_local clock::time_point last{};
    fflush(stdout);
    const auto now = clock::now();
    if (last != clock::time_point{} && now - last < std::chrono::seconds(1)) return;
    last = now;
    syncFile(stdout);
}

// A result file under its final name is always complete: write to openTmp(name), then
// commitTmp(f, name) checks the writes, syncs, closes and renames it to `name` (replacing an old
// file). False, with a message and without touching `name`, when anything failed.
static inline FILE* openTmp(const std::string& name) {
    FILE* f = fopen((name + ".tmp").c_str(), "w");
    if (!f) printf("cannot write %s.tmp\n", name.c_str());
    return f;
}
static inline bool commitTmp(FILE* f, const std::string& name) {
    const std::string tmp = name + ".tmp";
    bool ok = fflush(f) == 0 && ferror(f) == 0;
#ifdef _WIN32
    ok = _commit(_fileno(f)) == 0 && ok;
#else
    ok = fsync(fileno(f)) == 0 && ok;
#endif
    ok = fclose(f) == 0 && ok;
#ifdef _WIN32
    ok = ok && MoveFileExA(tmp.c_str(), name.c_str(), MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH);
#else
    ok = ok && rename(tmp.c_str(), name.c_str()) == 0;
#endif
    if (!ok) { printf("cannot write %s (see %s)\n", name.c_str(), tmp.c_str()); syncFile(stdout); }
    return ok;
}
// One line appended to the log file named by the environment variable env, if it is set.
static inline void logLine(const char* env, const std::string& line) {
    const char* name = getenv(env);
    if (!name || !*name) return;
    FILE* f = fopen(name, "a");
    if (!f) { printf("cannot append to %s\n", name); return; }
    fputs(line.c_str(), f);
    syncFile(f);
    fclose(f);
}
