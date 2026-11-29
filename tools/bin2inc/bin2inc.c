// Converts a binary file into a comma-separated list of values that can be
// #included inside a C/C++ array initializer.
//
// Usage: bin2inc [-u16|-u32] INPUT OUTPUT
//   -u16  emit little-endian 16-bit values (0xNNNN), e.g. for palettes
//   -u32  emit little-endian 32-bit values (0xNNNNNNNN)
// Without a flag, every byte is emitted as 0xNN.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void fatal(const char *message, const char *argument) {
    fprintf(stderr, "bin2inc: %s%s\n", message, argument);
    exit(1);
}

int main(int argc, char **argv) {
    int width = 1;
    int arg = 1;

    if (arg < argc && strcmp(argv[arg], "-u16") == 0) {
        width = 2;
        arg++;
    } else if (arg < argc && strcmp(argv[arg], "-u32") == 0) {
        width = 4;
        arg++;
    }

    if (argc - arg != 2)
        fatal("usage: bin2inc [-u16|-u32] INPUT OUTPUT", "");

    const char *inputPath = argv[arg];
    const char *outputPath = argv[arg + 1];

    FILE *input = fopen(inputPath, "rb");
    if (input == NULL)
        fatal("cannot open ", inputPath);

    fseek(input, 0, SEEK_END);
    long size = ftell(input);
    fseek(input, 0, SEEK_SET);

    if (size % width != 0)
        fatal("file size is not a multiple of the value width: ", inputPath);

    unsigned char *data = malloc(size > 0 ? size : 1);
    if (data == NULL || fread(data, 1, size, input) != (size_t)size)
        fatal("cannot read ", inputPath);
    fclose(input);

    FILE *output = fopen(outputPath, "w");
    if (output == NULL)
        fatal("cannot create ", outputPath);

    int valuesPerLine = 16 / width; // 16 bytes per line
    long count = size / width;

    for (long i = 0; i < count; i++) {
        unsigned long value = 0;

        for (int j = width - 1; j >= 0; j--)
            value = (value << 8) | data[i * width + j];

        fprintf(output, "0x%0*lX,", width * 2, value);
        fputc((i + 1) % valuesPerLine == 0 || i + 1 == count ? '\n' : ' ', output);
    }

    fclose(output);
    free(data);
    return 0;
}
