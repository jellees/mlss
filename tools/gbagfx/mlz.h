#ifndef MLZ_H
#define MLZ_H

unsigned char *MLZDecompress(unsigned char *src, int srcSize, int *uncompressedSize);
unsigned char *MLZCompress(unsigned char *src, int srcSize, int *compressedSize);

#endif // MLZ_H
