SECTIONS
{
    . = 0x2000000;

    ewram (NOLOAD) :
    ALIGN(0)
    {
    }

    . = 0x3000000;

    .bss (NOLOAD) :
    ALIGN(0)
    {
        . = 0x00000C28; src/background_task.o(.bss);
        . = 0x00000C80; src/decompress.o(.bss);
        . = 0x00000D0C; src/multi_sio.o(.bss);
        . = 0x00000D18; src/game_boy_player.o(.bss);
        . = 0x00000D48; src/sprite.o(.bss);
        . = 0x00000DA0; src/title_screen.o(.bss);
        . = 0x00000FB4; src/event/message_window.o(.bss);
        . = 0x00000FC0; src/event/event.o(.bss);
        . = 0x00000FC8; src/event/field_event_script.o(.bss);
        . = 0x00000FFC; src/menu/save.o(.bss);
        . = 0x00001A20; *libgcc.a:dp-bit.o(.bss);
        *libgcc.a:fp-bit.o(.bss);
        . = 0x00001A68; *libc.a:syscalls.o(.bss);
        . = 0x00001BD4; *libc.a:sbrkr.o(COMMON);
        end = .;
    }

    . = 0x8000000;

    .text :
    {
        asm/crt0.o(.text);
        asm/multi_sio_asm.o(.text);
        asm/decompress.o(.text);
        asm/background_task.o(.text);
        asm/text08000850.o(.text);
        asm/sprites/mini_games_animations.o(.text);
        asm/text080179B0.o(.text);
        src/main.o(.text);
        src/heap.o(.text);
        src/music_player.o(.text);
        src/text08019778.o(.text);
        src/background_task.o(.text);
        src/decompress.o(.text);
        src/process.o(.text);
        src/multi_sio.o(.text);
        src/game_boy_player.o(.text);
        src/game_mode.o(.text);
        asm/text0801B0B8.o(.text);
        src/sprite.o(.text);
        src/field/field.o(.text);
        src/field/text0803C8A4.o(.text);
        asm/text0803EA00.o(.text);
        src/field/field_object.o(.text);
        src/field/field_player_character.o(.text);
        src/field/field_monster.o(.text);
        src/field/field_block.o(.text);
        src/field/field_sprite_layout.o(.text);
        src/sign.o(.text);
        src/system_screens.o(.text);
        src/system_screens.o(.gnu.linkonce.t.*);
        src/system_screen_popups.o(.text);
        asm/text080542C4.o(.text);
        src/title_screen.o(.text);
        src/multiplayer_serial.o(.text);
        asm/text08057568.o(.text);
        src/text080575C8.o(.text);
        src/text0805A230.o(.text);
        asm/text0805A230.o(.text);
        asm/text0805CCE0.o(.text);
        src/event/message_window.o(.text);
        src/event/event.o(.text);
        src/event/text080E9D50.o(.text);
        src/event/field_event_script.o(.text);
        asm/event/battle_ai.o(.text);
        src/event/menu_event_script.o(.text);
        asm/text080FB128.o(.text);
        asm/menu/text08116A2C.o(.text);
        src/menu/menu.o(.text);
        src/menu/text08121B5C.o(.text);
        src/menu/text08122BA0.o(.text);
        src/menu/text08122BFC.o(.text);
        src/menu/text081232E0.o(.text);
        src/menu/save.o(.text);
        src/menu/load_menu.o(.text);
        src/menu/text08127BC8.o(.text);
        src/menu/save_menu.o(.text);
        src/menu/shop.o(.text);
        asm/menu/shop.o(.text);
        src/menu/text0812F5A4.o(.text);
        src/ending.o(.text);
        asm/text0813251C.o(.text);
        src/battle_sprite.o(.text);
        src/screen_fade.o(.text);
        src/model_3d.o(.text);
        src/text08136708.o(.text);
        src/field_object_behavior.o(.text);
        asm/field_object_behavior.o(.text);
        asm/text0815085C.o(.text);
        src/random.o(.text);
        asm/text0819A204.o(.text);
        src/text0819A694.o(.text);
        asm/sound_data.o(.text);
        /* Edited songs can be smaller, but the rest of the ROM can't move yet */
        . = 0x001DA690;

        asm/libagbsyscall.o(.text);
        src/eeprom.o(.text);
        *libgcc.a:_call_via_rX.o(.text);
        *libgcc.a:_divsi3.o(.text);
        *libgcc.a:_dvmd_tls.o(.text);
        *libgcc.a:_modsi3.o(.text);
        asm/libgcc2_2.o(.text);
        *libgcc.a:_udivsi3.o(.text);
        *libgcc.a:_umodsi3.o(.text);
        *libgcc.a:dp-bit.o(.text);
        *libgcc.a:fp-bit.o(.text);
        asm/libgcc2.o(.text);
        *libgcc.a:_lshrdi3.o(.text);
		*libgcc.a:_muldi3.o(.text);
		*libgcc.a:_negdi2.o(.text);
        *libc.a:libcfunc.o(.text);
        *libc.a:malloc.o(.text);
        *libc.a:mallocr.o(.text);
        *libc.a:memcpy.o(.text);
        *libc.a:memset.o(.text);
        *libc.a:mlock.o(.text);
        *libc.a:sbrkr.o(.text);
        *libc.a:strcmp.o(.text);
        *libc.a:syscalls.o(.text);
        *libc.a:errno.o(.text);
        *libc.a:freer.o(.text);
        *libc.a:strlen.o(.text);

        /* Out-of-line inline functions shared between files */
        src/field/field_player_character.o(.gnu.linkonce.t._._20FieldPlayerCharacter);
        src/field/field_monster.o(.gnu.linkonce.t._._20FieldObjectSubclass4);
        asm/text081DD5F8.o(.gnu.linkonce.t.*);
    }

    .rodata :
    {
        src/main.o(.rodata);
        src/heap.o(.rodata);
        src/decompress.o(.rodata);
        src/multi_sio.o(.rodata);
        src/game_boy_player.o(.rodata);
        asm/rodata081E1EF4.o(.rodata);
        src/game_mode.o(.rodata);
        asm/rodata081E23B8.o(.rodata);
        src/sprite.o(.rodata);
        src/field/field.o(.rodata);
        src/field/text0803C8A4.o(.rodata);
        src/field/field_monster.o(.rodata);
        src/sign.o(.rodata);
        src/system_screens.o(.rodata);
        asm/rodata081E273C.o(.rodata);
        src/title_screen.o(.rodata);
        src/text080575C8.o(.rodata);
        src/text0805A230.o(.rodata);
        asm/rodata081E2810.o(.rodata);
        asm/rodata081E2840.o(.rodata);
        src/event/message_window.o(.rodata);
        src/event/event.o(.rodata);
        src/event/field_event_script.o(.rodata);
        asm/event/battle_ai.o(.rodata);
        src/event/menu_event_script.o(.rodata);
        asm/rodata082001F8.o(.rodata);
        asm/menu/text08116A2C.o(.rodata);
        src/menu/menu.o(.rodata);
        src/menu/text08121B5C.o(.rodata);
        src/menu/text08122BA0.o(.rodata);
        src/menu/rodata08202F80.o(.rodata);
        src/menu/text081232E0.o(.rodata);
        src/menu/save.o(.rodata);
        src/menu/load_menu.o(.rodata);
        src/menu/text08127BC8.o(.rodata);
        src/menu/save_menu.o(.rodata);
        src/menu/shop.o(.rodata);
        src/menu/text0812F5A4.o(.rodata);
        asm/rodata08211B28.o(.rodata);
        src/ending.o(.rodata);
        src/battle_sprite.o(.rodata);
        src/screen_fade.o(.rodata);
        src/model_3d.o(.rodata);
        src/text08136708.o(.rodata);
        asm/rodata082125A0.o(.rodata);
        src/text0819A694.o(.rodata);
        asm/rodata0821CB70.o(.rodata);
        src/eeprom.o(.rodata);
        *libc.a:syscalls.o(.rodata);
        *libc.a:impure.o(.rodata);
    }

    .data :
    {
        asm/data0821DC0C.o(.data);
        asm/sprites/field_brothers_animations.o(.data);
        asm/sprites/field_characters_animations.o(.data);
        asm/sprites/objects_animations.o(.data);
        asm/sprites/field_monsters_animations.o(.data);
        asm/data082E6200.o(.data);
        asm/sprites/battle_brothers_animations.o(.data);
        asm/sprites/bank10_animations.o(.data);
        asm/sprites/battle_monsters_animations.o(.data);
        asm/sprites/battle_interface_animations.o(.data);
        asm/data0838EC7C.o(.data);
        asm/sprites/menu_animations.o(.data);
        asm/sprites/title_and_ending_animations.o(.data);
        asm/data0839D618.o(.data);
        src/main.o(.data);
        asm/data0839EC7C.o(.data);
        src/sprite.o(.data);
        asm/data0839EF68.o(.data);
        src/field/field.o(.data);
        src/field/text0803C8A4.o(.data);
        asm/data083A0508.o(.data);
        src/field/field_block.o(.data);
        src/sign.o(.data);
        src/system_screens.o(.data);
        asm/data083A297C.o(.data);
        src/title_screen.o(.data);
        asm/data083A75D8.o(.data);
        src/event/message_window.o(.data);
        src/event/field_event_script.o(.data);
        asm/data083BA4FC.o(.data);
        src/menu/menu.o(.data);
        src/menu/rodata08202F80.o(.data);
        src/menu/save.o(.data);
        src/menu/shop.o(.data);
        asm/data083C0D98.o(.data);
        asm/field_object_behavior.o(.data);
        asm/data083CA090.o(.data);
        asm/sprites/field_brothers_header.o(.data);
        asm/sprites/field_characters_header.o(.data);
        asm/sprites/objects_header.o(.data);
        asm/sprites/field_monsters_header.o(.data);
        asm/data083D6C58.o(.data);
        src/dialogue083D7C58.o(.data);
        asm/data084F46C0.o(.data);
        asm/sprites/battle_brothers_header.o(.data);
        asm/sprites/bank10_header.o(.data);
        asm/sprites/battle_monsters_header.o(.data);
        asm/data084FB4FC.o(.data);
        asm/sprites/battle_interface_header.o(.data);
        asm/data084FB814.o(.data);
        src/dialogue08505510.o(.data);
        asm/sprites/menu_header.o(.data);
        asm/sprites/title_and_ending_header.o(.data);
        asm/sprites/mini_games_header.o(.data);
        asm/data0851B014.o(.data);
        asm/sprites/field_brothers_tiles.o(.data);
        asm/sprites/field_characters_tiles.o(.data);
        asm/sprites/objects_tiles.o(.data);
        asm/sprites/field_monsters_tiles.o(.data);
        asm/data086527F4.o(.data);
        asm/sprites/battle_brothers_tiles.o(.data);
        asm/sprites/bank10_tiles.o(.data);
        asm/sprites/battle_monsters_tiles.o(.data);
        asm/data089F2CE0.o(.data);
        asm/sprites/battle_interface_tiles.o(.data);
        asm/data089F808C.o(.data);
        asm/sprites/menu_tiles.o(.data);
        asm/sprites/title_and_ending_tiles.o(.data);
        asm/sprites/mini_games_tiles.o(.data);
        src/text0819A694.o(.data);
        asm/sound_samples.o(.data);
        /* Edited samples can be smaller, but the rest of the ROM can't move yet */
        . = 0x00ABDA20;

        asm/libgcc2_data.o(.data);
        *libc.a:mallocr.o(.data);
        *libc.a:impure.o(.data);
    }

    /* Vtables (.gnu.linkonce.d sections) */
    .vtables :
    {
        asm/vtables08CDBD68.o(.gnu.linkonce.d.*);
        src/game_boy_player.o(.gnu.linkonce.d.*);
        asm/vtables08CDBD88.o(.gnu.linkonce.d.*);
        src/field/field.o(.gnu.linkonce.d.*);
        asm/vtables08CDBDC8.o(.gnu.linkonce.d.*);
        src/field/field_object.o(.gnu.linkonce.d.*);
        src/field/field_player_character.o(.gnu.linkonce.d.*);
        src/field/field_monster.o(.gnu.linkonce.d.*);
        asm/vtables08CDC068.o(.gnu.linkonce.d.*);
        src/sign.o(.gnu.linkonce.d.*);
        src/system_screens.o(.gnu.linkonce.d._vt.18MarioBrosSaveError);
        src/system_screens.o(.gnu.linkonce.d._vt.15SaveClearScreen);
        src/system_screens.o(.gnu.linkonce.d._vt.17SaveClearRenderer);
        asm/vtables08CDC1F8.o(.gnu.linkonce.d.*);
        src/title_screen.o(.gnu.linkonce.d.*);
        src/text080575C8.o(.gnu.linkonce.d.*);
        src/text0805A230.o(.gnu.linkonce.d.*);
        asm/vtables08CDC2B8.o(.gnu.linkonce.d.*);
        asm/vtables08CDC2C8.o(.gnu.linkonce.d.*);
        src/event/field_event_script.o(.gnu.linkonce.d.*);
        asm/event/battle_ai.o(.gnu.linkonce.d.*);
        src/event/menu_event_script.o(.gnu.linkonce.d.*);
        asm/vtables08CDC338.o(.gnu.linkonce.d.*);
        src/menu/menu.o(.gnu.linkonce.d.*);
        src/menu/load_menu.o(.gnu.linkonce.d.*);
        src/menu/save_menu.o(.gnu.linkonce.d.*);
        asm/menu/shop.o(.gnu.linkonce.d.*);
        src/ending.o(.gnu.linkonce.d._vt.6Ending);
        src/ending.o(.gnu.linkonce.d._vt.14EndingRenderer);
        src/battle_sprite.o(.gnu.linkonce.d._vt.16BattleSpriteList);
        src/battle_sprite.o(.gnu.linkonce.d._vt.17BattleSpriteState);
        src/screen_fade.o(.gnu.linkonce.d._vt.10ScreenFade);
        src/model_3d.o(.gnu.linkonce.d.*);
        src/text08136708.o(.gnu.linkonce.d._vt.13struc_8CDC490);
        src/text08136708.o(.gnu.linkonce.d._vt.13struc_8CDC4A0);
        asm/vtables08CDC4B0.o(.gnu.linkonce.d.*);
    }

    /* The embedded Mario Bros. ROM; the gap before it is zero-filled */
    . = 0x8F50000;

    .mariobros :
    {
        asm/mariobros.o(.text);
    }
    
    /* DWARF 2 sections */
    .debug_aranges  0 : { *(.debug_aranges) }
    .debug_pubnames 0 : { *(.debug_pubnames) }
    .debug_info     0 : { *(.debug_info) }
    .debug_abbrev   0 : { *(.debug_abbrev) }
    .debug_line     0 : { *(.debug_line) }
    .debug_frame    0 : { *(.debug_frame) }
    .debug_str      0 : { *(.debug_str) }
    .debug_loc      0 : { *(.debug_loc) }
    .debug_macinfo  0 : { *(.debug_macinfo) }

    /* Discard everything not specifically mentioned above. */
    /DISCARD/ :
    {
        *(*);
    }
}
