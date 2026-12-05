// Converts a WAV file into a sample for the sound driver.
//
// Usage: wav2sample INPUT OUTPUT
//
// The WAV file has to be 8-bit mono PCM. A loop in its "smpl" chunk makes the sample loop. The driver
// always loops from the end of the sample, so everything after the end of the loop is left out.
//
// Sample format (little-endian):
//   u32 flags         0x40000000 when the sample loops
//   u32 sample rate   in 1/1024 Hz
//   u32 loop start    in samples, 0 when the sample doesn't loop
//   u32 length        in samples
//   u8  data[length]  unsigned, like in the WAV file
//
// The header is the same as the one of Nintendo's m4a samples (like pokeemerald's wav2agb makes), but
// m4a samples are signed.

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define SAMPLE_FLAG_LOOP 0x40000000

static const char *sInputPath;

static void fatal(const char *message) {
    fprintf(stderr, "wav2sample: %s: %s\n", sInputPath, message);
    exit(1);
}

static uint32_t read_u16(const unsigned char *data) {
    return data[0] | data[1] << 8;
}

static uint32_t read_u32(const unsigned char *data) {
    return read_u16(data) | read_u16(data + 2) << 16;
}

static void write_u32(FILE *file, uint32_t value) {
    for (int i = 0; i < 4; i++)
        fputc(value >> (i * 8) & 0xFF, file);
}

int main(int argc, char **argv) {
    if (argc != 3) {
        fprintf(stderr, "usage: wav2sample INPUT OUTPUT\n");
        return 1;
    }

    sInputPath = argv[1];

    FILE *input = fopen(sInputPath, "rb");
    if (input == NULL)
        fatal("cannot open the file");

    fseek(input, 0, SEEK_END);
    long size = ftell(input);
    fseek(input, 0, SEEK_SET);

    unsigned char *wav = malloc(size > 0 ? size : 1);
    if (wav == NULL || fread(wav, 1, size, input) != (size_t)size)
        fatal("cannot read the file");
    fclose(input);

    if (size < 12 || memcmp(wav, "RIFF", 4) != 0 || memcmp(wav + 8, "WAVE", 4) != 0)
        fatal("not a WAV file");

    const unsigned char *format = NULL;
    const unsigned char *data = NULL;
    const unsigned char *loop = NULL;
    uint32_t length = 0;

    for (long offset = 12; offset + 8 <= size;) {
        const unsigned char *chunk = wav + offset + 8;
        uint32_t chunkSize = read_u32(wav + offset + 4);

        if (chunkSize > (unsigned long)(size - offset - 8))
            fatal("the file is cut off");

        if (memcmp(wav + offset, "fmt ", 4) == 0 && chunkSize >= 16) {
            format = chunk;
        } else if (memcmp(wav + offset, "data", 4) == 0) {
            data = chunk;
            length = chunkSize;
        } else if (memcmp(wav + offset, "smpl", 4) == 0 && chunkSize >= 36) {
            uint32_t loops = read_u32(chunk + 28);

            if (loops > 1)
                fatal("more than one loop");
            if (loops == 1) {
                if (chunkSize < 60)
                    fatal("the smpl chunk is cut off");
                loop = chunk + 36;
            }
        }

        // Chunks are padded to an even size.
        offset += 8 + (long)chunkSize + (chunkSize & 1);
    }

    if (format == NULL || data == NULL)
        fatal("no fmt or data chunk");
    // Format 0xFFFE is the extended header that some editors write, for 8-bit mono it's PCM as well.
    if ((read_u16(format) != 1 && read_u16(format) != 0xFFFE) || read_u16(format + 2) != 1 || read_u16(format + 14) != 8)
        fatal("not 8-bit mono PCM");
    if (length == 0)
        fatal("no samples");

    uint32_t rate = read_u32(format + 4);
    if (rate == 0 || rate > UINT32_MAX / 1024)
        fatal("unsupported sample rate");

    uint32_t flags = 0;
    uint32_t loopStart = 0;

    if (loop != NULL) {
        uint32_t loopEnd = read_u32(loop + 12); // The last sample that is played

        loopStart = read_u32(loop + 8);
        if (read_u32(loop + 4) != 0)
            fatal("only forward loops are supported");
        if (loopStart > loopEnd || loopEnd >= length)
            fatal("the loop is outside of the sample");
        flags = SAMPLE_FLAG_LOOP;
        length = loopEnd + 1;
    }

    FILE *output = fopen(argv[2], "wb");
    if (output == NULL)
        fatal("cannot create the output file");

    write_u32(output, flags);
    write_u32(output, rate * 1024);
    write_u32(output, loopStart);
    write_u32(output, length);
    fwrite(data, 1, length, output);

    if (ferror(output) | fclose(output))
        fatal("cannot write the output file");

    free(wav);
    return 0;
}
