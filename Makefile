
# Configuration
TITLE			:= MARIO&LUIGIU
GAME_CODE		:= A88E
MAKER_CODE		:= 01
REVISION		:= 0
ROM				:= mlss.gba

# Tools
BIN_DIR			:= $(DEVKITARM)/bin
PREFIX			:= arm-none-eabi-
CPP				:= $(BIN_DIR)/./$(PREFIX)cpp
OBJCOPY 		:= $(BIN_DIR)/./$(PREFIX)objcopy
LD 				:= $(BIN_DIR)/./$(PREFIX)ld
AS 			    := $(BIN_DIR)/./$(PREFIX)as
SHA1			:= $(shell { command -v sha1sum || command -v shasum; } 2>/dev/null) -c
SHELL			:= /bin/bash -o pipefail
FIX				:= tools/gbafix/./gbafix
CC1				:= tools/agbcc/bin/agbcc
CC1PLUS			:= tools/agbcc/bin/agbcp
GFX				:= tools/gbagfx/gbagfx
BIN2INC			:= tools/bin2inc/bin2inc
WAV2SAMPLE		:= tools/wav2sample/wav2sample

# Libaries
LIBC   := tools/agbcc/lib/libc.a
LIBGCC := tools/agbcc/lib/libgcc.a

# Flags
ASFLAGS			:= -mcpu=arm7tdmi -I include
LDFLAGS			:= -L../tools/agbcc/lib -lgcc -lc --just-symbols=../symbols.txt -g --no-warn-rwx-segments
# -ffix-debug-line flag comes from https://github.com/jiangzhengwenjz/agbcc new_newlib_pret branch.
# This branch fixes debug lines so they are emitted properly. If the compiler doesn't produce the
# same output please switch back to the normal agbcc repo.
# The original game was built with -funroll-loops (unrolled tile loops in e.g. options_draw_info_messages).
CFLAGS			:= -O2 -mthumb-interwork -fno-common -Wimplicit -Wparentheses -Werror -g -funroll-loops
CXXFLAGS		:= -O2 -mthumb-interwork -fno-common -fno-exceptions -fno-rtti -Werror -g -funroll-loops -quiet
CPPFLAGS 		:= -I tools/agbcc/include -nostdinc -undef -iquote include -iquote src -iquote . -Wno-trigraphs

# Files
ELF = $(ROM:.gba=.elf)
MAP = $(ROM:.gba=.map)
OBJ_DIR := build

C_SUBDIR = src
ASM_SUBDIR = asm

C_BUILDDIR = $(OBJ_DIR)/$(C_SUBDIR)
ASM_BUILDDIR = $(OBJ_DIR)/$(ASM_SUBDIR)

C_SRCS := $(wildcard $(C_SUBDIR)/*.c $(C_SUBDIR)/*/*.c $(C_SUBDIR)/*/*/*.c)
C_OBJS := $(patsubst $(C_SUBDIR)/%.c,$(C_BUILDDIR)/%.o,$(C_SRCS))
C_DEPS := $(patsubst $(C_SUBDIR)/%.c,$(C_BUILDDIR)/%.d,$(C_SRCS))

CXX_SRCS := $(wildcard $(C_SUBDIR)/*.cpp $(C_SUBDIR)/*/*.cpp $(C_SUBDIR)/*/*/*.cpp)
CXX_OBJS := $(patsubst $(C_SUBDIR)/%.cpp,$(C_BUILDDIR)/%.o,$(CXX_SRCS))
CXX_DEPS := $(patsubst $(C_SUBDIR)/%.cpp,$(C_BUILDDIR)/%.d,$(CXX_SRCS))

# Assets extracted by tools/extractor.py, included by the sources as generated .inc files
ASSET_DIR  := assets
ASSET_INCS := $(shell grep -rhoE '^\s*\#include "$(ASSET_DIR)/[^"]+"' $(C_SUBDIR) include | cut -d'"' -f2)

# Sound samples, included by asm/sound_samples.s
SAMPLES := $(shell sed -nE 's|^\s+sample (sample_\w+).*|$(ASSET_DIR)/sound/\1.sample|p' $(ASM_SUBDIR)/sound_samples.s)

ASM_SRCS := $(wildcard $(ASM_SUBDIR)/*.s $(ASM_SUBDIR)/field/*.s $(ASM_SUBDIR)/event/*.s $(ASM_SUBDIR)/menu/*.s \
                      $(ASM_SUBDIR)/sprites/*.s)
ASM_OBJS := $(patsubst $(ASM_SUBDIR)/%.s,$(ASM_BUILDDIR)/%.o,$(ASM_SRCS))

OBJS     := $(C_OBJS) $(CXX_OBJS) $(ASM_OBJS)
OBJS_REL := $(patsubst $(OBJ_DIR)/%,%,$(OBJS))

SUBDIRS  := $(sort $(dir $(OBJS)))
$(shell mkdir -p $(SUBDIRS))

$(C_BUILDDIR)/eeprom.o: CFLAGS := -O1 -mthumb-interwork -fno-common -Wimplicit -Wparentheses -Werror -g

# Rules
.PHONY: rom compare clean tools

rom: tools $(ROM) compare

compare: $(ROM)
	@$(SHA1) rom.sha1

clean:
	rm -f $(ROM) $(ELF) $(MAP)
	rm -r build/*
	if [ -d $(ASSET_DIR) ]; then find $(ASSET_DIR) \( -name '*.inc' -o -name '*.1bpp' -o -name '*.4bpp' -o -name '*.8bpp' -o -name '*.mlz' -o -name '*.sample' \) -delete; fi
	rm -f $(patsubst %.pal,%.gbapal,$(shell find $(ASSET_DIR) -name '*.pal' 2>/dev/null))

tools:
	@$(MAKE) -C tools/gbafix
	@$(MAKE) -C tools/gbagfx
	@$(MAKE) -C tools/bin2inc
	@$(MAKE) -C tools/wav2sample

# Assets
-include $(ASSET_DIR)/assets.mk

%.1bpp: %.1bpp.png
	$(GFX) $< $@ $(GFX_FLAGS)

%.4bpp: %.4bpp.png
	$(GFX) $< $@ $(GFX_FLAGS)

%.8bpp: %.8bpp.png
	$(GFX) $< $@ $(GFX_FLAGS)

%.mlz: %
	$(GFX) $< $@

%.gbapal: %.pal
	$(GFX) $< $@

%.gbapal.inc: %.gbapal
	$(BIN2INC) -u16 $< $@

%.inc: %
	$(BIN2INC) $< $@

# Text tables: one csv per language, see tools/textgen.py
TEXT_LANGUAGES := en fr de it es
$(ASSET_DIR)/text/%.inc: $(foreach language,$(TEXT_LANGUAGES),$(ASSET_DIR)/text/%.$(language).csv) \
    tools/textgen.py tools/text_codec.py
	python3 tools/textgen.py $@
# Text tables whose pointer arrays are handwritten in the source: only the texts are generated
TEXT_TABLES_WITHOUT_POINTERS := menu shop
$(foreach table,$(TEXT_TABLES_WITHOUT_POINTERS),$(ASSET_DIR)/text/$(table).inc): $(ASSET_DIR)/text/%.inc: \
    $(foreach language,$(TEXT_LANGUAGES),$(ASSET_DIR)/text/%.$(language).csv) \
    tools/textgen.py tools/text_codec.py
	python3 tools/textgen.py --no-table $@
# Dialogue banks: the messages, and a row table that comes after the messages of all banks
$(ASSET_DIR)/text/dialogue/%.inc $(ASSET_DIR)/text/dialogue/%.table.inc &: \
    $(foreach language,$(TEXT_LANGUAGES),$(ASSET_DIR)/text/dialogue/%.$(language).csv) \
    tools/textgen.py tools/text_codec.py
	python3 tools/textgen.py --separate-table $(ASSET_DIR)/text/dialogue/$*.inc

%.sample: %.wav
	$(WAV2SAMPLE) $< $@

# The first build has no dependency files yet, so every object waits for the asset .inc files.
$(C_OBJS) $(CXX_OBJS): | $(ASSET_INCS)

$(C_BUILDDIR)/%.o : $(C_SUBDIR)/%.c
	@$(CPP) $(CPPFLAGS) -MMD -MP -MT $@ -MF $(C_BUILDDIR)/$*.d $< -o $(C_BUILDDIR)/$*.i
	@$(CC1) $(C_BUILDDIR)/$*.i $(CFLAGS) -o $(C_BUILDDIR)/$*.s
	@echo -e ".text\n\t.align\t2, 0\n" >> $(C_BUILDDIR)/$*.s
	$(AS) $(ASFLAGS) -o $@ $(C_BUILDDIR)/$*.s

$(C_BUILDDIR)/%.o : $(C_SUBDIR)/%.cpp
	@$(CPP) $(CPPFLAGS) -MMD -MP -MT $@ -MF $(C_BUILDDIR)/$*.d -x c++ $< -o $(C_BUILDDIR)/$*.ii
	@$(CC1PLUS) $(C_BUILDDIR)/$*.ii $(CXXFLAGS) -o $(C_BUILDDIR)/$*.s
	@echo -e ".text\n\t.align\t2, 0\n" >> $(C_BUILDDIR)/$*.s
	$(AS) $(ASFLAGS) -o $@ $(C_BUILDDIR)/$*.s

$(ASM_BUILDDIR)/sound_data.o: $(ASM_SUBDIR)/macros/sound.inc $(wildcard $(ASM_SUBDIR)/sound/song_*.inc)
$(ASM_BUILDDIR)/sound_samples.o: $(SAMPLES)
$(ASM_BUILDDIR)/rodata08211B28.o: $(ASM_SUBDIR)/macros/sound.inc $(ASM_SUBDIR)/sound/instruments.inc

# Sprite data, made by tools/split_sprites.py: each file depends on the assets it .incbins.
define SPRITE_ASSET_DEPS
$(ASM_BUILDDIR)/sprites/$(notdir $(1:.s=.o)): $(ASM_SUBDIR)/macros/sprite.inc \
    $(shell sed -nE 's|^\s*\.incbin "([^"]+)".*|\1|p' $(1))
endef
$(foreach src,$(wildcard $(ASM_SUBDIR)/sprites/*.s),$(eval $(call SPRITE_ASSET_DEPS,$(src))))

$(ASM_BUILDDIR)/%.o: $(ASM_SUBDIR)/%.s
	$(AS) $(ASFLAGS) -o $@ $<

$(ELF): $(OBJS)
	cd $(OBJ_DIR) && $(LD) -Map ../$(MAP) -T ../ld_script.ld -o ../$@ $(LDFLAGS)

$(ROM): $(ELF)
	$(OBJCOPY) -O binary $< $@
	$(FIX) $@ -p -t"$(TITLE)" -c$(GAME_CODE) -m$(MAKER_CODE) -r$(REVISION) --silent

-include $(C_DEPS) $(CXX_DEPS)
