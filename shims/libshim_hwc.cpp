#include <stdbool.h>
#include <stddef.h>
#include <sys/types.h>

extern "C" bool SetTaskProfiles(pid_t /*tid*/, const char* const* /*profiles*/,
                                size_t /*count*/, bool /*use_fd*/) {
    return true;
}
