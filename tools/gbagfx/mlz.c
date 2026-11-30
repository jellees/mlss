// Compression format of Mario & Luigi: Superstar Saga, decompressed by the ARM routine at
// 0x08000534 (copied to IWRAM at startup).
//
// Header: byte 0 = NN SSSSSS, followed by NN (0-3) more size bytes. The decompressed size minus one
// is SSSSSS | byte1 << 6 | byte2 << 14 | byte3 << 22.
//
// Commands:
//   0LLLLLHH XXXXXXXX  copy LLLLL + 2 bytes from 1024 - (HH << 8 | XXXXXXXX) bytes back
//   01111111 11111111  end of data
//   100CCCCC ...       CCCCC + 1 literal bytes
//   101CCCCC ...       CCCCC + 1 times: a zero byte, then one literal byte
//   110CCCCC VVVVVVVV  VVVVVVVV repeated CCCCC + 2 times
//   111CCCCC           CCCCC + 1 zero bytes (CCCCC < 31)
//   11111111 NNNNNNNN  NNNNNNNN + 32 zero bytes
//
// The compressor reproduces the original one (verified on all 1359 compressed streams in the ROM).
// It is greedy; at every position it takes the first of:
//   1. zero + nonzero byte pairs, when there are at least 2 and more pairs than the best copy is long
//   2. a zero run or a fill at least as long as the best copy
//   3. the best copy (nearest distance on ties, no overlap, at most 31 bytes, at least 3 bytes inside
//      a literal run)
//   4. a literal byte, appended to the current literal run while it has room

#include <stdlib.h>
#include <stdbool.h>
#include "global.h"
#include "mlz.h"

#define MAX_DISTANCE 1024
#define MAX_COPY 31 // the format allows 33, the original compressor stops at 31
#define MAX_FILL 33
#define MAX_ZERO_RUN 287
#define MAX_LITERAL 32
#define MAX_ZERO_PAIRS 32

unsigned char *MLZDecompress(unsigned char *src, int srcSize, int *uncompressedSize)
{
    if (srcSize < 1)
        goto fail;

    int extraBytes = src[0] >> 6;
    if (srcSize < 1 + extraBytes)
        goto fail;

    int size = src[0] & 0x3F;
    for (int i = 0; i < extraBytes; i++)
        size |= src[1 + i] << (6 + 8 * i);
    size++;

    unsigned char *dest = malloc(size);
    if (dest == NULL)
        goto fail;

    int srcPos = 1 + extraBytes;
    int destPos = 0;

    for (;;) {
        if (srcPos >= srcSize)
            goto fail;

        int command = src[srcPos++];

        if (command & 0x80) {
            int count = (command & 0x1F) + 1;

            switch (command & 0x60) {
            case 0x00: // literal bytes
                if (srcPos + count > srcSize || destPos + count > size)
                    goto fail;
                for (int i = 0; i < count; i++)
                    dest[destPos++] = src[srcPos++];
                break;
            case 0x20: // zero byte + literal byte pairs
                if (srcPos + count > srcSize || destPos + 2 * count > size)
                    goto fail;
                for (int i = 0; i < count; i++) {
                    dest[destPos++] = 0;
                    dest[destPos++] = src[srcPos++];
                }
                break;
            case 0x40: // fill
                count++;
                if (srcPos >= srcSize || destPos + count > size)
                    goto fail;
                for (int i = 0; i < count; i++)
                    dest[destPos++] = src[srcPos];
                srcPos++;
                break;
            case 0x60: // zero run
                if (command == 0xFF) {
                    if (srcPos >= srcSize)
                        goto fail;
                    count = src[srcPos++] + 32;
                }
                if (destPos + count > size)
                    goto fail;
                for (int i = 0; i < count; i++)
                    dest[destPos++] = 0;
                break;
            }
        } else {
            if (srcPos >= srcSize)
                goto fail;

            int low = src[srcPos++];

            if (command == 0x7F && low == 0xFF)
                break;

            int distance = MAX_DISTANCE - (((command & 3) << 8) | low);
            int length = (command >> 2) + 2;

            if (distance > destPos || destPos + length > size)
                goto fail;
            for (int i = 0; i < length; i++, destPos++)
                dest[destPos] = dest[destPos - distance];
        }
    }

    if (destPos != size)
        goto fail;

    *uncompressedSize = size;
    return dest;

fail:
    FATAL_ERROR("Fatal error while decompressing MLSS compressed file.\n");
}

// Returns the length of the run of equal bytes at pos, up to max.
static int RunLength(unsigned char *src, int srcSize, int pos, int max)
{
    int length = 1;

    while (length < max && pos + length < srcSize && src[pos + length] == src[pos])
        length++;

    return length;
}

// Finds the longest back-reference at pos. A copy never overlaps the bytes it produces, and the
// nearest distance wins ties.
static int FindCopy(unsigned char *src, int srcSize, int pos, int *bestDistance)
{
    int bestLength = 0;
    int maxDistance = pos < MAX_DISTANCE ? pos : MAX_DISTANCE;

    for (int distance = 1; distance <= maxDistance; distance++) {
        int max = MAX_COPY;
        if (max > distance)
            max = distance;
        if (max > srcSize - pos)
            max = srcSize - pos;

        int length = 0;
        while (length < max && src[pos + length - distance] == src[pos + length])
            length++;

        if (length > bestLength) {
            bestLength = length;
            *bestDistance = distance;
        }
    }

    return bestLength;
}

unsigned char *MLZCompress(unsigned char *src, int srcSize, int *compressedSize)
{
    if (srcSize <= 0 || srcSize > (1 << 30))
        FATAL_ERROR("Can't compress %d bytes.\n", srcSize);

    // Worst case: one literal command byte per 32 bytes, plus the header and the end marker.
    int maxSize = 4 + srcSize + (srcSize + MAX_LITERAL - 1) / MAX_LITERAL + 2;
    unsigned char *dest = malloc(maxSize);

    if (dest == NULL)
        FATAL_ERROR("Failed to allocate memory.\n");

    int value = srcSize - 1;
    int extraBytes = 0;

    while (value >= (1 << (6 + 8 * extraBytes)))
        extraBytes++;

    int destPos = 0;
    dest[destPos++] = (extraBytes << 6) | (value & 0x3F);
    for (int i = 0; i < extraBytes; i++)
        dest[destPos++] = value >> (6 + 8 * i);

    int pos = 0;
    int literalCommand = -1; // position of the command byte of the current literal run

    while (pos < srcSize) {
        int distance = 0;
        int copyLength = FindCopy(src, srcSize, pos, &distance);

        if (src[pos] == 0) {
            // Zero + nonzero byte pairs win when there are more pairs than the copy is long.
            int pairs = 0;
            while (pairs < MAX_ZERO_PAIRS && pos + 2 * pairs + 1 < srcSize && src[pos + 2 * pairs] == 0
                   && src[pos + 2 * pairs + 1] != 0)
                pairs++;

            if (pairs >= 2 && pairs > copyLength) {
                dest[destPos++] = 0xA0 | (pairs - 1);
                for (int i = 0; i < pairs; i++)
                    dest[destPos++] = src[pos + 2 * i + 1];
                pos += 2 * pairs;
                literalCommand = -1;
                continue;
            }

            int length = RunLength(src, srcSize, pos, MAX_ZERO_RUN);

            if (length >= copyLength) {
                if (length >= 32) {
                    dest[destPos++] = 0xFF;
                    dest[destPos++] = length - 32;
                } else {
                    dest[destPos++] = 0xE0 | (length - 1);
                }
                pos += length;
                literalCommand = -1;
                continue;
            }
        } else {
            int length = RunLength(src, srcSize, pos, MAX_FILL);

            if (length >= 2 && length >= copyLength) {
                dest[destPos++] = 0xC0 | (length - 2);
                dest[destPos++] = src[pos];
                pos += length;
                literalCommand = -1;
                continue;
            }
        }

        // A 2-byte copy doesn't interrupt a literal run: it costs as much as the 2 literal bytes.
        if (copyLength >= (literalCommand >= 0 ? 3 : 2)) {
            int field = MAX_DISTANCE - distance;
            dest[destPos++] = ((copyLength - 2) << 2) | (field >> 8);
            dest[destPos++] = field;
            pos += copyLength;
            literalCommand = -1;
            continue;
        }

        if (literalCommand < 0 || (dest[literalCommand] & 0x1F) == MAX_LITERAL - 1) {
            literalCommand = destPos;
            dest[destPos++] = 0x80;
        } else {
            dest[literalCommand]++;
        }
        dest[destPos++] = src[pos++];
    }

    dest[destPos++] = 0x7F;
    dest[destPos++] = 0xFF;

    *compressedSize = destPos;
    return dest;
}
