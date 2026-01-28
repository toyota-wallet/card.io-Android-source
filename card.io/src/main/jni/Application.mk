# card.io Application.mk
#
# See the file "LICENSE.md" for the full license governing this code.

APP_STL := c++_static
APP_PLATFORM := android-26

NDK_TOOLCHAIN_VERSION := clang

## RELEASE

# Build both all native supported architectures... 
# BUT, we will make a runtime decision to use the vision module.
APP_ABI := all
APP_CFLAGS += -O3

## DEBUG
#APP_ABI := armeabi-v7a
#APP_CFLAGS += -UNDEBUG -O0 -g -ggdb 
#APP_OPTIM := debug
#APP_CPPFLAGS += -DDMZ_DEBUG=1


# disable "mangling of 'va_list' has changed in GCC 4.4" warning.
#APP_CFLAGS += -Wno-psabi

APP_CPPFLAGS += -DANDROID_DMZ=1

# Support 16KB page size
# For NDK r27+
APP_SUPPORT_FLEXIBLE_PAGE_SIZES := true
# For NDK r26 and older (required because this project uses gnustl which implies an older NDK)
APP_LDFLAGS += -Wl,-z,max-page-size=16384 -Wl,-z,common-page-size=16384
