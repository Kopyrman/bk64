#ifndef BASE64_H
#define BASE64_H

#include <stdio.h>
#include <malloc.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#include <stdbool.h>
#include <time.h>
#include <unistd.h>

#ifndef _WIN_VER
#define _MAX_FNAME 255u
#endif

typedef unsigned char byte;

char *ect(const uint8_t *restrict d);
char *encode(const byte *restrict data, const size_t size, size_t *restrict destSize);
char *encodeFile(FILE *inFile, const size_t fSize, size_t *restrict destSize);

byte *decode(const char *restrict data, const size_t size, size_t *restrict destSize);
byte *decodeFile(FILE *inFile, const size_t fSize, size_t *restrict destSize);

#endif
