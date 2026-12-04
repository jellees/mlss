CC ?= gcc

CFLAGS = -Wall -Wextra -Werror -std=c11 -O2

.PHONY: all clean

all: wav2sample
	@:

wav2sample: wav2sample.c
	$(CC) $(CFLAGS) $< -o $@

clean:
	$(RM) wav2sample
