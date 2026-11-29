CC ?= gcc

CFLAGS = -Wall -Wextra -Werror -std=c11 -O2

.PHONY: all clean

all: bin2inc
	@:

bin2inc: bin2inc.c
	$(CC) $(CFLAGS) $< -o $@

clean:
	$(RM) bin2inc
