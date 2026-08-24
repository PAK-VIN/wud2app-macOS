#ifndef WUD2APP_PLATFORM_H
#define WUD2APP_PLATFORM_H

#ifdef __APPLE__

#include <sys/stat.h>

#define fseeko64 fseeko
#define ftello64 ftello

#endif

#endif