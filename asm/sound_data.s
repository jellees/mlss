	.include "asm/macros.inc"
	.include "asm/macros/sound.inc"

	.text
	.align 2, 0

@ The sound effects, with the songs between them like in the ROM. Every song has its own file.

	.include "asm/sound/song_00.inc"

	sequence dSoundEffect0 @ 0819BB30

sound_effect_000_track_1: @ Unused
	end_track

	.include "asm/sound/song_01.inc"
	.include "asm/sound/song_02.inc"
	.include "asm/sound/song_03.inc"
	.include "asm/sound/song_04.inc"
	.include "asm/sound/song_06.inc"
	.include "asm/sound/song_07.inc"

	sequence dSoundEffect1, 10 @ 081A0DA4
	track_offset sound_effect_001_track_1

sound_effect_001_track_1: @ Channel 10
	instrument 198
	volume 100
	note Bn5, 2
	note En6, 2
	note Cn6, 2
	note Fn6, 2
	note Dn6, 2
	note Gn6, 2
	note En6, 2
	note An6, 2
	note Fs6, 2
	note Bn6, 2
	note Gn6, 2
	note Cn7, 8
	volume 60
	note Cn7, 4
	volume 40
	note Cn7, 4
	end_track

	sequence dSoundEffect20, 1 @ 081A0DD0
	track_offset sound_effect_020_track_1

sound_effect_020_track_1: @ Channel 1
	instrument 222
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect21, 1 @ 081A0DDC
	track_offset sound_effect_021_track_1

sound_effect_021_track_1: @ Channel 1
	instrument 223
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect22, 1 @ 081A0DE8
	track_offset sound_effect_022_track_1

sound_effect_022_track_1: @ Channel 1
	instrument 224
	volume 220
	note Cn4, 140
	end_track

	sequence dSoundEffect23, 1 @ 081A0DF4
	track_offset sound_effect_023_track_1

sound_effect_023_track_1: @ Channel 1
	instrument 225
	volume 220
	note Cn4, 48
	end_track

	sequence dSoundEffect24, 1 @ 081A0E00
	track_offset sound_effect_024_track_1

sound_effect_024_track_1: @ Channel 1
	instrument 226
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect25, 1 @ 081A0E0C
	track_offset sound_effect_025_track_1

sound_effect_025_track_1: @ Channel 1
	instrument 227
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect26, 1 @ 081A0E18
	track_offset sound_effect_026_track_1

sound_effect_026_track_1: @ Channel 1
	instrument 123
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect27, 0 @ 081A0E24
	track_offset sound_effect_027_track_1

sound_effect_027_track_1: @ Channel 0
	instrument 229
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect28, 1 @ 081A0E30
	track_offset sound_effect_028_track_1

sound_effect_028_track_1: @ Channel 1
	instrument 230
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect29, 0 @ 081A0E3C
	track_offset sound_effect_029_track_1

sound_effect_029_track_1: @ Channel 0
	instrument 231
	volume 240
	note Cn4, 96
	end_track

	sequence dSoundEffect30, 0 @ 081A0E48
	track_offset sound_effect_030_track_1

sound_effect_030_track_1: @ Channel 0
	@ Bar 1
	instrument 232
	volume 240
	note Cn4, 192
	end_track

	sequence dSoundEffect31, 0 @ 081A0E54
	track_offset sound_effect_031_track_1

sound_effect_031_track_1: @ Channel 0
	instrument 233
	volume 220
	note Cn4, 48
	end_track

	sequence dSoundEffect32, 0 @ 081A0E60
	track_offset sound_effect_032_track_1

sound_effect_032_track_1: @ Channel 0
	@ Bar 1
	instrument 234
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect33, 1 @ 081A0E6C
	track_offset sound_effect_033_track_1

sound_effect_033_track_1: @ Channel 1
	instrument 236
	volume 250
	note Cn4, 96
	end_track

	sequence dSoundEffect34, 1 @ 081A0E78
	track_offset sound_effect_034_track_1

sound_effect_034_track_1: @ Channel 1
	@ Bar 1
	instrument 237
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect35, 1 @ 081A0E84
	track_offset sound_effect_035_track_1

sound_effect_035_track_1: @ Channel 1
	@ Bar 1
	instrument 238
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect36, 1 @ 081A0E90
	track_offset sound_effect_036_track_1

sound_effect_036_track_1: @ Channel 1
	instrument 239
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect37, 1 @ 081A0E9C
	track_offset sound_effect_037_track_1

sound_effect_037_track_1: @ Channel 1
	instrument 240
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect2, 0 @ 081A0EA8
	track_offset sound_effect_002_track_1

sound_effect_002_track_1: @ Channel 0
	tempo 120
	instrument 202
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect3, 0 @ 081A0EB8
	track_offset sound_effect_003_track_1

sound_effect_003_track_1: @ Channel 0
	tempo 120
	instrument 203
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect4, 0 @ 081A0EC8
	track_offset sound_effect_004_track_1

sound_effect_004_track_1: @ Channel 0
	tempo 120
	instrument 204
	volume 180
	note Cn4, 96
	end_track

	sequence dSoundEffect5, 0 @ 081A0ED8
	track_offset sound_effect_005_track_1

sound_effect_005_track_1: @ Channel 0
	instrument 205
	volume 220
	note Cn4, 96
	end_track

	sequence dSoundEffect6, 0 @ 081A0EE4
	track_offset sound_effect_006_track_1

sound_effect_006_track_1: @ Channel 0
	instrument 206
	volume 200
	note Cn4, 32
	end_track

	sequence dSoundEffect7, 0 @ 081A0EF0
	track_offset sound_effect_007_track_1

sound_effect_007_track_1: @ Channel 0
	instrument 207
	volume 160
	note Cn4, 96
	end_track

	sequence dSoundEffect8, 0 @ 081A0EFC
	track_offset sound_effect_008_track_1

sound_effect_008_track_1: @ Channel 0
	instrument 208
	volume 150
	note Cn4, 96
	end_track

	sequence dSoundEffect9, 0 @ 081A0F08
	track_offset sound_effect_009_track_1

sound_effect_009_track_1: @ Channel 0
	instrument 209
	volume 200
	note Cn4, 96
	end_track

	sequence dSoundEffect10, 0 @ 081A0F14
	track_offset sound_effect_010_track_1

sound_effect_010_track_1: @ Channel 0
	instrument 210
	volume 200
	note Cn4, 96
	end_track

	sequence dSoundEffect11, 0 @ 081A0F20
	track_offset sound_effect_011_track_1

sound_effect_011_track_1: @ Channel 0
	instrument 211
	volume 220
	note Cn4, 32
	end_track

	sequence dSoundEffect12, 0 @ 081A0F2C
	track_offset sound_effect_012_track_1

sound_effect_012_track_1: @ Channel 0
	instrument 212
	volume 200
	note Cn4, 64
	end_track

	sequence dSoundEffect13, 0 @ 081A0F38
	track_offset sound_effect_013_track_1

sound_effect_013_track_1: @ Channel 0
	instrument 213
	volume 230
	note Cn4, 96
	end_track

	sequence dSoundEffect14, 0 @ 081A0F44
	track_offset sound_effect_014_track_1

sound_effect_014_track_1: @ Channel 0
	instrument 214
	volume 200
	note Cn4, 32
	end_track

	sequence dSoundEffect15, 0 @ 081A0F50
	track_offset sound_effect_015_track_1

sound_effect_015_track_1: @ Channel 0
	instrument 215
	volume 200
	note Cn4, 48
	end_track

	sequence dSoundEffect16, 0 @ 081A0F5C
	track_offset sound_effect_016_track_1

sound_effect_016_track_1: @ Channel 0
	instrument 216
	volume 200
	note Cn4, 96
	end_track

	sequence dSoundEffect17, 0 @ 081A0F68
	track_offset sound_effect_017_track_1

sound_effect_017_track_1: @ Channel 0
	instrument 218
	volume 200
	note Cn4, 96
	end_track

	sequence dSoundEffect18, 0 @ 081A0F74
	track_offset sound_effect_018_track_1

sound_effect_018_track_1: @ Channel 0
	instrument 219
	volume 200
	note Cn4, 96
	end_track

	sequence dSoundEffect19, 0 @ 081A0F80
	track_offset sound_effect_019_track_1

sound_effect_019_track_1: @ Channel 0
	@ Bar 1
	instrument 220
	volume 200
	tie Cn4, 192
	@ Bar 2
	tie Cn4, 192
	@ Bar 3
	tie Cn4, 192
	@ Bar 4
	tie Cn4, 192
	jump sound_effect_019_track_1

	sequence dSoundEffect38, 0 @ 081A0F98
	track_offset sound_effect_038_track_1

sound_effect_038_track_1: @ Channel 0
	@ Bar 1
	instrument 200
	volume 250
	note Cn4, 192
	end_track

	sequence dSoundEffect39, 0 @ 081A0FA4
	track_offset sound_effect_039_track_1

sound_effect_039_track_1: @ Channel 0
	@ Bar 1
	instrument 201
	volume 250
	note Cn4, 192
	end_track

	sequence dSoundEffect40, 10, 11 @ 081A0FB0
	track_offset sound_effect_040_track_1
	track_offset sound_effect_040_track_2

sound_effect_040_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 4
	note Cn7, 2
	note Cn8, 4
	volume 20
	note Cn8, 6
	end_track

sound_effect_040_track_2: @ Channel 11
	instrument 195
	volume 80
	note An4, 2
	rest 2
	volume 20
	note An5, 2
	end_track

	sequence dSoundEffect41, 10, 11 @ 081A0FD4
	track_offset sound_effect_041_track_1
	track_offset sound_effect_041_track_2

sound_effect_041_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 4
	bend_range 48
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	end_track

sound_effect_041_track_2: @ Channel 11
	instrument 195
	volume 100
	note Cn4, 2
	rest 2
	end_track

	sequence dSoundEffect42, 10 @ 081A1018
	track_offset sound_effect_042_track_1

sound_effect_042_track_1: @ Channel 10
	tempo 130
	instrument 198
	volume 70
	bend_range 28
	pitch_bend 0
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	tie Gn4, 1
	pitch_bend 24
	tie Gn4, 1
	pitch_bend 32
	tie Gn4, 1
	pitch_bend 40
	tie Gn4, 1
	pitch_bend 48
	note Gn4, 1
	pitch_bend 56
	rest 2
	volume 80
	pitch_bend 0
	tie Dn5, 1
	pitch_bend 8
	tie Dn5, 1
	pitch_bend 16
	tie Dn5, 1
	pitch_bend 24
	tie Dn5, 1
	pitch_bend 32
	tie Dn5, 1
	pitch_bend 40
	tie Dn5, 1
	pitch_bend 48
	tie Dn5, 1
	pitch_bend 56
	note Dn5, 1
	volume 20
	note Dn5, 1
	end_track

	sequence dSoundEffect43, 0 @ 081A1078
	track_offset sound_effect_043_track_1

sound_effect_043_track_1: @ Channel 0
	@ Bar 1
	instrument 243
	volume 180
	note Cn4, 192
	end_track

sound_effect_043_track_2: @ Unused
	instrument 197
	volume 200
	bend_range 12
	pitch_bend -128
	tie An4, 4
	pitch_bend -120
	tie An4, 4
	pitch_bend -112
	volume 160
	tie An4, 4
	pitch_bend -104
	note An4, 4
	pitch_bend -96
	volume 140
	tie An4, 2
	pitch_bend -88
	tie An4, 2
	pitch_bend -80
	tie An4, 2
	pitch_bend -72
	volume 80
	tie An4, 2
	pitch_bend -64
	tie An4, 2
	pitch_bend -56
	tie An4, 2
	pitch_bend -48
	tie An4, 2
	pitch_bend -40
	note An4, 2
	pitch_bend -32
	volume 50
	tie An4, 1
	pitch_bend -24
	tie An4, 1
	pitch_bend -16
	tie An4, 1
	pitch_bend -8
	note An4, 1
	volume 20
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 2
	pitch_bend 24
	note An4, 2
	pitch_bend 32
	end_track

	sequence dSoundEffect44, 10 @ 081A10F8
	track_offset sound_effect_044_track_1

sound_effect_044_track_1: @ Channel 10
	instrument 198
	volume 65
	note Bn5, 8
	note En6, 24
	volume 20
	note En6, 8
	end_track

	sequence dSoundEffect45, 10 @ 081A110C
	track_offset sound_effect_045_track_1

sound_effect_045_track_1: @ Channel 10
	instrument 198
	volume 70
	bend_range 16
	pitch_bend 104
	tie An6, 4
	pitch_bend 96
	tie An6, 4
	pitch_bend 88
	tie An6, 4
	pitch_bend 80
	tie An6, 2
	pitch_bend 72
	tie An6, 2
	pitch_bend 64
	tie An6, 2
	pitch_bend 56
	tie An6, 1
	pitch_bend 48
	tie An6, 1
	pitch_bend 40
	tie An6, 1
	pitch_bend 32
	tie An6, 1
	pitch_bend 24
	tie An6, 1
	pitch_bend 16
	tie An6, 1
	pitch_bend 0
	tie An6, 1
	pitch_bend -16
	tie An6, 1
	pitch_bend -24
	tie An6, 1
	pitch_bend -32
	tie An6, 1
	pitch_bend -40
	tie An6, 1
	pitch_bend -48
	tie An6, 1
	pitch_bend -56
	tie An6, 1
	pitch_bend -64
	tie An6, 1
	pitch_bend -72
	tie An6, 1
	pitch_bend -80
	tie An6, 1
	pitch_bend -88
	tie An6, 1
	pitch_bend -96
	volume 20
	pitch_bend -104
	tie An6, 1
	pitch_bend -112
	tie An6, 1
	pitch_bend -120
	tie An6, 1
	pitch_bend -128
	note An6, 1
	pitch_bend 120
	end_track

	sequence dSoundEffect46, 11 @ 081A11A4
	track_offset sound_effect_046_track_1

sound_effect_046_track_1: @ Channel 11
	instrument 195
	volume 100
	note Bn3, 4
	rest 2
	note En6, 2
	end_track

	sequence dSoundEffect47, 10 @ 081A11B4
	track_offset sound_effect_047_track_1

sound_effect_047_track_1: @ Channel 10
	instrument 197
	volume 70
	bend_range 24
	pitch_bend 0
	tie An5, 4
	pitch_bend 16
	tie An5, 4
	pitch_bend 24
	tie An5, 4
	pitch_bend 32
	tie An5, 2
	pitch_bend 40
	tie An5, 2
	pitch_bend 48
	tie An5, 2
	pitch_bend 56
	note An5, 2
	pitch_bend 64
	volume 20
	tie An5, 2
	pitch_bend 72
	tie An5, 2
	pitch_bend 80
	tie An5, 2
	pitch_bend 88
	note An5, 2
	pitch_bend 96
	end_track

	sequence dSoundEffect48, 10 @ 081A11F8
	track_offset sound_effect_048_track_1

sound_effect_048_track_1: @ Channel 10
	instrument 197
	volume 70
	bend_range 16
	pitch_bend 0
	tie An4, 4
	pitch_bend 16
	tie An4, 4
	pitch_bend 24
	tie An4, 2
	pitch_bend 32
	tie An4, 2
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	volume 40
	tie An4, 1
	pitch_bend 72
	tie An4, 1
	pitch_bend 80
	note An4, 1
	pitch_bend 88
	note An4, 1
	pitch_bend 96
	volume 20
	tie An4, 1
	pitch_bend 104
	tie An4, 1
	pitch_bend 112
	tie An4, 1
	pitch_bend 120
	note An4, 1
	pitch_bend -128
	end_track

	sequence dSoundEffect49, 10, 11 @ 081A1250
	track_offset sound_effect_049_track_1
	track_offset sound_effect_049_track_2

sound_effect_049_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 4
	note An5, 1
	note Dn5, 1
	end_track

sound_effect_049_track_2: @ Channel 11
	instrument 195
	volume 100
	note Cn5, 2
	rest 2
	note Cn6, 1
	end_track

	sequence dSoundEffect50, 10 @ 081A126C
	track_offset sound_effect_050_track_1

sound_effect_050_track_1: @ Channel 10
	tempo 130
	instrument 198
	bend_range 24
	volume 70
	pitch_bend 0
	tie Dn5, 1
	pitch_bend 8
	tie Dn5, 1
	pitch_bend 16
	tie Dn5, 1
	pitch_bend 24
	tie Dn5, 1
	pitch_bend 32
	tie Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 48
	rest 2
	volume 80
	pitch_bend 0
	tie Dn5, 1
	pitch_bend -8
	tie Dn5, 1
	pitch_bend -16
	tie Dn5, 1
	pitch_bend -24
	tie Dn5, 1
	pitch_bend -32
	tie Dn5, 1
	pitch_bend -40
	tie Dn5, 1
	pitch_bend -48
	note Dn5, 1
	pitch_bend -56
	volume 20
	note Dn5, 2
	end_track

	sequence dSoundEffect51, 10 @ 081A12C4
	track_offset sound_effect_051_track_1

sound_effect_051_track_1: @ Channel 10
	instrument 198
	volume 80
	note Cn6, 1
	note Gn5, 1
	note Cn5, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	volume 40
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 4
	volume 80
	note Cn6, 1
	note Gn5, 1
	note Cn5, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	volume 40
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 4
	volume 80
	note Cn6, 1
	note Gn5, 1
	note Cn5, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	volume 40
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	rest 1
	note Gn4, 1
	note Cn4, 1
	note Gn3, 1
	end_track

	sequence dSoundEffect52, 10, 11 @ 081A1350
	track_offset sound_effect_052_track_1
	track_offset sound_effect_052_track_2

sound_effect_052_track_1: @ Channel 10
	tempo 100
	instrument 198
	bend_range 24
	volume 32
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 32
	note Cn6, 1
	pitch_bend 40
	note Cn6, 1
	pitch_bend 0
	rest 2
	volume 64
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	tempo 100
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 32
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 32
	tempo 80
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 32
	tempo 60
	volume 32
	pitch_bend 0
	note Cn6, 1
	pitch_bend 8
	note Cn6, 1
	pitch_bend 16
	note Cn6, 1
	pitch_bend 24
	note Cn6, 1
	pitch_bend 32
	end_track

sound_effect_052_track_2: @ Channel 11
	instrument 195
	volume 30
	note Cn5, 6
	rest 2
	volume 60
	note Cn5, 24
	volume 40
	note Cn5, 8
	volume 20
	note Cn5, 8
	end_track

	sequence dSoundEffect53, 10 @ 081A1414
	track_offset sound_effect_053_track_1

sound_effect_053_track_1: @ Channel 10
	instrument 198
	volume 65
	note En6, 12
	note Gn6, 12
	note En7, 12
	note Cn7, 12
	note Dn7, 12
	note Gn7, 12
	volume 25
	note Gn7, 6
	end_track

	sequence dSoundEffect54, 10 @ 081A1430
	track_offset sound_effect_054_track_1

sound_effect_054_track_1: @ Channel 10
	instrument 198
	volume 70
	note En7, 2
	note Cn7, 2
	end_track

	sequence dSoundEffect55, 10 @ 081A1440
	track_offset sound_effect_055_track_1

sound_effect_055_track_1: @ Channel 10
	instrument 198
	volume 80
	note Gn3, 2
	note Cn4, 2
	note Gn4, 2
	note Cn5, 2
	note Gn5, 2
	note Cn6, 2
	volume 30
	note Gn3, 2
	note Cn4, 2
	note Gn4, 2
	note Cn5, 2
	note Gn5, 2
	note Cn6, 2
	end_track

	sequence dSoundEffect56, 10, 11 @ 081A1464
	track_offset sound_effect_056_track_1
	track_offset sound_effect_056_track_2

sound_effect_056_track_1: @ Channel 10
	instrument 197
	volume 90
	note An1, 2
	note En2, 2
	note An2, 2
	note En3, 1
	note An3, 1
	end_track

sound_effect_056_track_2: @ Channel 11
	instrument 195
	volume 90
	rest 8
	note An2, 2
	note An4, 2
	note An3, 2
	rest 4
	note An3, 2
	rest 4
	note An3, 2
	rest 2
	volume 20
	note An3, 2
	end_track

	sequence dSoundEffect57, 10 @ 081A1494
	track_offset sound_effect_057_track_1

sound_effect_057_track_1: @ Channel 10
	instrument 198
	bend_range 48
	volume 70
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	tie Cn5, 1
	pitch_bend 32
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	tie Cn5, 1
	pitch_bend 56
	note Cn5, 1
	pitch_bend 64
	volume 30
	pan 150
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	tie Cn5, 1
	pitch_bend 32
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	tie Cn5, 1
	pitch_bend 56
	note Cn5, 1
	pitch_bend 64
	volume 10
	pan 100
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	tie Cn5, 1
	pitch_bend 32
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	tie Cn5, 1
	pitch_bend 56
	note Cn5, 1
	pitch_bend 64
	end_track

	sequence dSoundEffect58, 10 @ 081A1524
	track_offset sound_effect_058_track_1

sound_effect_058_track_1: @ Channel 10
	instrument 198
	volume 80
	note Cn7, 4
	volume 30
	note Cn7, 4
	volume 80
	note Cn7, 4
	volume 30
	note Cn7, 4
	volume 40
	note Cn7, 4
	volume 10
	note Cn7, 4
	volume 80
	note Cn7, 4
	volume 30
	note Cn7, 4
	volume 80
	note Cn7, 4
	volume 30
	note Cn7, 4
	volume 80
	note Cn7, 4
	volume 30
	note Cn7, 4
	volume 40
	note Cn7, 4
	volume 10
	note Cn7, 4
	volume 40
	note Cn7, 4
	volume 10
	note Cn7, 4
	end_track

	sequence dSoundEffect59, 10, 11 @ 081A156C
	track_offset sound_effect_059_track_1
	track_offset sound_effect_059_track_2

sound_effect_059_track_1: @ Channel 10
	instrument 198
	volume 80
	note Gn1, 4
	note Gn7, 2
	note Cn8, 2
	note Gn8, 2
	note Cn8, 2
	note Gn8, 2
	note Cn9, 2
	volume 20
	note Gn7, 2
	note Cn8, 2
	note Gn8, 2
	note Cn8, 2
	note Gn8, 2
	note Cn9, 2
	volume 10
	note Gn7, 2
	note Cn8, 2
	note Gn8, 2
	note Cn8, 2
	note Gn8, 2
	note Cn9, 2
	volume 5
	note Gn7, 2
	note Cn8, 2
	note Gn8, 2
	note Cn8, 2
	note Gn8, 2
	note Cn9, 2
	end_track

sound_effect_059_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 8
	end_track

	sequence dSoundEffect60, 10, 11 @ 081A15B8
	track_offset sound_effect_060_track_1
	track_offset sound_effect_060_track_2

sound_effect_060_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 20
	pitch_bend 0
	tie Bn5, 1
	pitch_bend -16
	tie Bn5, 1
	pitch_bend -24
	tie Bn5, 1
	pitch_bend -32
	tie Bn5, 1
	pitch_bend -40
	tie Bn5, 1
	pitch_bend -48
	tie Bn5, 1
	pitch_bend -56
	tie Bn5, 1
	pitch_bend -64
	tie Bn5, 1
	pitch_bend -72
	tie Bn5, 1
	pitch_bend -80
	tie Bn5, 1
	pitch_bend -88
	tie Bn5, 1
	pitch_bend -96
	tie Bn5, 1
	pitch_bend -104
	note Bn5, 1
	volume 140
	pitch_bend 0
	note Gn2, 2
	note Dn3, 2
	rest 2
	note Gn5, 2
	rest 2
	volume 10
	note Gn5, 2
	end_track

sound_effect_060_track_2: @ Channel 11
	instrument 195
	volume 100
	rest 13
	note Cn5, 3
	end_track

	sequence dSoundEffect61, 10, 11 @ 081A1620
	track_offset sound_effect_061_track_1
	track_offset sound_effect_061_track_2

sound_effect_061_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	tie Gn3, 1
	pitch_bend 16
	note Gn3, 1
	pitch_bend 32
	note Gn3, 1
	pitch_bend 40
	note Gn3, 1
	pitch_bend 0
	rest 20
	tie Cn4, 1
	pitch_bend -16
	tie Cn4, 1
	pitch_bend -32
	note Cn4, 1
	rest 8
	tie Gn3, 1
	pitch_bend 16
	note Gn3, 1
	pitch_bend 32
	note Gn3, 1
	pitch_bend 40
	note Gn3, 1
	pitch_bend 0
	rest 20
	tie Cn4, 1
	pitch_bend -16
	tie Cn4, 1
	pitch_bend -32
	note Cn4, 1
	end_track

sound_effect_061_track_2: @ Channel 11
	instrument 195
	volume 100
	note An3, 4
	rest 20
	note An4, 2
	rest 8
	note An3, 4
	rest 20
	note An4, 2
	end_track

	sequence dSoundEffect62, 10, 11 @ 081A1680
	track_offset sound_effect_062_track_1
	track_offset sound_effect_062_track_2

sound_effect_062_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 12
	note Cn7, 2
	note Cn8, 22
	volume 20
	note Cn8, 8
	end_track

sound_effect_062_track_2: @ Channel 11
	instrument 195
	volume 80
	note An4, 4
	note An3, 8
	volume 20
	note An5, 32
	end_track

	sequence dSoundEffect63, 11 @ 081A16A4
	track_offset sound_effect_063_track_1

sound_effect_063_track_1: @ Channel 11
	instrument 195
	volume 80
	note Cn7, 4
	rest 4
	note Cn6, 4
	rest 4
	note Cn5, 4
	rest 4
	note Cn4, 4
	rest 4
	volume 40
	note Cn7, 4
	rest 4
	note Cn6, 4
	rest 4
	note Cn5, 4
	rest 4
	note Cn4, 4
	rest 4
	end_track

	sequence dSoundEffect64, 10, 11 @ 081A16D0
	track_offset sound_effect_064_track_1
	track_offset sound_effect_064_track_2

sound_effect_064_track_1: @ Channel 10
	instrument 197
	volume 100
	note Cn1, 3
	rest 3
	note Gn1, 3
	rest 3
	note Cn2, 3
	rest 3
	note Gn2, 3
	end_track

sound_effect_064_track_2: @ Channel 11
	instrument 195
	volume 120
	note An3, 3
	rest 3
	note An3, 3
	rest 3
	note An3, 3
	rest 3
	note En4, 4
	note Cn4, 12
	note Bn3, 4
	note An3, 4
	note Gn3, 4
	volume 60
	note Bn3, 4
	note An3, 4
	note Gn3, 4
	volume 20
	note Bn3, 4
	note An3, 4
	note Gn3, 4
	end_track

	sequence dSoundEffect65, 11 @ 081A1714
	track_offset sound_effect_065_track_1

sound_effect_065_track_1: @ Channel 11
	instrument 195
	volume 120
	note Gn4, 2
	rest 2
	note En4, 2
	rest 2
	note Cn4, 2
	rest 2
	note An3, 2
	rest 8
	note Gn4, 2
	rest 2
	note En4, 2
	rest 2
	note Cn4, 2
	rest 2
	note An3, 2
	end_track

	sequence dSoundEffect66, 10, 11 @ 081A173C
	track_offset sound_effect_066_track_1
	track_offset sound_effect_066_track_2

sound_effect_066_track_1: @ Channel 10
	instrument 198
	volume 100
	note Bn2, 2
	note En2, 2
	note Bn7, 1
	rest 2
	note Bn8, 1
	note Cn9, 4
	volume 20
	note Cn9, 4
	end_track

sound_effect_066_track_2: @ Channel 11
	instrument 195
	volume 120
	note Cn5, 3
	rest 2
	note An3, 2
	volume 30
	note Gn6, 10
	end_track

	sequence dSoundEffect67, 10, 11 @ 081A1768
	track_offset sound_effect_067_track_1
	track_offset sound_effect_067_track_2

sound_effect_067_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 16
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	note Cn3, 1
	pitch_bend 0
	rest 8
	tie Gn5, 1
	pitch_bend -8
	tie Gn5, 1
	pitch_bend -16
	tie Gn5, 1
	pitch_bend -24
	note Gn5, 1
	pitch_bend 0
	volume 30
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	note Cn3, 1
	pitch_bend 0
	rest 8
	tie Gn5, 1
	pitch_bend -8
	tie Gn5, 1
	pitch_bend -16
	tie Gn5, 1
	pitch_bend -24
	note Gn5, 1
	pitch_bend 0
	end_track

sound_effect_067_track_2: @ Channel 11
	instrument 195
	volume 80
	note An3, 2
	rest 10
	note An4, 2
	volume 20
	note An3, 2
	rest 10
	note An4, 2
	end_track

	sequence dSoundEffect68, 10, 11 @ 081A17DC
	track_offset sound_effect_068_track_1
	track_offset sound_effect_068_track_2

sound_effect_068_track_1: @ Channel 10
	instrument 197
	volume 10
	rest 10
	note Gn8, 4
	note Gs8, 4
	note An8, 4
	end_track

sound_effect_068_track_2: @ Channel 11
	instrument 195
	volume 80
	note An6, 2
	rest 2
	note An4, 4
	rest 2
	note An7, 4
	note An5, 4
	volume 30
	note An5, 4
	end_track

	sequence dSoundEffect70, 10, 11 @ 081A1804
	track_offset sound_effect_070_track_1
	track_offset sound_effect_070_track_2

sound_effect_070_track_1: @ Channel 10
	instrument 198
	volume 200
	note Gn2, 2
	note Cn2, 2
	end_track

sound_effect_070_track_2: @ Channel 11
	instrument 195
	volume 200
	note Gn2, 2
	note Cn2, 2
	note Gn4, 2
	rest 2
	note En4, 2
	rest 2
	note Gn4, 2
	rest 2
	note En4, 2
	rest 2
	note Cn4, 2
	rest 2
	note Cn4, 2
	rest 2
	note An3, 2
	rest 2
	note An3, 2
	rest 2
	volume 60
	note Cn4, 2
	rest 2
	note Cn4, 2
	rest 2
	note An3, 2
	rest 2
	note An3, 2
	rest 2
	end_track

	sequence dSoundEffect71, 10 @ 081A1850
	track_offset sound_effect_071_track_1

sound_effect_071_track_1: @ Channel 10
	instrument 198
	volume 180
	bend_range 16
	pitch_bend 0
	tie An2, 4
	pitch_bend -32
	tie An2, 4
	pitch_bend -56
	note An2, 2
	end_track

	sequence dSoundEffect72, 10 @ 081A186C
	track_offset sound_effect_072_track_1

sound_effect_072_track_1: @ Channel 10
	instrument 198
	volume 80
	note Dn5, 1
	rest 1
	note En5, 1
	rest 1
	note Fs5, 1
	rest 1
	note Gs5, 1
	rest 1
	note As5, 1
	rest 1
	note Cn6, 1
	rest 1
	note Dn6, 1
	rest 1
	note En6, 1
	rest 1
	note Fs6, 1
	volume 40
	note En5, 1
	rest 1
	note Fs5, 1
	rest 1
	note Gs5, 1
	rest 1
	note As5, 1
	rest 1
	note Cn6, 1
	rest 1
	note Dn6, 1
	rest 1
	note En6, 1
	rest 1
	note Fs6, 1
	volume 20
	note En5, 1
	rest 1
	note Fs5, 1
	rest 1
	note Gs5, 1
	rest 1
	note As5, 1
	rest 1
	note Cn6, 1
	rest 1
	note Dn6, 1
	rest 1
	note En6, 1
	rest 1
	note Fs6, 1
	end_track

	sequence dSoundEffect73, 10 @ 081A18D8
	track_offset sound_effect_073_track_1

sound_effect_073_track_1: @ Channel 10
	instrument 198
	volume 80
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	volume 50
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	volume 30
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	volume 10
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	note Gn6, 1
	note Gs6, 1
	end_track

	sequence dSoundEffect74, 10 @ 081A1968
	track_offset sound_effect_074_track_1

sound_effect_074_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 12
	tie Cn4, 1
	pitch_bend 16
	tie Cn4, 1
	pitch_bend 32
	tie Cn4, 1
	pitch_bend 64
	tie Cn4, 1
	pitch_bend -128
	tie Cn4, 1
	pitch_bend -1
	tie Cn4, 1
	pitch_bend -128
	tie Cn4, 1
	pitch_bend 64
	note Cn4, 1
	pitch_bend 32
	note Cn4, 1
	pitch_bend 16
	note Cn4, 1
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 32
	tie Dn4, 1
	pitch_bend 64
	tie Dn4, 1
	pitch_bend -128
	tie Dn4, 1
	pitch_bend -1
	tie Dn4, 1
	pitch_bend -128
	tie Dn4, 1
	pitch_bend 64
	note Dn4, 1
	pitch_bend 32
	note Dn4, 1
	pitch_bend 16
	note Dn4, 1
	tie En4, 1
	pitch_bend 16
	tie En4, 1
	pitch_bend 32
	tie En4, 1
	pitch_bend 64
	tie En4, 1
	pitch_bend -128
	tie En4, 1
	pitch_bend -1
	tie En4, 1
	pitch_bend -128
	tie En4, 1
	pitch_bend 64
	note En4, 1
	pitch_bend 32
	note En4, 1
	pitch_bend 16
	note En4, 1
	tie Fn4, 1
	pitch_bend 16
	tie Fn4, 1
	pitch_bend 32
	tie Fn4, 1
	pitch_bend 64
	tie Fn4, 1
	pitch_bend -128
	tie Fn4, 1
	pitch_bend -1
	tie Fn4, 1
	pitch_bend -128
	tie Fn4, 1
	pitch_bend 64
	note Fn4, 1
	pitch_bend 32
	note Fn4, 1
	pitch_bend 16
	note Fn4, 1
	volume 30
	tie Gn4, 1
	pitch_bend 16
	tie Gn4, 1
	pitch_bend 32
	tie Gn4, 1
	pitch_bend 64
	tie Gn4, 1
	pitch_bend -128
	tie Gn4, 1
	pitch_bend -1
	tie Gn4, 1
	pitch_bend -128
	tie Gn4, 1
	pitch_bend 64
	note Gn4, 1
	pitch_bend 32
	note Gn4, 1
	pitch_bend 16
	note Gn4, 1
	end_track

	sequence dSoundEffect75, 10 @ 081A1A58
	track_offset sound_effect_075_track_1

sound_effect_075_track_1: @ Channel 10
	instrument 198
	volume 80
	note Fn3, 1
	note Fs3, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	volume 50
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	volume 30
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	end_track

	sequence dSoundEffect76, 10 @ 081A1AF8
	track_offset sound_effect_076_track_1

sound_effect_076_track_1: @ Channel 10
	instrument 198
	volume 80
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	note Cs6, 1
	note Cn6, 1
	note Bn5, 1
	note As5, 1
	note An5, 1
	note Gs5, 1
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	volume 50
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	note Cs6, 1
	note Cn6, 1
	note Bn5, 1
	note As5, 1
	note An5, 1
	note Gs5, 1
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	volume 20
	note Ds6, 1
	note Dn6, 1
	note Cs6, 1
	note Cn6, 1
	note Bn5, 1
	note As5, 1
	note An5, 1
	note Gs5, 1
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	note Bn4, 1
	note As4, 1
	end_track

	sequence dSoundEffect77, 10 @ 081A1B74
	track_offset sound_effect_077_track_1

sound_effect_077_track_1: @ Channel 10
	instrument 198
	volume 80
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	rest 3
	volume 50
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	rest 3
	volume 20
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	end_track

	sequence dSoundEffect78, 10 @ 081A1BBC
	track_offset sound_effect_078_track_1

sound_effect_078_track_1: @ Channel 10
	instrument 198
	volume 100
	bend_range 48
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	tie Cn5, 1
	pitch_bend 32
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect79, 10, 11 @ 081A1BE8
	track_offset sound_effect_079_track_1
	track_offset sound_effect_079_track_2

sound_effect_079_track_1: @ Channel 10
	instrument 198
	volume 80
	note Cn6, 1
	note Bn5, 11
	note Gs6, 1
	note Gn5, 23
	volume 40
	note Gn5, 8
	volume 20
	note Gn5, 8
	end_track

sound_effect_079_track_2: @ Channel 11
	instrument 195
	volume 60
	note Cn6, 3
	rest 9
	note Cn6, 3
	end_track

	sequence dSoundEffect80, 10, 11 @ 081A1C10
	track_offset sound_effect_080_track_1
	track_offset sound_effect_080_track_2

sound_effect_080_track_1: @ Channel 10
	instrument 196
	volume 180
	note An2, 1
	note Gn2, 3
	volume 50
	note Gn2, 2
	rest 4
	volume 180
	note An2, 1
	note Gn2, 19
	volume 50
	note Gn2, 4
	volume 30
	note Gn2, 4
	end_track

sound_effect_080_track_2: @ Channel 11
	instrument 195
	volume 20
	note An4, 1
	note Gn4, 3
	volume 10
	note Gn4, 2
	rest 4
	volume 20
	note An4, 1
	note Gn4, 19
	volume 10
	note Gn4, 4
	volume 5
	note Gn4, 4
	end_track

	sequence dSoundEffect81, 10, 11 @ 081A1C50
	track_offset sound_effect_081_track_1
	track_offset sound_effect_081_track_2

sound_effect_081_track_1: @ Channel 10
	instrument 198
	volume 80
	note Cn6, 1
	note Fn5, 7
	volume 20
	note Cn6, 1
	note Fn5, 7
	rest 8
	volume 80
	note Gn6, 1
	note Cn6, 7
	note Fs6, 1
	note Bn5, 7
	note Gn6, 1
	note Cn6, 7
	volume 20
	note Fs6, 1
	note Bn5, 7
	note Gn6, 1
	note Cn6, 7
	end_track

sound_effect_081_track_2: @ Channel 11
	instrument 195
	volume 40
	note Fn5, 8
	volume 20
	note Fn5, 8
	rest 8
	volume 40
	note Cn6, 8
	note Bn5, 8
	note Cn6, 8
	volume 20
	note Bn5, 8
	note Cn6, 8
	end_track

	sequence dSoundEffect82, 10 @ 081A1C9C
	track_offset sound_effect_082_track_1

sound_effect_082_track_1: @ Channel 10
	instrument 198
	volume 80
	note En3, 2
	rest 1
	note Gn3, 2
	rest 1
	note Cn4, 2
	rest 1
	note En4, 2
	rest 1
	note Gn4, 2
	rest 1
	note Cn5, 2
	rest 1
	note En5, 2
	rest 1
	note Gn5, 2
	rest 1
	note Cn6, 2
	rest 1
	note En6, 2
	note Fn3, 1
	rest 1
	note An3, 2
	rest 1
	note Cn4, 2
	rest 1
	note Fn4, 2
	rest 1
	note An4, 2
	rest 1
	note Cn5, 2
	rest 1
	note Fn5, 2
	rest 1
	note An5, 2
	rest 1
	note Cn6, 2
	rest 1
	note Fn6, 1
	note Gn3, 1
	rest 1
	note Bn3, 2
	rest 1
	note Dn4, 2
	rest 1
	note Gn4, 2
	rest 1
	note Bn4, 2
	rest 1
	note Dn5, 2
	rest 1
	note Gn5, 2
	rest 1
	note Bn5, 2
	rest 1
	note Dn6, 2
	rest 1
	note Gn6, 1
	end_track

	sequence dSoundEffect83, 11 @ 081A1D18
	track_offset sound_effect_083_track_1

sound_effect_083_track_1: @ Channel 11
	instrument 195
	volume 40
	note An5, 4
	volume 100
	note An6, 1
	note An4, 2
	rest 4
	volume 40
	note An5, 4
	volume 100
	note An6, 1
	note An4, 2
	end_track

	sequence dSoundEffect84, 11 @ 081A1D38
	track_offset sound_effect_084_track_1

sound_effect_084_track_1: @ Channel 11
	instrument 195
	volume 100
	note Cn4, 2
	rest 3
	note An6, 3
	end_track

	sequence dSoundEffect85, 10, 11 @ 081A1D48
	track_offset sound_effect_085_track_1
	track_offset sound_effect_085_track_2

sound_effect_085_track_1: @ Channel 10
	instrument 196
	volume 80
	note Gn2, 1
	note An2, 1
	note Bn2, 1
	note Cn3, 1
	end_track

sound_effect_085_track_2: @ Channel 11
	instrument 195
	volume 100
	note An4, 4
	rest 4
	note Cn4, 4
	note An3, 24
	volume 40
	note An3, 8
	volume 20
	note An3, 8
	end_track

	sequence dSoundEffect69, 11 @ 081A1D70
	track_offset sound_effect_069_track_1

sound_effect_069_track_1: @ Channel 11
	instrument 195
	volume 80
	note An4, 4
	note Dn3, 4
	rest 16
	note An3, 4
	note An5, 4
	note An4, 16
	volume 50
	note An4, 16
	volume 25
	note An4, 8
	volume 10
	note An4, 8
	end_track

	.include "asm/sound/song_05.inc"

	sequence dSoundEffect86, 11 @ 081A296C
	track_offset sound_effect_086_track_1

sound_effect_086_track_1: @ Channel 11
	instrument 195
	volume 100
	note En4, 4
	rest 4
	note Cn5, 12
	note Bn4, 12
	note An4, 12
	volume 40
	note Cn5, 10
	note Bn4, 10
	note An4, 10
	volume 20
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	end_track

	sequence dSoundEffect87, 11 @ 081A2990
	track_offset sound_effect_087_track_1

sound_effect_087_track_1: @ Channel 11
	instrument 195
	volume 100
	note Cn4, 2
	note Dn4, 2
	note En4, 2
	rest 4
	note Cn5, 4
	note Bn4, 4
	note An4, 4
	volume 40
	note Cn5, 4
	note Bn4, 4
	note An4, 4
	volume 20
	note Cn4, 2
	note Dn4, 2
	note En4, 2
	rest 4
	note Cn5, 4
	note Bn4, 4
	note An4, 4
	end_track

	sequence dSoundEffect89, 11 @ 081A29C0
	track_offset sound_effect_089_track_1

sound_effect_089_track_1: @ Channel 11
	instrument 195
	volume 100
	note Cn4, 2
	note Cn6, 2
	note Cn5, 2
	volume 40
	note Gn5, 2
	note Fn5, 2
	note En5, 2
	volume 20
	note Gn5, 2
	note Fn5, 2
	note En5, 2
	end_track

	sequence dSoundEffect88, 11 @ 081A29E0
	track_offset sound_effect_088_track_1

sound_effect_088_track_1: @ Channel 11
	instrument 195
	volume 40
	note Fn4, 8
	volume 100
	note Fn4, 8
	volume 40
	note Fn4, 8
	volume 100
	note Fn4, 32
	volume 40
	note Fn4, 24
	volume 20
	note Fn4, 12
	end_track

	sequence dSoundEffect90, 11 @ 081A2A00
	track_offset sound_effect_090_track_1

sound_effect_090_track_1: @ Channel 11
	instrument 195
	volume 100
	note Gn5, 2
	note Fn5, 2
	note En5, 2
	rest 2
	volume 40
	note Gn4, 2
	note Fn4, 2
	note En4, 2
	rest 2
	jump sound_effect_090_track_1
	end_track

	sequence dSoundEffect91, 10, 11 @ 081A2A20
	track_offset sound_effect_091_track_1
	track_offset sound_effect_091_track_2

sound_effect_091_track_1: @ Channel 10
	instrument 198
	volume 70
	rest 4
	bend_range 12
	pitch_bend 0
	tie Cn3, 2
	pitch_bend 8
	tie Cn3, 2
	pitch_bend 16
	tie Cn3, 2
	pitch_bend 24
	tie Cn3, 2
	pitch_bend 32
	tie Cn3, 2
	pitch_bend 40
	tie Cn3, 2
	pitch_bend 48
	tie Cn3, 2
	pitch_bend 56
	tie Cn3, 2
	pitch_bend 64
	tie Cn3, 2
	pitch_bend 72
	tie Cn3, 2
	pitch_bend 80
	tie Cn3, 2
	pitch_bend 88
	note Cn3, 2
	pitch_bend 96
	end_track

sound_effect_091_track_2: @ Channel 11
	instrument 195
	volume 70
	note Cn4, 4
	note Cn6, 2
	note Cn5, 24
	volume 40
	note Cn5, 12
	volume 40
	note Cn5, 12
	end_track

	sequence dSoundEffect92, 10, 11 @ 081A2A80
	track_offset sound_effect_092_track_1
	track_offset sound_effect_092_track_2

sound_effect_092_track_1: @ Channel 10
	instrument 198
	volume 70
	rest 4
	bend_range 12
	pitch_bend 0
	note Cn3, 1
	note Gn3, 1
	pitch_bend 8
	note Cn3, 1
	note Gn3, 1
	pitch_bend 16
	note Cn3, 1
	note Gn3, 1
	pitch_bend 24
	note Cn3, 1
	note Gn3, 1
	pitch_bend 32
	note Cn3, 1
	note Gn3, 1
	pitch_bend 40
	note Cn3, 1
	note Gn3, 1
	pitch_bend 48
	note Cn3, 1
	note Gn3, 1
	pitch_bend 56
	note Cn3, 1
	note Gn3, 1
	pitch_bend 64
	note Cn3, 1
	note Gn3, 1
	pitch_bend 72
	note Cn3, 1
	note Gn3, 1
	pitch_bend 80
	note Cn3, 1
	note Gn3, 1
	pitch_bend 88
	note Cn3, 1
	note Gn3, 1
	pitch_bend 96
	note Cn3, 1
	note Gn3, 1
	pitch_bend 104
	note Cn3, 1
	note Gn3, 1
	pitch_bend 112
	note Cn3, 1
	note Gn3, 1
	pitch_bend 120
	note Cn3, 1
	note Gn3, 1
	pitch_bend -128
	end_track

sound_effect_092_track_2: @ Channel 11
	instrument 195
	volume 70
	note Cn4, 4
	note Cn6, 2
	note Cn5, 24
	volume 40
	note Cn5, 12
	volume 40
	note Cn5, 12
	end_track

	sequence dSoundEffect95, 10 @ 081A2B04
	track_offset sound_effect_095_track_1

sound_effect_095_track_1: @ Channel 10
	instrument 198
	volume 100
	bend_range 48
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	tie Cn5, 1
	pitch_bend 32
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect96, 10 @ 081A2B30
	track_offset sound_effect_096_track_1

sound_effect_096_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 120
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	volume 40
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	volume 20
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	end_track

	sequence dSoundEffect97, 10 @ 081A2B58
	track_offset sound_effect_097_track_1

sound_effect_097_track_1: @ Channel 10
	instrument 198
	volume 100
	bend_range 48
	pitch_bend 0
	note An4, 4
	pitch_bend -8
	note An4, 4
	pitch_bend -16
	note An4, 4
	pitch_bend -24
	volume 60
	note An4, 2
	pitch_bend -32
	volume 20
	note An4, 2
	pitch_bend -40
	end_track

	sequence dSoundEffect93, 10 @ 081A2B80
	track_offset sound_effect_093_track_1

sound_effect_093_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 24
	pitch_bend 0
	note Cn5, 1
	pitch_bend 8
	note Cn5, 1
	pitch_bend 16
	note Cn5, 1
	pitch_bend 24
	note Cn5, 1
	volume 20
	pitch_bend 16
	note Cn5, 1
	pitch_bend 24
	note Cn5, 1
	volume 80
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	volume 40
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	volume 20
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	pitch_bend 0
	note En5, 1
	pitch_bend 8
	note En5, 1
	pitch_bend 16
	note En5, 1
	pitch_bend 24
	note En5, 1
	pitch_bend 32
	note En5, 1
	pitch_bend 40
	note En5, 1
	end_track

	sequence dSoundEffect94, 10 @ 081A2CCC
	track_offset sound_effect_094_track_1

sound_effect_094_track_1: @ Channel 10
	instrument 198
	volume 60
	bend_range 24
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	jump sound_effect_094_track_1
	end_track

	sequence dSoundEffect98, 10, 11 @ 081A2D00
	track_offset sound_effect_098_track_1
	track_offset sound_effect_098_track_2

sound_effect_098_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 24
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	volume 20
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	volume 70
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	volume 40
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	volume 20
	pitch_bend 0
	note Dn5, 1
	pitch_bend 8
	note Dn5, 1
	pitch_bend 16
	note Dn5, 1
	pitch_bend 24
	note Dn5, 1
	pitch_bend 32
	note Dn5, 1
	pitch_bend 40
	note Dn5, 1
	end_track

sound_effect_098_track_2: @ Channel 11
	instrument 195
	volume 80
	note Cn6, 4
	rest 2
	note Cn7, 2
	rest 2
	note Gn6, 2
	rest 2
	note Cn6, 2
	rest 2
	note Gn5, 2
	rest 2
	note Cn7, 2
	rest 2
	note Gn6, 2
	rest 2
	note Cn6, 2
	rest 2
	note Gn5, 2
	rest 2
	volume 30
	note Cn7, 2
	rest 2
	note Gn6, 2
	rest 2
	note Cn6, 2
	rest 2
	note Gn5, 2
	end_track

	sequence dSoundEffect99, 10, 11 @ 081A2DF8
	track_offset sound_effect_099_track_1
	track_offset sound_effect_099_track_2

sound_effect_099_track_1: @ Channel 10
	instrument 198
	volume 200
	bend_range 32
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	note Cn3, 1
	pitch_bend 32
	pitch_bend 0
	rest 5
	volume 150
	note Fs5, 2
	end_track

sound_effect_099_track_2: @ Channel 11
	instrument 195
	volume 120
	rest 2
	note Gn4, 2
	rest 2
	note An6, 3
	end_track

sound_effect_099_track_3: @ Unused
	instrument 198
	volume 80
	note Dn4, 2
	note Gn4, 2
	rest 2
	note Dn5, 2
	note Gn5, 2
	volume 70
	bend_range 24
	pitch_bend 0
	tie Gn6, 1
	pitch_bend -8
	tie Gn6, 1
	pitch_bend -16
	tie Gn6, 1
	pitch_bend -24
	tie Gn6, 1
	pitch_bend -32
	tie Gn6, 1
	pitch_bend -40
	tie Gn6, 1
	pitch_bend -48
	tie Gn6, 1
	pitch_bend -56
	tie Gn6, 1
	pitch_bend -64
	tie Gn6, 1
	pitch_bend -72
	tie Gn6, 1
	pitch_bend -80
	tie Gn6, 1
	pitch_bend -88
	note Gn6, 1
	pitch_bend -96
	end_track

sound_effect_099_track_4: @ Unused
	instrument 195
	volume 80
	note Dn4, 2
	note Gn5, 2
	note Gn3, 2
	note Dn6, 4
	note Gn6, 4
	volume 30
	note Gn6, 4
	volume 10
	note Gn6, 4
	end_track

	sequence dSoundEffect100, 10, 11 @ 081A2E98
	track_offset sound_effect_100_track_1
	track_offset sound_effect_100_track_2

sound_effect_100_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 32
	pitch_bend 0
	note Cn3, 1
	pitch_bend -8
	note Cn3, 1
	pitch_bend -16
	note Cn3, 1
	pitch_bend -24
	note Cn3, 1
	pitch_bend -32
	note Cn3, 1
	pitch_bend -40
	note Cn3, 1
	pitch_bend -48
	note Cn3, 1
	pitch_bend -56
	note Cn3, 1
	pitch_bend -64
	end_track

sound_effect_100_track_2: @ Channel 11
	instrument 195
	volume 80
	note Fn5, 4
	note Fn4, 4
	rest 2
	note Fn3, 4
	note Fn4, 2
	rest 16
	note Fn6, 4
	end_track

	sequence dSoundEffect101, 11 @ 081A2EDC
	track_offset sound_effect_101_track_1

sound_effect_101_track_1: @ Channel 11
	instrument 195
	volume 80
	note An3, 4
	note An6, 2
	note An4, 4
	end_track

	sequence dSoundEffect102, 10, 11 @ 081A2EEC
	track_offset sound_effect_102_track_1
	track_offset sound_effect_102_track_2

sound_effect_102_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 6
	note Gn5, 4
	note Cn6, 4
	note Fn6, 4
	note Gn6, 4
	note Cn7, 4
	note Cn8, 8
	volume 40
	note Cn8, 8
	volume 20
	note Cn8, 8
	end_track

sound_effect_102_track_2: @ Channel 11
	instrument 195
	volume 80
	note En4, 2
	note En5, 2
	note En6, 2
	end_track

	sequence dSoundEffect103, 10 @ 081A2F18
	track_offset sound_effect_103_track_1

sound_effect_103_track_1: @ Channel 10
	instrument 198
	volume 80
	note Dn6, 1
	note Gn5, 3
	note En6, 1
	note An5, 3
	note Fn6, 1
	note Bn5, 3
	note Gn6, 1
	note Cn6, 3
	note Gn6, 4
	note Cn7, 2
	volume 20
	note Dn6, 1
	note Gn5, 3
	note En6, 1
	note An5, 3
	note Fn6, 1
	note Bn5, 3
	note Gn6, 1
	note Cn6, 3
	note Gn6, 4
	note Cn7, 2
	end_track

	sequence dSoundEffect104, 10 @ 081A2F4C
	track_offset sound_effect_104_track_1

sound_effect_104_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 24
	pitch_bend -40
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	volume 20
	pitch_bend -32
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	volume 80
	pitch_bend 0
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	pitch_bend 8
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	pitch_bend 16
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	pitch_bend 24
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	volume 40
	pitch_bend 32
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	volume 20
	pitch_bend 40
	note An4, 2
	note Dn4, 2
	note Gn4, 2
	end_track

	sequence dSoundEffect105, 10 @ 081A2FA0
	track_offset sound_effect_105_track_1

sound_effect_105_track_1: @ Channel 10
	instrument 197
	volume 70
	bend_range 16
	pitch_bend 0
	tie An3, 4
	pitch_bend 16
	tie An3, 4
	pitch_bend 24
	tie An3, 2
	pitch_bend 32
	tie An3, 2
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 56
	note An3, 1
	pitch_bend 64
	volume 40
	tie An3, 1
	pitch_bend 72
	tie An3, 1
	pitch_bend 80
	note An3, 1
	pitch_bend 88
	note An3, 1
	pitch_bend 96
	volume 20
	tie An3, 1
	pitch_bend 104
	tie An3, 1
	pitch_bend 112
	tie An3, 1
	pitch_bend 120
	note An3, 1
	pitch_bend -128
	end_track

	sequence dSoundEffect106, 10 @ 081A2FF8
	track_offset sound_effect_106_track_1

sound_effect_106_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 160
	note Bn3, 3
	note En4, 1
	rest 4
	note Gn5, 3
	note Cn5, 1
	end_track

	sequence dSoundEffect107, 10 @ 081A3010
	track_offset sound_effect_107_track_1

sound_effect_107_track_1: @ Channel 10
	instrument 198
	volume 65
	note Gn6, 1
	note Gn7, 3
	note Cn7, 2
	note Cn8, 24
	volume 25
	note Cn8, 8
	end_track

	sequence dSoundEffect108, 10, 11 @ 081A3028
	track_offset sound_effect_108_track_1
	track_offset sound_effect_108_track_2

sound_effect_108_track_1: @ Channel 10
	instrument 198
	bend_range 56
	volume 60
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	tie Gn2, 1
	pitch_bend 64
	tie Gn2, 1
	pitch_bend 72
	tie Gn2, 1
	pitch_bend 64
	tie Gn2, 1
	pitch_bend 56
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 8
	note Gn2, 1
	pitch_bend 0
	rest 6
	jump sound_effect_108_track_1
	end_track

sound_effect_108_track_2: @ Channel 11
	instrument 195
	volume 70
	note En4, 2
	note An3, 4
	rest 4
	note Cn4, 2
	note Gn3, 4
	rest 8
	jump sound_effect_108_track_2
	end_track

sound_effect_108_track_3: @ Unused
	instrument 198
	bend_range 48
	volume 10
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 64
	tie Gn2, 1
	pitch_bend 80
	tie Gn2, 1
	pitch_bend 96
	tie Gn2, 1
	pitch_bend 112
	tie Gn2, 1
	pitch_bend -128
	tie Gn2, 1
	pitch_bend -112
	tie Gn2, 1
	pitch_bend -96
	tie Gn2, 1
	pitch_bend -80
	tie Gn2, 1
	pitch_bend -64
	tie Gn2, 1
	pitch_bend -48
	tie Gn2, 1
	pitch_bend -32
	tie Gn2, 1
	pitch_bend -16
	tie Gn2, 1
	pitch_bend -1
	rest 8
	jump sound_effect_108_track_3
	end_track

sound_effect_108_track_4: @ Unused
	instrument 195
	volume 40
	note En4, 4
	note An3, 4
	rest 8
	note Cn4, 4
	note Gn3, 4
	rest 8
	jump sound_effect_108_track_4
	end_track

	sequence dSoundEffect109, 10, 11 @ 081A311C
	track_offset sound_effect_109_track_1
	track_offset sound_effect_109_track_2

sound_effect_109_track_1: @ Channel 10
	instrument 198
	volume 120
	bend_range 48
	pitch_bend 0
	note Dn3, 1
	pitch_bend 8
	note Dn3, 1
	pitch_bend 16
	note Dn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note En3, 1
	pitch_bend 8
	note En3, 1
	pitch_bend 16
	note En3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Gn3, 1
	pitch_bend 8
	note Gn3, 1
	pitch_bend 16
	note Gn3, 1
	pitch_bend 32
	volume 100
	rest 8
	pitch_bend 0
	note Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 16
	note Bn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Dn4, 1
	pitch_bend 8
	note Dn4, 1
	pitch_bend 16
	note Dn4, 1
	pitch_bend 32
	volume 60
	rest 8
	pitch_bend 0
	note Fn4, 1
	pitch_bend 8
	note Fn4, 1
	pitch_bend 16
	note Fn4, 1
	pitch_bend 32
	volume 40
	rest 8
	pitch_bend 0
	note Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 16
	note Bn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Dn4, 1
	pitch_bend 8
	note Dn4, 1
	pitch_bend 16
	note Dn4, 1
	pitch_bend 32
	volume 20
	rest 8
	pitch_bend 0
	note Fn4, 1
	pitch_bend 8
	note Fn4, 1
	pitch_bend 16
	note Fn4, 1
	pitch_bend 32
	end_track

sound_effect_109_track_2: @ Channel 11
	instrument 195
	volume 20
	note Cn5, 8
	volume 40
	note Cn5, 8
	volume 60
	note Cn5, 24
	volume 40
	note Cn5, 16
	volume 20
	note Cn5, 16
	end_track

	sequence dSoundEffect110, 10 @ 081A31D8
	track_offset sound_effect_110_track_1

sound_effect_110_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 20
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	rest 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 56
	tie An5, 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 56
	tie An5, 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 56
	note An5, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An5, 1
	pitch_bend 56
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 8
	note An5, 1
	pitch_bend 0
	jump sound_effect_110_track_1
	end_track

sound_effect_110_track_2: @ Unused
	instrument 198
	volume 40
	note Gn5, 1
	note Cn6, 1
	end_track

	sequence dSoundEffect111, 10 @ 081A32F0
	track_offset sound_effect_111_track_1

sound_effect_111_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 0
	jump sound_effect_111_track_1
	end_track

sound_effect_111_track_2: @ Unused
	instrument 198
	volume 80
	note Gn4, 1
	note Cn5, 1
	end_track

	sequence dSoundEffect112, 10 @ 081A3408
	track_offset sound_effect_112_track_1

sound_effect_112_track_1: @ Channel 10
	instrument 198
	volume 120
	note En4, 2
	note En5, 2
	note An5, 2
	note Dn4, 2
	rest 4
	note Dn4, 2
	note Gn3, 2
	rest 8
	note An3, 2
	note An5, 2
	rest 4
	note An6, 2
	note En5, 2
	note En4, 2
	note Cn5, 2
	note Bn4, 2
	rest 4
	note Gn3, 2
	note Dn4, 2
	rest 8
	note Fn5, 2
	note Fn4, 2
	rest 4
	note Fn4, 2
	rest 8
	note En4, 2
	note En5, 2
	note An5, 2
	note Dn4, 2
	rest 4
	note Dn4, 2
	note Gn3, 2
	rest 8
	note En4, 2
	note Cn5, 2
	note Bn4, 2
	rest 4
	note Gn3, 2
	note Dn4, 2
	rest 8
	note Fn5, 2
	note Fn4, 2
	rest 4
	note Fn4, 2
	rest 8
	jump sound_effect_112_track_1
	end_track

sound_effect_112_track_2: @ Unused
	instrument 197
	volume 10
	note Dn6, 1
	note An5, 1
	note En5, 1
	end_track

	.include "asm/sound/song_08.inc"
	.include "asm/sound/song_09.inc"
	.include "asm/sound/song_10.inc"

	sequence dSoundEffect114, 0 @ 081A7428
	track_offset sound_effect_114_track_1

sound_effect_114_track_1: @ Channel 0
	instrument 139
	volume 220
	note Cn4, 24
	end_track

	sequence dSoundEffect115, 0 @ 081A7434
	track_offset sound_effect_115_track_1

sound_effect_115_track_1: @ Channel 0
	instrument 140
	volume 220
	note Cn4, 24
	end_track

	sequence dSoundEffect119, 10, 11 @ 081A7440
	track_offset sound_effect_119_track_1
	track_offset sound_effect_119_track_2

sound_effect_119_track_1: @ Channel 10
	instrument 198
	volume 180
	bend_range 16
	pitch_bend 0
	tie An2, 2
	pitch_bend -32
	tie An2, 2
	pitch_bend -64
	note An2, 2
	pitch_bend -48
	pitch_bend 0
	volume 120
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	volume 40
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	volume 20
	note Cn5, 2
	note Fn5, 2
	note Ds6, 2
	note Gs6, 2
	end_track

sound_effect_119_track_2: @ Channel 11
	instrument 195
	volume 100
	note Gn2, 2
	note Gn3, 2
	end_track

sound_effect_119_track_3: @ Unused
	bend_range 24
	pitch_bend 0
	tie An2, 4
	pitch_bend -32
	tie An2, 4
	pitch_bend -64
	note An2, 2
	pitch_bend -48
	pitch_bend 0
	volume 80
	note Cs5, 1
	note Fn5, 1
	note Fs5, 1
	note Gs5, 1
	note Cs6, 1
	note Fn6, 1
	note Fs6, 1
	note Gs6, 1
	volume 20
	note Cs5, 1
	note Fn5, 1
	note Fs5, 1
	note Gs5, 1
	note Cs6, 1
	note Fn6, 1
	note Fs6, 1
	note Gs6, 1
	end_track

	sequence dSoundEffect120, 10 @ 081A74C0
	track_offset sound_effect_120_track_1

sound_effect_120_track_1: @ Channel 10
	instrument 197
	volume 65
	note Gn5, 2
	note Bn5, 2
	note Dn6, 2
	note Fn6, 2
	note An6, 2
	volume 15
	note Gn5, 2
	note Bn5, 2
	note Dn6, 2
	note Fn6, 2
	note An6, 2
	volume 5
	note Gn5, 2
	note Bn5, 2
	note Dn6, 2
	note Fn6, 2
	note An6, 2
	end_track

	sequence dSoundEffect121, 10 @ 081A74EC
	track_offset sound_effect_121_track_1

sound_effect_121_track_1: @ Channel 10
	instrument 198
	volume 70
	note En7, 2
	note Cn7, 2
	note En7, 2
	note Cn7, 2
	jump sound_effect_121_track_1
	end_track

	sequence dSoundEffect124, 11 @ 081A7500
	track_offset sound_effect_124_track_2

sound_effect_124_track_1: @ Unused
	instrument 198
	volume 140
	end_track

sound_effect_124_track_2: @ Channel 11
	instrument 195
	volume 60
	note An3, 2
	note Bn4, 2
	rest 2
	note Cn3, 2
	note Dn4, 2
	end_track

	sequence dSoundEffect125, 10, 11 @ 081A7518
	track_offset sound_effect_125_track_1
	track_offset sound_effect_125_track_2

sound_effect_125_track_1: @ Channel 10
	instrument 198
	volume 180
	bend_range 32
	pitch_bend 0
	tie Cn4, 1
	pitch_bend 8
	tie Cn4, 1
	pitch_bend 16
	tie Cn4, 1
	pitch_bend 24
	note Cn4, 1
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Fn5, 1
	pitch_bend 8
	tie Fn5, 1
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 8
	note Fn5, 1
	pitch_bend 0
	rest 1
	volume 40
	tie Fn5, 1
	pitch_bend 8
	tie Fn5, 1
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 8
	note Fn5, 1
	pitch_bend 0
	rest 1
	volume 10
	tie Fn5, 1
	pitch_bend 8
	tie Fn5, 1
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 8
	note Fn5, 1
	pitch_bend 0
	end_track

sound_effect_125_track_2: @ Channel 11
	instrument 195
	volume 100
	note En3, 2
	rest 4
	note En5, 4
	volume 30
	note En5, 4
	end_track

sound_effect_125_track_3: @ Unused
	instrument 198
	volume 140
	note Cn4, 2
	note Dn4, 2
	rest 2
	volume 100
	note Gs5, 3
	volume 80
	note Gs5, 3
	volume 40
	note Gs5, 3
	volume 20
	note Gs5, 3
	volume 10
	note Gs5, 3
	end_track

sound_effect_125_track_4: @ Unused
	instrument 195
	volume 40
	note An4, 2
	note Bn5, 2
	rest 2
	note Cn3, 2
	note Dn4, 2
	end_track

	sequence dSoundEffect126, 10, 11 @ 081A75BC
	track_offset sound_effect_126_track_1
	track_offset sound_effect_126_track_2

sound_effect_126_track_1: @ Channel 10
	instrument 198
	volume 40
	note Cn4, 2
	note An3, 2
	note Fs3, 2
	end_track

sound_effect_126_track_2: @ Channel 11
	instrument 195
	volume 100
	note An4, 2
	note Bn5, 2
	rest 2
	note Dn4, 2
	note Bn5, 2
	end_track

	sequence dSoundEffect113, 10, 11 @ 081A75DC
	track_offset sound_effect_113_track_1
	track_offset sound_effect_113_track_2

sound_effect_113_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 24
	pitch_bend 0
	note Gn4, 1
	pitch_bend 8
	note Gn4, 1
	pitch_bend 16
	note Gn4, 1
	pitch_bend 24
	note Gn4, 1
	pitch_bend 32
	rest 1
	pitch_bend 0
	note Gn4, 1
	pitch_bend 8
	note Gn4, 1
	pitch_bend 16
	note Gn4, 1
	pitch_bend 24
	note Gn4, 1
	pitch_bend 32
	rest 1
	pitch_bend 0
	note Gn4, 1
	pitch_bend 8
	note Gn4, 1
	pitch_bend 16
	end_track

sound_effect_113_track_2: @ Channel 11
	instrument 195
	volume 80
	end_track

	sequence dSoundEffect116, 0, 10, 11 @ 081A7620
	track_offset sound_effect_116_track_3
	track_offset sound_effect_116_track_1
	track_offset sound_effect_116_track_2

sound_effect_116_track_1: @ Channel 10
	instrument 197
	volume 100
	note Gs3, 3
	note Gs4, 3
	rest 2
	note Fs4, 3
	note Fs5, 3
	rest 12
	note Fs4, 3
	note Fs5, 3
	rest 4
	note Fs4, 4
	note Fs5, 4
	rest 4
	note Fn4, 4
	note Fn5, 4
	rest 4
	note Ds4, 4
	note Ds5, 4
	rest 4
	note Cs4, 3
	note Cs5, 3
	rest 4
	note Gs3, 3
	note Gs4, 3
	rest 10
	note Gs3, 3
	note Gs4, 3
	rest 4
	note Cs3, 4
	note Cs4, 4
	end_track

sound_effect_116_track_2: @ Channel 11
	instrument 195
	volume 60
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 16
	note Gn4, 2
	rest 14
	note Gn4, 2
	rest 14
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	end_track

sound_effect_116_track_3: @ Channel 0
	@ Bar 1
	instrument 218
	volume 200
	note Cn4, 192
	end_track

	sequence dSoundEffect117, 0, 10, 11 @ 081A769C
	track_offset sound_effect_117_track_3
	track_offset sound_effect_117_track_1
	track_offset sound_effect_117_track_2

sound_effect_117_track_1: @ Channel 10
	instrument 197
	volume 100
	note Gs3, 3
	note Gs4, 3
	rest 2
	note Fs4, 3
	note Fs5, 3
	rest 12
	note Fs4, 3
	note Fs5, 3
	rest 4
	note Fs4, 4
	note Fs5, 4
	rest 4
	note Fn4, 4
	note Fn5, 4
	rest 4
	note Ds4, 4
	note Ds5, 4
	rest 4
	note Cs4, 3
	note Cs5, 3
	rest 4
	note Gs3, 3
	note Gs4, 3
	rest 10
	note Gs3, 3
	note Gs4, 3
	rest 4
	note Cs3, 4
	note Cs4, 4
	end_track

sound_effect_117_track_2: @ Channel 11
	instrument 195
	volume 60
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 16
	note Gn4, 2
	rest 14
	note Gn4, 2
	rest 14
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	rest 6
	note Gn4, 2
	end_track

sound_effect_117_track_3: @ Channel 0
	@ Bar 1
	instrument 239
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect118, 10, 11 @ 081A7718
	track_offset sound_effect_118_track_1
	track_offset sound_effect_118_track_2

sound_effect_118_track_1: @ Channel 10
	instrument 198
	volume 100
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	volume 160
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	note Bn4, 1
	note As4, 1
	note An4, 1
	note Gs4, 1
	note Gn4, 1
	note Fs4, 1
	note Fn4, 1
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	volume 20
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	note Bn4, 1
	note As4, 1
	note An4, 1
	note Gs4, 1
	note Gn4, 1
	note Fs4, 1
	note Fn4, 1
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	end_track

sound_effect_118_track_2: @ Channel 11
	instrument 195
	volume 60
	note En4, 4
	note Gn4, 4
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	volume 30
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	volume 10
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	end_track

	sequence dSoundEffect127, 10, 11 @ 081A77A0
	track_offset sound_effect_127_track_1
	track_offset sound_effect_127_track_2

sound_effect_127_track_1: @ Channel 10
	instrument 197
	volume 100
	note En2, 2
	note An3, 2
	rest 2
	note En5, 2
	note An6, 2
	rest 20
	instrument 197
	volume 80
	note En3, 2
	rest 1
	note Gn3, 2
	rest 1
	note Cn4, 2
	rest 1
	note En4, 2
	rest 1
	note Gn4, 2
	rest 1
	note Cn5, 2
	rest 1
	note En5, 2
	rest 1
	note Gn5, 2
	rest 1
	note Cn6, 2
	rest 1
	note En6, 2
	note Fn3, 1
	rest 1
	note An3, 2
	rest 1
	note Cn4, 2
	rest 1
	note Fn4, 2
	rest 1
	note An4, 2
	rest 1
	note Cn5, 2
	rest 1
	note Fn5, 2
	rest 1
	note An5, 2
	rest 1
	note Cn6, 2
	rest 1
	note Fn6, 1
	note Gn3, 1
	rest 1
	note Bn3, 2
	rest 1
	note Dn4, 2
	rest 1
	note Gn4, 2
	rest 1
	note Bn4, 2
	rest 1
	note Dn5, 2
	rest 1
	note Gn5, 2
	rest 1
	note Bn5, 2
	rest 1
	note Dn6, 2
	rest 1
	note Gn6, 1
	end_track

sound_effect_127_track_2: @ Channel 11
	instrument 195
	volume 100
	note En3, 4
	rest 2
	note En6, 4
	rest 8
	end_track

	sequence dSoundEffect128, 10, 11 @ 081A783C
	track_offset sound_effect_128_track_1
	track_offset sound_effect_128_track_2

sound_effect_128_track_1: @ Channel 10
	instrument 198
	volume 32
	rest 24
	bend_range 16
	pitch_bend 104
	tie En6, 2
	pitch_bend 96
	tie En6, 2
	pitch_bend 88
	tie En6, 4
	pitch_bend 80
	tie En6, 2
	pitch_bend 72
	tie En6, 1
	pitch_bend 64
	tie En6, 1
	pitch_bend 56
	tie En6, 1
	pitch_bend 48
	tie En6, 1
	pitch_bend 40
	tie En6, 1
	pitch_bend 32
	tie En6, 1
	pitch_bend 24
	tie En6, 1
	pitch_bend 16
	tie En6, 1
	pitch_bend 0
	tie En6, 1
	pitch_bend -16
	tie En6, 1
	pitch_bend -24
	tie En6, 1
	pitch_bend -32
	tie En6, 1
	pitch_bend -40
	tie En6, 1
	pitch_bend -48
	tie En6, 1
	pitch_bend -56
	tie En6, 1
	pitch_bend -64
	tie En6, 1
	pitch_bend -72
	tie En6, 1
	pitch_bend -80
	tie En6, 1
	pitch_bend -88
	note En6, 1
	pitch_bend -96
	end_track

sound_effect_128_track_2: @ Channel 11
	instrument 195
	volume 80
	note En5, 2
	note En6, 2
	rest 4
	note En5, 2
	note En6, 2
	rest 12
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	volume 40
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	rest 2
	note En6, 2
	end_track

	sequence dSoundEffect122, 0, 10, 11 @ 081A7910
	track_offset sound_effect_122_track_3
	track_offset sound_effect_122_track_1
	track_offset sound_effect_122_track_2

sound_effect_122_track_1: @ Channel 10
	instrument 197
	volume 80
	note Gs5, 2
	note Cs5, 6
	rest 3
	note Bn5, 2
	note Fs5, 6
	rest 3
	note Cs6, 2
	note Gs5, 6
	rest 3
	note Gs6, 2
	note Cs6, 30
	volume 20
	note Cs6, 8
	end_track

sound_effect_122_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	end_track

sound_effect_122_track_3: @ Channel 0
	@ Bar 1
	instrument 207
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect123, 0, 10, 11 @ 081A7980
	track_offset sound_effect_123_track_3
	track_offset sound_effect_123_track_1
	track_offset sound_effect_123_track_2

sound_effect_123_track_1: @ Channel 10
	instrument 197
	volume 80
	note Gs5, 2
	note Cs5, 6
	rest 3
	note Bn5, 2
	note Fs5, 6
	rest 3
	note Cs6, 2
	note Gs5, 6
	rest 3
	note Gs6, 2
	note Cs6, 30
	volume 20
	note Cs6, 8
	end_track

sound_effect_123_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	rest 3
	note Gn5, 3
	end_track

sound_effect_123_track_3: @ Channel 0
	@ Bar 1
	instrument 227
	volume 220
	note Cn4, 192
	end_track

	sequence dSoundEffect129, 10, 11 @ 081A79F0
	track_offset sound_effect_129_track_1
	track_offset sound_effect_129_track_2

sound_effect_129_track_1: @ Channel 10
	instrument 198
	volume 20
	note En6, 1
	note An6, 1
	rest 8
	note Gn5, 1
	note Cn6, 1
	rest 4
	jump sound_effect_129_track_1
	end_track

sound_effect_129_track_2: @ Channel 11
	instrument 195
	volume 40
	note An3, 2
	rest 8
	note An5, 2
	rest 4
	jump sound_effect_129_track_2
	end_track

	sequence dSoundEffect130, 10, 11 @ 081A7A1C
	track_offset sound_effect_130_track_1
	track_offset sound_effect_130_track_2

sound_effect_130_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 24
	pitch_bend 0
	tie An6, 1
	pitch_bend 6
	tie An6, 1
	pitch_bend 12
	tie An6, 1
	pitch_bend 18
	tie An6, 1
	pitch_bend 24
	tie An6, 1
	pitch_bend 32
	note An6, 1
	pitch_bend 38
	rest 4
	pitch_bend 0
	tie Bn6, 1
	pitch_bend 6
	tie Bn6, 1
	pitch_bend 12
	tie Bn6, 1
	pitch_bend 18
	tie Bn6, 1
	pitch_bend 24
	tie Bn6, 1
	pitch_bend 32
	note Bn6, 1
	pitch_bend 38
	rest 2
	pitch_bend 0
	tie Bn6, 1
	pitch_bend 6
	tie Bn6, 1
	pitch_bend 12
	tie Bn6, 1
	pitch_bend 24
	tie Bn6, 1
	pitch_bend 32
	tie Bn6, 1
	pitch_bend 38
	tie Bn6, 1
	pitch_bend 44
	tie Bn6, 1
	pitch_bend 50
	tie Bn6, 1
	pitch_bend 56
	note Bn6, 1
	pitch_bend 62
	end_track

sound_effect_130_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 12
	note Gn4, 1
	note Gn5, 1
	rest 12
	note Gn4, 1
	note Gn5, 1
	rest 10
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	volume 30
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	end_track

	sequence dSoundEffect131, 10, 11 @ 081A7B0C
	track_offset sound_effect_131_track_1
	track_offset sound_effect_131_track_2

sound_effect_131_track_1: @ Channel 10
	instrument 198
	volume 100
	rest 12
	note En8, 2
	volume 40
	note En8, 4
	end_track

sound_effect_131_track_2: @ Channel 11
	instrument 195
	volume 80
	note En3, 2
	note An3, 2
	note Dn4, 2
	note Gn4, 2
	rest 2
	note En5, 2
	note An5, 2
	note Dn6, 2
	volume 30
	note En5, 2
	note An5, 2
	note Dn6, 2
	end_track

	sequence dSoundEffect132, 10, 11 @ 081A7B3C
	track_offset sound_effect_132_track_1
	track_offset sound_effect_132_track_2

sound_effect_132_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 100
	note Dn5, 3
	note Gn5, 1
	rest 4
	note An5, 3
	note Dn6, 1
	rest 4
	volume 40
	note Cn5, 1
	note Fn5, 1
	end_track

sound_effect_132_track_2: @ Channel 11
	instrument 195
	volume 40
	note Bn3, 2
	note En4, 2
	rest 4
	note Gn5, 2
	note Cn5, 2
	volume 20
	note Cn5, 2
	end_track

	sequence dSoundEffect133, 10, 11 @ 081A7B70
	track_offset sound_effect_133_track_1
	track_offset sound_effect_133_track_2

sound_effect_133_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 120
	bend_range 64
	pitch_bend 0
	tie Gn3, 2
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 0
	tie Gn3, 2
	pitch_bend -8
	tie Gn3, 1
	pitch_bend -16
	tie Gn3, 1
	pitch_bend -24
	tie Gn3, 1
	pitch_bend -32
	tie Gn3, 1
	pitch_bend -40
	tie Gn3, 1
	pitch_bend -48
	tie Gn3, 1
	pitch_bend -56
	tie Gn3, 1
	pitch_bend -64
	note Gn3, 1
	pitch_bend -72
	pitch_bend 0
	tie Bn3, 2
	pitch_bend 32
	tie Bn3, 1
	pitch_bend 64
	tie Bn3, 1
	pitch_bend 32
	tie Bn3, 1
	end_track

sound_effect_133_track_2: @ Channel 11
	instrument 195
	volume 80
	note Cn4, 4
	rest 4
	note Fn4, 4
	note En4, 4
	note Dn4, 4
	note Cn4, 4
	volume 30
	note Fn4, 4
	note En4, 4
	note Dn4, 4
	note Cn4, 4
	end_track

	sequence dSoundEffect134, 10, 11 @ 081A7BF0
	track_offset sound_effect_134_track_1
	track_offset sound_effect_134_track_2

sound_effect_134_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 120
	bend_range 64
	pitch_bend 0
	tie En3, 2
	pitch_bend 32
	tie En3, 1
	pitch_bend 64
	tie En3, 1
	pitch_bend 32
	tie En3, 1
	pitch_bend 0
	tie En3, 2
	pitch_bend -8
	tie En3, 1
	pitch_bend -16
	tie En3, 1
	pitch_bend -24
	tie En3, 1
	pitch_bend -32
	tie En3, 1
	pitch_bend -40
	tie En3, 1
	pitch_bend -48
	tie En3, 1
	pitch_bend -56
	tie En3, 1
	pitch_bend -64
	note En3, 1
	pitch_bend -72
	rest 2
	pitch_bend 0
	tie En3, 2
	pitch_bend 32
	tie En3, 1
	pitch_bend 64
	tie En3, 1
	pitch_bend 32
	tie En3, 1
	pitch_bend 0
	tie En3, 2
	pitch_bend -8
	tie En3, 1
	pitch_bend -16
	tie En3, 1
	pitch_bend -24
	tie En3, 1
	pitch_bend -32
	tie En3, 1
	pitch_bend -40
	tie En3, 1
	pitch_bend -48
	tie En3, 1
	pitch_bend -56
	tie En3, 1
	pitch_bend -64
	note En3, 1
	pitch_bend -72
	note En3, 1
	pitch_bend -80
	note En3, 1
	pitch_bend -88
	note En3, 1
	pitch_bend -96
	note En3, 1
	pitch_bend -114
	note En3, 1
	pitch_bend -122
	rest 2
	volume 20
	pitch_bend -40
	tie En3, 1
	pitch_bend -48
	tie En3, 1
	pitch_bend -56
	tie En3, 1
	pitch_bend -64
	note En3, 1
	pitch_bend -72
	note En3, 1
	pitch_bend -80
	note En3, 1
	pitch_bend -88
	note En3, 1
	pitch_bend -96
	note En3, 1
	pitch_bend -114
	note En3, 1
	pitch_bend -122
	end_track

sound_effect_134_track_2: @ Channel 11
	instrument 195
	volume 40
	note En4, 4
	rest 4
	note En5, 4
	volume 20
	note En5, 8
	end_track

	sequence dSoundEffect135, 10 @ 081A7CD8
	track_offset sound_effect_135_track_1

sound_effect_135_track_1: @ Channel 10
	tempo 90
	instrument 3
	volume 70
	bend_range 24
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 56
	tie An3, 1
	pitch_bend 64
	tie An3, 1
	pitch_bend 72
	tie An3, 1
	pitch_bend 80
	tie An3, 1
	pitch_bend 88
	tie An3, 1
	pitch_bend 96
	tie An3, 1
	pitch_bend 104
	tie An3, 1
	pitch_bend 112
	tie An3, 1
	pitch_bend 120
	tie An3, 1
	pitch_bend -128
	tie An3, 1
	pitch_bend -120
	tie An3, 1
	pitch_bend -112
	tie An3, 1
	pitch_bend -104
	tie An3, 1
	pitch_bend -96
	tie An3, 1
	pitch_bend -88
	tie An3, 1
	pitch_bend -82
	note An3, 1
	jump sound_effect_135_track_1
	end_track

	sequence dSoundEffect139, 10, 11 @ 081A7D5C
	track_offset sound_effect_139_track_1
	track_offset sound_effect_139_track_2

sound_effect_139_track_1: @ Channel 10
	instrument 198
	volume 120
	bend_range 32
	pitch_bend 0
	tie En2, 2
	pitch_bend 32
	tie En2, 1
	pitch_bend 64
	tie En2, 1
	pitch_bend 32
	tie En2, 1
	rest 2
	volume 60
	pitch_bend 0
	tie En2, 2
	pitch_bend 32
	tie En2, 1
	pitch_bend 64
	tie En2, 1
	pitch_bend 32
	tie En2, 1
	volume 20
	pitch_bend 0
	tie En2, 2
	pitch_bend 32
	tie En2, 1
	pitch_bend 64
	tie En2, 1
	pitch_bend 32
	tie En2, 1
	end_track

sound_effect_139_track_2: @ Channel 11
	instrument 195
	volume 80
	note En3, 3
	note Dn3, 2
	rest 2
	note Cn4, 8
	note Bn3, 4
	note An3, 4
	note Gn3, 2
	volume 30
	note Cn4, 8
	note Bn3, 4
	note An3, 4
	note Gn3, 2
	end_track

	sequence dSoundEffect140, 10, 11 @ 081A7DC8
	track_offset sound_effect_140_track_1
	track_offset sound_effect_140_track_2

sound_effect_140_track_1: @ Channel 10
	instrument 198
	volume 160
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	volume 80
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	volume 160
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	volume 80
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	volume 30
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	volume 10
	note En2, 2
	note Fn2, 2
	note Fs2, 2
	note Gn2, 2
	note Gs2, 1
	note An2, 1
	note As2, 1
	note Bn2, 1
	note Cn3, 1
	note Cs3, 1
	note Dn3, 1
	note Ds3, 1
	note En3, 1
	end_track

sound_effect_140_track_2: @ Channel 11
	instrument 195
	volume 120
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	volume 60
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	volume 20
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	volume 120
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	volume 60
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	volume 20
	note En3, 2
	note Fn3, 2
	note Gn3, 2
	end_track

	sequence dSoundEffect136, 10 @ 081A7EB8
	track_offset sound_effect_136_track_1

sound_effect_136_track_1: @ Channel 10
	tempo 180
	instrument 197
	volume 60
	bend_range 64
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 2
	pitch_bend 24
	tie An5, 2
	pitch_bend 32
	rest 4
	volume 30
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 2
	pitch_bend 24
	tie An5, 2
	pitch_bend 32
	volume 10
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 2
	pitch_bend 24
	tie An5, 2
	pitch_bend 32
	end_track

	sequence dSoundEffect137, 10 @ 081A7F10
	track_offset sound_effect_137_track_1

sound_effect_137_track_1: @ Channel 10
	instrument 197
	volume 80
	bend_range 24
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 64
	tie An4, 1
	pitch_bend 72
	tie An4, 1
	pitch_bend 80
	tie An4, 1
	pitch_bend 88
	tie An4, 1
	pitch_bend 96
	tie An4, 1
	pitch_bend 104
	tie An4, 1
	pitch_bend 112
	tie An4, 1
	pitch_bend 120
	note An4, 1
	pitch_bend -76
	volume 30
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 64
	tie An4, 1
	pitch_bend 72
	tie An4, 1
	pitch_bend 80
	tie An4, 1
	pitch_bend 88
	tie An4, 1
	pitch_bend 96
	tie An4, 1
	pitch_bend 104
	tie An4, 1
	pitch_bend 112
	tie An4, 1
	pitch_bend 120
	note An4, 1
	pitch_bend -76
	volume 10
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 64
	tie An4, 1
	pitch_bend 72
	tie An4, 1
	pitch_bend 80
	tie An4, 1
	pitch_bend 88
	tie An4, 1
	pitch_bend 96
	tie An4, 1
	pitch_bend 104
	tie An4, 1
	pitch_bend 112
	tie An4, 1
	pitch_bend 120
	note An4, 1
	pitch_bend -76
	end_track

	sequence dSoundEffect138, 10, 11 @ 081A8014
	track_offset sound_effect_138_track_1
	track_offset sound_effect_138_track_2

sound_effect_138_track_1: @ Channel 10
	instrument 197
	volume 100
	bend_range 24
	pitch_bend 0
	note Gn3, 1
	note Cn4, 1
	pitch_bend 8
	note Gn3, 1
	note Cn4, 1
	pitch_bend 16
	note Gn3, 1
	note Cn4, 1
	pitch_bend 24
	note Gn3, 1
	note Cn4, 1
	pitch_bend 32
	note Gn3, 1
	note Cn4, 1
	pitch_bend 40
	note Gn3, 1
	note Cn4, 1
	pitch_bend 48
	note Gn3, 1
	note Cn4, 1
	pitch_bend 56
	note Gn3, 1
	note Cn4, 1
	pitch_bend 64
	note Gn3, 1
	note Cn4, 1
	pitch_bend 72
	note Gn3, 1
	note Cn4, 1
	pitch_bend 80
	note Gn3, 1
	note Cn4, 1
	pitch_bend 88
	note Gn3, 1
	note Cn4, 1
	pitch_bend 96
	end_track

sound_effect_138_track_2: @ Channel 11
	instrument 195
	volume 60
	rest 8
	note Fn4, 4
	note Gn4, 4
	volume 20
	note Gn4, 4
	note An4, 4
	volume 60
	note Fn4, 8
	note Gn4, 8
	note An4, 12
	volume 20
	note Fn4, 8
	note Gn4, 8
	note An4, 12
	end_track

	sequence dSoundEffect141, 11 @ 081A808C
	track_offset sound_effect_141_track_1

sound_effect_141_track_1: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 60
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 40
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 30
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 20
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 10
	note Gn4, 1
	note Gn5, 1
	rest 2
	end_track

sound_effect_141_track_2: @ Unused
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	jump sound_effect_141_track_2
	end_track

	sequence dSoundEffect142, 10, 11 @ 081A8168
	track_offset sound_effect_142_track_1
	track_offset sound_effect_142_track_2

sound_effect_142_track_1: @ Channel 10
	instrument 197
	volume 160
	bend_range 32
	volume 160
	pitch_bend 0
	note An3, 1
	pitch_bend 8
	note An3, 1
	pitch_bend 16
	note An3, 1
	pitch_bend 24
	note An3, 1
	pitch_bend 32
	note An3, 1
	pitch_bend 40
	note An3, 1
	pitch_bend 48
	note An3, 1
	pitch_bend 56
	note An3, 1
	pitch_bend 64
	note An3, 1
	pitch_bend 72
	note An3, 1
	pitch_bend 80
	note An3, 1
	pitch_bend 88
	note An3, 1
	pitch_bend 96
	note An3, 1
	pitch_bend 104
	note An3, 1
	pitch_bend 112
	note An3, 1
	pitch_bend 120
	note An3, 1
	pitch_bend -128
	note An3, 1
	pitch_bend -120
	volume 50
	pitch_bend 0
	note Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 16
	note Bn3, 1
	pitch_bend 24
	note Bn3, 1
	pitch_bend 32
	note Bn3, 1
	pitch_bend 40
	note Bn3, 1
	pitch_bend 48
	note Bn3, 1
	pitch_bend 56
	note Bn3, 1
	pitch_bend 64
	note Bn3, 1
	pitch_bend 72
	note Bn3, 1
	pitch_bend 80
	note Bn3, 1
	pitch_bend 88
	note Bn3, 1
	pitch_bend 96
	note Bn3, 1
	pitch_bend 104
	note Bn3, 1
	pitch_bend 112
	note Bn3, 1
	pitch_bend 120
	note Bn3, 1
	pitch_bend -128
	note Bn3, 1
	pitch_bend -120
	volume 20
	pitch_bend 0
	note Cn4, 1
	pitch_bend 8
	note Cn4, 1
	pitch_bend 16
	note Cn4, 1
	pitch_bend 24
	note Cn4, 1
	pitch_bend 32
	note Cn4, 1
	pitch_bend 40
	note Cn4, 1
	pitch_bend 48
	note Cn4, 1
	pitch_bend 56
	note Cn4, 1
	pitch_bend 64
	note Cn4, 1
	pitch_bend 72
	note Cn4, 1
	pitch_bend 80
	note Cn4, 1
	pitch_bend 88
	note Cn4, 1
	pitch_bend 96
	note Cn4, 1
	pitch_bend 104
	note Cn4, 1
	pitch_bend 112
	note Cn4, 1
	pitch_bend 120
	note Cn4, 1
	pitch_bend -128
	note Cn4, 1
	pitch_bend -120
	end_track

sound_effect_142_track_2: @ Channel 11
	instrument 195
	volume 60
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	rest 4
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	rest 4
	volume 40
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	rest 4
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	rest 4
	volume 20
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	rest 4
	note An4, 2
	note Bn4, 2
	note Cn5, 2
	end_track

	sequence dSoundEffect143, 1 @ 081A8284
	track_offset sound_effect_143_track_1

sound_effect_143_track_1: @ Channel 1
	instrument 122
	volume 250
	note Cn4, 48
	end_track

	sequence dSoundEffect144, 1 @ 081A8290
	track_offset sound_effect_144_track_1

sound_effect_144_track_1: @ Channel 1
	instrument 138
	volume 250
	note Cn4, 64
	end_track

	.include "asm/sound/song_11.inc"

	sequence dSoundEffect145, 0, 1, 10, 11 @ 081A8C30
	track_offset sound_effect_145_track_1
	track_offset sound_effect_145_track_2
	track_offset sound_effect_145_track_3
	track_offset sound_effect_145_track_4

sound_effect_145_track_1: @ Channel 0
	@ Bar 1
	instrument 210
	volume 220
	rest 32
	note Cn4, 192
	end_track

sound_effect_145_track_2: @ Channel 1
	@ Bar 1
	instrument 229
	volume 220
	rest 96
	note Cn4, 192
	end_track

sound_effect_145_track_3: @ Channel 10
	instrument 197
	instrument 198
	volume 100
	note Fn3, 1
	note Fs3, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	volume 60
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	volume 30
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	volume 10
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	end_track

sound_effect_145_track_4: @ Channel 11
	instrument 197
	volume 200
	end_track

	sequence dSoundEffect146, 10, 11 @ 081A8D14
	track_offset sound_effect_146_track_1
	track_offset sound_effect_146_track_2

sound_effect_146_track_1: @ Channel 10
	instrument 197
	volume 180
	bend_range 32
	pitch_bend 0
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 8
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 16
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 24
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 32
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 40
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 48
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 40
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 32
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 24
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 16
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 8
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	volume 80
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	instrument 198
	volume 100
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	volume 160
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	note Bn4, 1
	note As4, 1
	note An4, 1
	note Gs4, 1
	note Gn4, 1
	note Fs4, 1
	note Fn4, 1
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	volume 20
	note Gn5, 1
	note Fs5, 1
	note Fn5, 1
	note En5, 1
	note Ds5, 1
	note Dn5, 1
	note Cs5, 1
	note Cn5, 1
	note Bn4, 1
	note As4, 1
	note An4, 1
	note Gs4, 1
	note Gn4, 1
	note Fs4, 1
	note Fn4, 1
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	end_track

sound_effect_146_track_2: @ Channel 11
	instrument 195
	volume 80
	note En3, 2
	note Bn3, 2
	rest 2
	note En4, 2
	note Bn4, 2
	volume 40
	note Bn4, 2
	rest 4
	volume 80
	note En3, 2
	note Bn3, 2
	rest 2
	note En4, 2
	note Bn4, 2
	volume 40
	note Bn4, 2
	rest 4
	volume 80
	note Bn3, 2
	note Dn4, 2
	note Gn4, 2
	note En3, 2
	note Bn3, 2
	note Dn4, 2
	note Gn4, 2
	rest 4
	note En3, 4
	note Bn3, 4
	rest 2
	note En4, 4
	note Bn4, 4
	volume 40
	note Bn4, 4
	rest 4
	volume 80
	note En3, 2
	note Bn3, 2
	rest 2
	volume 40
	note Bn4, 2
	rest 4
	volume 60
	note En4, 4
	note Gn4, 4
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	volume 30
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	volume 10
	note Cn5, 8
	note Bn4, 8
	note An4, 8
	end_track

	sequence dSoundEffect147, 10 @ 081A8EB8
	track_offset sound_effect_147_track_1

sound_effect_147_track_1: @ Channel 10
	instrument 3
	volume 160
	bend_range 24
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	tie Cn3, 1
	pitch_bend 32
	tie Cn3, 1
	pitch_bend 40
	tie Cn3, 1
	pitch_bend 48
	tie Cn3, 1
	pitch_bend 56
	tie Cn3, 1
	pitch_bend 64
	tie Cn3, 1
	pitch_bend 72
	note Cn3, 1
	pitch_bend 80
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 12
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Bn2, 1
	pitch_bend 8
	tie Bn2, 1
	pitch_bend 16
	tie Bn2, 1
	pitch_bend 24
	tie Bn2, 1
	pitch_bend 32
	tie Bn2, 1
	pitch_bend 40
	tie Bn2, 1
	pitch_bend 48
	tie Bn2, 1
	pitch_bend 56
	tie Bn2, 1
	pitch_bend 64
	tie Bn2, 1
	pitch_bend 72
	tie Bn2, 1
	pitch_bend 80
	tie Bn2, 1
	pitch_bend 88
	tie Bn2, 1
	pitch_bend 96
	tie Bn2, 1
	pitch_bend 104
	tie Bn2, 1
	pitch_bend 112
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 12
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	tie Cn3, 1
	pitch_bend 32
	tie Cn3, 1
	pitch_bend 40
	tie Cn3, 1
	pitch_bend 48
	tie Cn3, 1
	pitch_bend 56
	tie Cn3, 1
	pitch_bend 72
	note Cn3, 1
	pitch_bend 80
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	tie Cn3, 1
	pitch_bend 32
	tie Cn3, 1
	pitch_bend 40
	tie Cn3, 1
	pitch_bend 48
	tie Cn3, 1
	pitch_bend 56
	tie Cn3, 1
	pitch_bend 72
	note Cn3, 1
	pitch_bend 80
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 12
	jump sound_effect_147_track_1
	end_track

sound_effect_147_track_2: @ Unused
	instrument 3
	volume 120
	bend_range 48
	pitch_bend 0
	tie Dn3, 1
	pitch_bend 8
	tie Dn3, 1
	pitch_bend 16
	tie Dn3, 1
	pitch_bend 24
	note Dn3, 1
	pitch_bend 32
	end_track

	sequence dSoundEffect148, 10, 11 @ 081A9060
	track_offset sound_effect_148_track_1
	track_offset sound_effect_148_track_2

sound_effect_148_track_1: @ Channel 10
	instrument 197
	volume 100
	bend_range 24
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	note Gn2, 1
	pitch_bend 64
	rest 1
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	note Gn2, 1
	pitch_bend 64
	rest 1
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	note Gn2, 1
	pitch_bend 64
	pitch_bend 0
	rest 1
	rest 18
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	note Gn2, 1
	pitch_bend 64
	rest 1
	pitch_bend 0
	tie Gn2, 1
	pitch_bend 8
	tie Gn2, 1
	pitch_bend 16
	tie Gn2, 1
	pitch_bend 24
	tie Gn2, 1
	pitch_bend 32
	tie Gn2, 1
	pitch_bend 40
	tie Gn2, 1
	pitch_bend 48
	tie Gn2, 1
	pitch_bend 56
	note Gn2, 1
	pitch_bend 64
	pitch_bend 0
	rest 1
	rest 18
	jump sound_effect_148_track_1
	end_track

sound_effect_148_track_2: @ Channel 11
	instrument 195
	volume 120
	note Fs3, 2
	note Fn3, 2
	note Gs3, 2
	note Gn3, 2
	rest 1
	note Fs3, 2
	note Fn3, 2
	note Gs3, 2
	note Gn3, 2
	rest 1
	note Fs3, 2
	note Fn3, 2
	note Gs3, 2
	note Gn3, 2
	rest 1
	note As3, 6
	note An3, 6
	note Gs3, 3
	note Gn3, 2
	rest 1
	note Fs3, 2
	note Fn3, 2
	note Gs3, 2
	note Gn3, 2
	rest 1
	note Fs3, 2
	note Fn3, 2
	note Gs3, 2
	note Gn3, 2
	rest 1
	note As3, 6
	note An3, 6
	note Gs3, 3
	note Gn3, 2
	rest 1
	jump sound_effect_148_track_2
	end_track

	.include "asm/sound/song_12.inc"

	sequence dSoundEffect149, 10, 11 @ 081AAF64
	track_offset sound_effect_149_track_1
	track_offset sound_effect_149_track_2

sound_effect_149_track_1: @ Channel 10
	instrument 198
	volume 180
	bend_range 16
	pitch_bend 0
	tie An2, 2
	pitch_bend -32
	tie An2, 2
	pitch_bend -64
	note An2, 2
	pitch_bend -48
	pitch_bend 0
	volume 120
	note Cn5, 1
	note Cn6, 1
	volume 30
	note Cn5, 1
	note Cn6, 1
	rest 4
	volume 120
	note Cs5, 1
	note Cs6, 1
	volume 30
	note Cs5, 1
	note Cs6, 1
	rest 4
	volume 100
	note En5, 1
	note En6, 1
	volume 20
	note En5, 1
	note En6, 1
	rest 4
	volume 80
	note Gn5, 1
	note Gn6, 1
	volume 20
	note Gn5, 1
	note Gn6, 1
	rest 2
	volume 10
	note Gn5, 2
	end_track

sound_effect_149_track_2: @ Channel 11
	instrument 195
	volume 100
	note Gn2, 2
	note Gn3, 2
	end_track

	sequence dSoundEffect150, 10, 11 @ 081AAFC8
	track_offset sound_effect_150_track_1
	track_offset sound_effect_150_track_2

sound_effect_150_track_1: @ Channel 10
	instrument 198
	volume 180
	bend_range 16
	pitch_bend 0
	tie An2, 2
	pitch_bend -32
	tie An2, 2
	pitch_bend -64
	note An2, 2
	pitch_bend -48
	pitch_bend 0
	volume 140
	note Gn5, 1
	note Gn4, 1
	rest 1
	note En5, 1
	note En4, 1
	rest 1
	note Cn5, 1
	note Cn4, 1
	rest 1
	volume 60
	note Gn5, 1
	note Gn4, 1
	rest 1
	note En5, 1
	note En4, 1
	rest 1
	note Cn5, 1
	note Cn4, 1
	end_track

sound_effect_150_track_2: @ Channel 11
	instrument 195
	volume 100
	note Gn2, 2
	note Gn3, 2
	end_track

	sequence dSoundEffect151, 10 @ 081AB018
	track_offset sound_effect_151_track_1

sound_effect_151_track_1: @ Channel 10
	instrument 198
	volume 60
	bend_range 24
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	note An3, 1
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	note An3, 1
	jump sound_effect_151_track_1
	end_track

	sequence dSoundEffect152, 10, 11 @ 081AB04C
	track_offset sound_effect_152_track_1
	track_offset sound_effect_152_track_2

sound_effect_152_track_1: @ Channel 10
	instrument 198
	volume 60
	rest 12
	note Cn6, 2
	note Fn6, 2
	note Gn6, 2
	volume 80
	note Cn7, 2
	note Cn8, 30
	volume 20
	note Cn8, 8
	volume 10
	note Cn8, 8
	end_track

sound_effect_152_track_2: @ Channel 11
	instrument 195
	volume 80
	note An4, 4
	note An3, 16
	volume 40
	note An5, 32
	volume 20
	note An5, 32
	volume 10
	note An5, 32
	end_track

	sequence dSoundEffect153, 10 @ 081AB084
	track_offset sound_effect_153_track_1

sound_effect_153_track_1: @ Channel 10
	instrument 198
	bend_range 12
	volume 20
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 40
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 60
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 80
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 100
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 120
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 140
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 120
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 100
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 80
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 60
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 40
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	volume 20
	pitch_bend 0
	tie Dn4, 1
	pitch_bend 8
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 24
	tie Dn4, 1
	pitch_bend 16
	tie Dn4, 1
	pitch_bend 8
	note Dn4, 1
	end_track

	sequence dSoundEffect154, 10 @ 081AB220
	track_offset sound_effect_154_track_1

sound_effect_154_track_1: @ Channel 10
	instrument 3
	volume 180
	note En4, 4
	rest 2
	note En4, 4
	rest 8
	note En4, 4
	rest 2
	note En4, 4
	rest 8
	note En4, 4
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	volume 80
	note En4, 4
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	volume 40
	note En4, 4
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	volume 20
	note En4, 4
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	rest 2
	note En4, 2
	end_track

	sequence dSoundEffect155, 11 @ 081AB290
	track_offset sound_effect_155_track_1

sound_effect_155_track_1: @ Channel 11
	instrument 195
	volume 120
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 16
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	volume 80
	rest 8
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	volume 40
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	volume 20
	note Cn4, 4
	rest 1
	note Cn4, 4
	end_track

	sequence dSoundEffect156, 11 @ 081AB300
	track_offset sound_effect_156_track_1

sound_effect_156_track_1: @ Channel 11
	instrument 198
	volume 180
	note Gn3, 16
	note Cn4, 8
	note Cn4, 8
	volume 40
	note Dn4, 8
	note Fn4, 8
	volume 20
	note Dn4, 8
	note Fn4, 8
	end_track

	sequence dSoundEffect157, 10, 11 @ 081AB31C
	track_offset sound_effect_157_track_1
	track_offset sound_effect_157_track_2

sound_effect_157_track_1: @ Channel 10
	instrument 199
	volume 140
	bend_range 36
	pitch_bend 0
	note Gn2, 2
	pitch_bend 8
	note Gn2, 2
	pitch_bend 16
	note Gn2, 2
	pitch_bend 24
	end_track

sound_effect_157_track_2: @ Channel 11
	instrument 198
	volume 140
	note An3, 56
	volume 40
	note An3, 12
	volume 20
	note An3, 12
	end_track

	sequence dSoundEffect158, 11 @ 081AB348
	track_offset sound_effect_158_track_1

sound_effect_158_track_1: @ Channel 11
	tempo 80
	instrument 198
	volume 250
	note Gn3, 8
	note Gs3, 8
	note An3, 6
	note As3, 6
	note Bn3, 6
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
	volume 180
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
	volume 120
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
	note Fn4, 4
	volume 60
	note Fn4, 4
	volume 20
	note Fn4, 4
	end_track

	sequence dSoundEffect159, 10 @ 081AB38C
	track_offset sound_effect_159_track_1

sound_effect_159_track_1: @ Channel 10
	instrument 199
	volume 180
	bend_range 64
	pitch_bend 0
	tie Cn2, 1
	pitch_bend 8
	tie Cn2, 1
	pitch_bend 16
	tie Cn2, 1
	pitch_bend 24
	tie Cn2, 1
	pitch_bend 32
	tie Cn2, 1
	pitch_bend 40
	tie Cn2, 1
	pitch_bend 48
	tie Cn2, 1
	pitch_bend 56
	note Cn2, 1
	rest 10
	pitch_bend 0
	tie An2, 2
	pitch_bend 8
	tie An2, 2
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 0
	note An2, 1
	volume 100
	pitch_bend -8
	note An2, 2
	volume 40
	pitch_bend -16
	note An2, 2
	end_track

	sequence dSoundEffect160, 10 @ 081AB3F0
	track_offset sound_effect_160_track_1

sound_effect_160_track_1: @ Channel 10
	tempo 130
	instrument 3
	volume 200
	bend_range 32
	pitch_bend 0
	tie Gn2, 4
	pitch_bend -16
	tie Gn2, 4
	pitch_bend -32
	tie Gn2, 4
	pitch_bend -16
	tie Gn2, 4
	pitch_bend -8
	note Gn2, 4
	volume 80
	pitch_bend 0
	note Gn2, 4
	volume 40
	note Gn2, 4
	end_track

	sequence dSoundEffect161, 11 @ 081AB420
	track_offset sound_effect_161_track_1

sound_effect_161_track_1: @ Channel 11
	tempo 100
	instrument 195
	volume 40
sound_effect_161_track_1_loop:
	note An4, 1
	rest 1
	note Bn4, 1
	rest 1
	note Cn5, 1
	rest 1
	note Dn5, 1
	rest 1
	note En5, 1
	rest 1
	note Fn5, 1
	rest 16
	note An4, 1
	rest 1
	note Bn4, 1
	rest 8
	note An4, 1
	rest 1
	note Bn4, 1
	rest 1
	note Cn5, 1
	rest 1
	note Dn5, 1
	rest 16
	note An4, 1
	rest 1
	note Bn4, 1
	rest 1
	note Cn5, 1
	rest 1
	note Dn5, 1
	rest 1
	note En5, 1
	rest 1
	note Fn5, 1
	rest 16
	note An4, 1
	rest 1
	note Bn4, 1
	rest 1
	note Cn5, 1
	rest 1
	note Dn5, 1
	rest 8
	jump sound_effect_161_track_1_loop
	end_track

	sequence dSoundEffect162, 10, 11 @ 081AB488
	track_offset sound_effect_162_track_1
	track_offset sound_effect_162_track_2

sound_effect_162_track_1: @ Channel 10
	instrument 198
	volume 220
	bend_range 48
	rest 2
	pitch_bend 0
	tie Gn2, 1
	pitch_bend -8
	tie Gn2, 1
	pitch_bend -16
	tie Gn2, 1
	pitch_bend -24
	tie Gn2, 1
	pitch_bend -32
	tie Gn2, 1
	pitch_bend -40
	note Gn2, 1
	pitch_bend 0
	rest 2
	volume 120
	pitch_bend 0
	tie Gn2, 1
	pitch_bend -8
	tie Gn2, 1
	pitch_bend -16
	tie Gn2, 1
	pitch_bend -24
	tie Gn2, 1
	pitch_bend -32
	tie Gn2, 1
	pitch_bend -40
	note Gn2, 1
	volume 40
	pitch_bend 0
	tie Gn2, 1
	pitch_bend -8
	tie Gn2, 1
	pitch_bend -16
	tie Gn2, 1
	pitch_bend -24
	tie Gn2, 1
	pitch_bend -32
	tie Gn2, 1
	pitch_bend -40
	note Gn2, 1
	pitch_bend 0
	end_track

sound_effect_162_track_2: @ Channel 11
	instrument 195
	volume 80
	note An4, 2
	note An3, 6
	rest 2
	note An4, 4
	volume 40
	note An4, 4
	end_track

	sequence dSoundEffect163, 10 @ 081AB50C
	track_offset sound_effect_163_track_1

sound_effect_163_track_1: @ Channel 10
	instrument 3
	bend_range 48
	volume 160
	pitch_bend 0
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend -24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 60
	pitch_bend -40
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -48
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 30
	pitch_bend -56
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -74
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	end_track

	sequence dSoundEffect164, 11 @ 081AB58C
	track_offset sound_effect_164_track_1

sound_effect_164_track_1: @ Channel 11
	@ Bar 1
	instrument 195
	volume 120
	note En3, 72
	volume 80
	note Fn3, 72
	volume 40
	note Dn3, 72
	@ Bar 2
	volume 20
	note Cn3, 36
	volume 10
	note Cn3, 36
	end_track

	sequence dSoundEffect165, 10, 11 @ 081AB5A8
	track_offset sound_effect_165_track_1
	track_offset sound_effect_165_track_2

sound_effect_165_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 20
	pitch_bend 0
	tie Bn5, 1
	pitch_bend -16
	tie Bn5, 1
	pitch_bend -24
	tie Bn5, 1
	pitch_bend -32
	tie Bn5, 1
	pitch_bend -40
	tie Bn5, 1
	pitch_bend -48
	tie Bn5, 1
	pitch_bend -56
	tie Bn5, 1
	pitch_bend -64
	tie Bn5, 1
	pitch_bend -72
	tie Bn5, 1
	pitch_bend -80
	tie Bn5, 1
	pitch_bend -88
	tie Bn5, 1
	pitch_bend -96
	tie Bn5, 1
	pitch_bend -104
	note Bn5, 1
	volume 140
	pitch_bend 0
	note Gn2, 2
	note Cn3, 2
	rest 2
	volume 120
	note Cn5, 1
	note Cn6, 1
	volume 30
	note Cn5, 1
	note Cn6, 1
	rest 4
	volume 120
	note Cs5, 1
	note Cs6, 1
	volume 30
	note Cs5, 1
	note Cs6, 1
	rest 4
	volume 100
	note En5, 1
	note En6, 1
	volume 20
	note En5, 1
	note En6, 1
	rest 4
	volume 80
	note Gn5, 1
	note Gn6, 1
	volume 20
	note Gn5, 1
	note Gn6, 1
	rest 2
	volume 10
	note Gn5, 2
	end_track

sound_effect_165_track_2: @ Channel 11
	instrument 195
	volume 100
	rest 13
	note Cn5, 3
	end_track

	sequence dSoundEffect166, 10 @ 081AB644
	track_offset sound_effect_166_track_1

sound_effect_166_track_1: @ Channel 10
	@ Bar 1
	tempo 80
	instrument 198
	volume 60
	bend_range 16
	pitch_bend 104
	tie An6, 2
	pitch_bend 96
	tie An6, 2
	pitch_bend 95
	tie An6, 2
	pitch_bend 94
	tie An6, 2
	pitch_bend 93
	tie An6, 2
	pitch_bend 92
	tie An6, 2
	pitch_bend 91
	tie An6, 2
	pitch_bend 90
	tie An6, 2
	pitch_bend 89
	tie An6, 2
	pitch_bend 88
	tie An6, 2
	pitch_bend 87
	tie An6, 2
	pitch_bend 86
	tie An6, 2
	pitch_bend 85
	tie An6, 2
	pitch_bend 84
	tie An6, 2
	pitch_bend 83
	tie An6, 2
	pitch_bend 82
	tie An6, 2
	pitch_bend 81
	tie An6, 2
	pitch_bend 80
	tie An6, 2
	pitch_bend 79
	tie An6, 2
	pitch_bend 78
	tie An6, 2
	pitch_bend 77
	tie An6, 2
	pitch_bend 76
	tie An6, 2
	pitch_bend 75
	tie An6, 2
	pitch_bend 74
	tie An6, 2
	pitch_bend 73
	tie An6, 2
	pitch_bend 72
	tie An6, 2
	pitch_bend 71
	tie An6, 2
	pitch_bend 70
	tie An6, 2
	pitch_bend 69
	tie An6, 2
	pitch_bend 68
	tie An6, 2
	pitch_bend 67
	tie An6, 2
	pitch_bend 66
	tie An6, 2
	pitch_bend 65
	tie An6, 2
	pitch_bend 64
	tie An6, 2
	pitch_bend 63
	tie An6, 2
	pitch_bend 62
	tie An6, 2
	pitch_bend 61
	tie An6, 2
	pitch_bend 60
	tie An6, 2
	pitch_bend 59
	tie An6, 2
	pitch_bend 58
	tie An6, 2
	pitch_bend 57
	tie An6, 2
	pitch_bend 56
	tie An6, 2
	pitch_bend 55
	tie An6, 2
	pitch_bend 54
	tie An6, 2
	pitch_bend 53
	tie An6, 2
	pitch_bend 52
	tie An6, 2
	pitch_bend 51
	tie An6, 2
	pitch_bend 50
	tie An6, 2
	pitch_bend 49
	tie An6, 2
	pitch_bend 48
	tie An6, 2
	pitch_bend 47
	tie An6, 2
	pitch_bend 46
	tie An6, 2
	pitch_bend 45
	tie An6, 2
	pitch_bend 44
	tie An6, 2
	pitch_bend 43
	tie An6, 2
	pitch_bend 42
	tie An6, 2
	pitch_bend 41
	tie An6, 2
	pitch_bend 40
	tie An6, 2
	pitch_bend 39
	tie An6, 2
	pitch_bend 38
	tie An6, 2
	pitch_bend 37
	tie An6, 2
	pitch_bend 36
	tie An6, 2
	pitch_bend 35
	tie An6, 2
	pitch_bend 34
	tie An6, 2
	pitch_bend 33
	tie An6, 2
	pitch_bend 32
	tie An6, 2
	pitch_bend 31
	tie An6, 2
	pitch_bend 30
	tie An6, 2
	pitch_bend 29
	tie An6, 2
	pitch_bend 28
	tie An6, 2
	pitch_bend 27
	tie An6, 2
	pitch_bend 26
	tie An6, 2
	pitch_bend 25
	tie An6, 2
	pitch_bend 24
	tie An6, 2
	pitch_bend 23
	tie An6, 2
	pitch_bend 22
	tie An6, 2
	pitch_bend 21
	tie An6, 2
	pitch_bend 20
	tie An6, 2
	pitch_bend 19
	tie An6, 2
	pitch_bend 18
	tie An6, 2
	pitch_bend 17
	tie An6, 2
	pitch_bend 16
	tie An6, 2
	pitch_bend 15
	tie An6, 2
	pitch_bend 14
	tie An6, 2
	pitch_bend 13
	tie An6, 2
	pitch_bend 12
	tie An6, 2
	pitch_bend 11
	tie An6, 2
	pitch_bend 10
	tie An6, 2
	pitch_bend 9
	tie An6, 2
	pitch_bend 8
	tie An6, 2
	pitch_bend 7
	tie An6, 2
	pitch_bend 6
	tie An6, 2
	pitch_bend 5
	tie An6, 2
	pitch_bend 4
	tie An6, 2
	pitch_bend 3
	tie An6, 2
	pitch_bend 2
	tie An6, 2
	@ Bar 2
	pitch_bend 1
	tie An6, 2
	pitch_bend 0
	tie An6, 2
	pitch_bend -1
	tie An6, 2
	pitch_bend -2
	tie An6, 2
	pitch_bend -3
	tie An6, 2
	pitch_bend -4
	tie An6, 2
	pitch_bend -5
	tie An6, 2
	pitch_bend -6
	tie An6, 2
	pitch_bend -7
	tie An6, 2
	pitch_bend -8
	tie An6, 2
	pitch_bend -9
	tie An6, 2
	pitch_bend -10
	tie An6, 2
	pitch_bend -11
	tie An6, 2
	pitch_bend -12
	tie An6, 2
	pitch_bend -13
	tie An6, 2
	pitch_bend -14
	tie An6, 2
	pitch_bend -15
	tie An6, 2
	pitch_bend -16
	tie An6, 2
	pitch_bend -17
	tie An6, 2
	pitch_bend -18
	tie An6, 2
	pitch_bend -19
	tie An6, 2
	pitch_bend -20
	tie An6, 2
	pitch_bend -21
	tie An6, 2
	pitch_bend -22
	tie An6, 2
	pitch_bend -23
	tie An6, 2
	pitch_bend -24
	tie An6, 2
	pitch_bend -25
	tie An6, 2
	pitch_bend -26
	tie An6, 2
	pitch_bend -27
	tie An6, 2
	pitch_bend -28
	tie An6, 2
	pitch_bend -29
	tie An6, 2
	pitch_bend -30
	tie An6, 2
	pitch_bend -31
	tie An6, 2
	pitch_bend -32
	tie An6, 2
	pitch_bend -33
	tie An6, 2
	pitch_bend -34
	tie An6, 2
	pitch_bend -35
	tie An6, 2
	pitch_bend -36
	tie An6, 2
	pitch_bend -37
	tie An6, 2
	pitch_bend -38
	tie An6, 2
	pitch_bend -39
	tie An6, 2
	pitch_bend -40
	tie An6, 2
	pitch_bend -41
	tie An6, 2
	pitch_bend -42
	tie An6, 2
	pitch_bend -43
	tie An6, 2
	pitch_bend -44
	tie An6, 2
	pitch_bend -45
	tie An6, 2
	pitch_bend -46
	tie An6, 2
	pitch_bend -47
	tie An6, 2
	pitch_bend -48
	tie An6, 2
	pitch_bend -49
	tie An6, 2
	pitch_bend -50
	tie An6, 2
	pitch_bend -51
	tie An6, 2
	pitch_bend -52
	tie An6, 2
	pitch_bend -53
	tie An6, 2
	pitch_bend -54
	tie An6, 2
	pitch_bend -55
	tie An6, 2
	pitch_bend -56
	tie An6, 2
	pitch_bend -57
	tie An6, 2
	pitch_bend -58
	tie An6, 2
	pitch_bend -59
	tie An6, 2
	pitch_bend -60
	tie An6, 2
	pitch_bend -61
	tie An6, 2
	pitch_bend -62
	tie An6, 2
	pitch_bend -63
	tie An6, 2
	pitch_bend -64
	tie An6, 2
	pitch_bend -65
	tie An6, 2
	pitch_bend -66
	tie An6, 2
	pitch_bend -67
	tie An6, 2
	pitch_bend -68
	tie An6, 2
	pitch_bend -69
	tie An6, 2
	pitch_bend -70
	tie An6, 2
	pitch_bend -71
	tie An6, 2
	pitch_bend -72
	tie An6, 2
	pitch_bend -73
	tie An6, 2
	pitch_bend -74
	tie An6, 2
	pitch_bend -75
	tie An6, 2
	pitch_bend -76
	tie An6, 2
	pitch_bend -77
	tie An6, 2
	pitch_bend -78
	tie An6, 2
	pitch_bend -79
	tie An6, 2
	pitch_bend -80
	tie An6, 2
	pitch_bend -81
	tie An6, 2
	pitch_bend -82
	tie An6, 2
	pitch_bend -83
	tie An6, 2
	pitch_bend -84
	tie An6, 2
	pitch_bend -85
	tie An6, 2
	pitch_bend -86
	tie An6, 2
	pitch_bend -87
	tie An6, 2
	pitch_bend -88
	tie An6, 2
	pitch_bend -89
	tie An6, 2
	pitch_bend -90
	tie An6, 2
	pitch_bend -91
	tie An6, 2
	pitch_bend -92
	tie An6, 2
	pitch_bend -93
	tie An6, 2
	pitch_bend -94
	tie An6, 2
	@ Bar 3
	pitch_bend -95
	tie An6, 2
	pitch_bend -96
	tie An6, 2
	pitch_bend -97
	tie An6, 2
	pitch_bend -98
	tie An6, 2
	pitch_bend -99
	tie An6, 2
	pitch_bend -100
	tie An6, 2
	pitch_bend -101
	tie An6, 2
	pitch_bend -102
	tie An6, 2
	pitch_bend -103
	tie An6, 2
	pitch_bend -104
	tie An6, 2
	pitch_bend -105
	tie An6, 2
	pitch_bend -106
	tie An6, 2
	pitch_bend -107
	tie An6, 2
	pitch_bend -108
	tie An6, 2
	pitch_bend -109
	tie An6, 2
	pitch_bend -110
	tie An6, 2
	pitch_bend -111
	tie An6, 2
	pitch_bend -112
	tie An6, 2
	pitch_bend -113
	tie An6, 2
	pitch_bend -114
	tie An6, 2
	pitch_bend -115
	tie An6, 2
	pitch_bend -116
	tie An6, 2
	pitch_bend -117
	tie An6, 2
	pitch_bend -118
	tie An6, 2
	pitch_bend -119
	tie An6, 2
	pitch_bend -120
	tie An6, 2
	pitch_bend -121
	tie An6, 2
	pitch_bend -122
	tie An6, 2
	pitch_bend -123
	tie An6, 2
	pitch_bend -124
	tie An6, 2
	pitch_bend -125
	tie An6, 2
	pitch_bend -126
	tie An6, 2
	pitch_bend -127
	tie An6, 2
	pitch_bend -128
	note An6, 2
	pitch_bend 127
	end_track

	sequence dSoundEffect167, 10 @ 081ABABC
	track_offset sound_effect_167_track_1

sound_effect_167_track_1: @ Channel 10
	tempo 120
	instrument 198
	volume 30
	bend_range 240
	pitch_bend 0
	tie An5, 1
	pitch_bend 2
	tie An5, 1
	pitch_bend 4
	tie An5, 1
	pitch_bend 6
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 10
	tie An5, 1
	pitch_bend 12
	tie An5, 1
	pitch_bend 14
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 18
	tie An5, 1
	pitch_bend 20
	tie An5, 3
	pitch_bend 19
	tie An5, 3
	pitch_bend 18
	tie An5, 3
	pitch_bend 17
	tie An5, 3
	pitch_bend 16
	note An5, 3
	volume 5
	pitch_bend 15
	tie An5, 3
	pitch_bend 14
	tie An5, 3
	pitch_bend 13
	tie An5, 3
	pitch_bend 12
	tie An5, 3
	pitch_bend 11
	tie An5, 3
	pitch_bend 10
	end_track

	sequence dSoundEffect168, 10 @ 081ABB30
	track_offset sound_effect_168_track_1

sound_effect_168_track_1: @ Channel 10
	instrument 197
	volume 100
	bend_range 12
	pitch_bend 0
	note Gn5, 1
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	note Gn4, 1
	pitch_bend 0
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	note Gn4, 1
	volume 60
	pitch_bend 0
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	note Gn4, 1
	volume 40
	pitch_bend 0
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	note Gn4, 1
	volume 20
	pitch_bend 0
	tie Gn4, 1
	pitch_bend 8
	tie Gn4, 1
	pitch_bend 16
	note Gn4, 1
	end_track

	sequence dSoundEffect169, 10 @ 081ABB8C
	track_offset sound_effect_169_track_1

sound_effect_169_track_1: @ Channel 10
	instrument 197
	volume 100
	bend_range 12
	pitch_bend 0
	note Gn6, 1
	tie Gn5, 1
	pitch_bend 8
	tie Gn5, 1
	pitch_bend 16
	note Gn5, 1
	pitch_bend 0
	tie Gn5, 1
	pitch_bend 8
	tie Gn5, 1
	pitch_bend 16
	note Gn5, 1
	pitch_bend 0
	tie Gn5, 1
	pitch_bend 8
	tie Gn5, 1
	pitch_bend 16
	note Gn5, 4
	volume 40
	note Gn5, 8
	volume 20
	note Gn5, 8
	end_track

	sequence dSoundEffect170, 11 @ 081ABBCC
	track_offset sound_effect_170_track_1

sound_effect_170_track_1: @ Channel 11
	instrument 195
	volume 120
	note Fn3, 24
	rest 1
	note Fn3, 32
	rest 1
	note Fn3, 12
	rest 1
	note Fn3, 48
	rest 1
	jump sound_effect_170_track_1
	end_track

	sequence dSoundEffect171, 10 @ 081ABBE8
	track_offset sound_effect_171_track_1

sound_effect_171_track_1: @ Channel 10
	instrument 198
	volume 80
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	rest 3
	volume 50
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	rest 3
	volume 20
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	volume 50
	note An8, 3
	rest 3
	note Dn8, 3
	rest 3
	note An7, 3
	rest 3
	note Dn7, 3
	rest 3
	note An6, 3
	rest 3
	jump sound_effect_171_track_1
	end_track

	sequence dSoundEffect172, 10, 11 @ 081ABC48
	track_offset sound_effect_172_track_1
	track_offset sound_effect_172_track_2

sound_effect_172_track_1: @ Channel 10
	instrument 197
	volume 80
	bend_range 24
	pitch_bend -128
	tie Cn5, 4
	pitch_bend -120
	tie Cn5, 4
	pitch_bend -112
	volume 140
	tie Cn5, 2
	pitch_bend -102
	note Cn5, 2
	pitch_bend -96
	volume 110
	tie Cn5, 2
	pitch_bend -88
	tie Cn5, 2
	pitch_bend -80
	tie Cn5, 2
	pitch_bend -72
	volume 80
	tie Cn5, 1
	pitch_bend -64
	tie Cn5, 1
	pitch_bend -56
	tie Cn5, 1
	pitch_bend -48
	tie Cn5, 1
	pitch_bend -40
	note Cn5, 1
	pitch_bend -32
	volume 40
	tie Cn5, 1
	pitch_bend -24
	tie Cn5, 1
	pitch_bend -16
	tie Cn5, 1
	pitch_bend -8
	note Cn5, 1
	pitch_bend 0
	tie Cn5, 1
	pitch_bend 8
	tie Cn5, 1
	pitch_bend 16
	tie Cn5, 1
	pitch_bend 24
	note Cn5, 1
	pitch_bend 32
	volume 20
	tie Cn5, 1
	pitch_bend 40
	tie Cn5, 1
	pitch_bend 48
	tie Cn5, 1
	pitch_bend 56
	note Cn5, 1
	pitch_bend 64
	end_track

sound_effect_172_track_2: @ Channel 11
	instrument 195
	volume 60
	note Dn4, 4
	note Gn5, 12
	volume 40
	note Gs5, 8
	volume 20
	note An5, 8
	volume 10
	note As5, 8
	end_track

	sequence dSoundEffect173, 11 @ 081ABCEC
	track_offset sound_effect_173_track_1

sound_effect_173_track_1: @ Channel 11
	instrument 195
	volume 100
	note Gn3, 8
	note En4, 6
	volume 80
	note Fn4, 2
	volume 60
	note En4, 2
	volume 40
	note Fn4, 2
	volume 20
	note En4, 2
	end_track

	.include "asm/sound/song_13.inc"
	.include "asm/sound/song_14.inc"

	sequence dSoundEffect174, 10 @ 081AE048
	track_offset sound_effect_174_track_1

sound_effect_174_track_1: @ Channel 10
	instrument 197
	volume 100
	note En2, 2
	note An3, 2
	rest 2
	note En5, 2
	note An6, 2
	rest 20
	end_track

	sequence dSoundEffect175, 10 @ 081AE060
	track_offset sound_effect_175_track_1

sound_effect_175_track_1: @ Channel 10
	tempo 130
	instrument 198
	volume 60
	bend_range 28
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	note An4, 1
	pitch_bend 56
	rest 1
	volume 80
	pitch_bend 0
	tie En5, 1
	pitch_bend -8
	tie En5, 1
	pitch_bend -16
	tie En5, 1
	pitch_bend -24
	tie En5, 1
	pitch_bend -32
	note En5, 1
	volume 100
	pitch_bend 40
	tie En5, 1
	pitch_bend 32
	tie En5, 1
	pitch_bend 24
	note En5, 1
	volume 40
	pitch_bend 16
	tie En5, 1
	pitch_bend 0
	note En5, 1
	end_track

	sequence dSoundEffect176, 10 @ 081AE0C8
	track_offset sound_effect_176_track_1

sound_effect_176_track_1: @ Channel 10
	instrument 197
	volume 180
	bend_range 32
	pitch_bend 0
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 8
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 16
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 24
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 32
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 40
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 48
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 40
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 32
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	volume 100
	pitch_bend 24
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	pitch_bend 16
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	volume 50
	pitch_bend 8
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	volume 20
	note Fn3, 1
	note Gn3, 1
	note An3, 1
	note Bn3, 1
	end_track

	sequence dSoundEffect177, 10, 11 @ 081AE1A4
	track_offset sound_effect_177_track_1
	track_offset sound_effect_177_track_2

sound_effect_177_track_1: @ Channel 10
	@ Bar 1
	instrument 198
	bend_range 24
	rest 8
	volume 30
	pitch_bend 0
	tie Gn5, 4
	pitch_bend 8
	tie Gn5, 4
	pitch_bend 16
	tie Gn5, 4
	pitch_bend 24
	note Gn5, 4
	volume 60
	pitch_bend 32
	tie Gn5, 4
	pitch_bend 40
	tie Gn5, 4
	pitch_bend 48
	tie Gn5, 4
	pitch_bend 56
	note Gn5, 4
	volume 30
	pitch_bend 64
	tie Gn5, 4
	pitch_bend 72
	note Gn5, 4
	rest 176
	jump sound_effect_177_track_1
	end_track

sound_effect_177_track_2: @ Channel 11
	@ Bar 1
	instrument 195
	volume 40
	note Gn3, 8
	rest 4
	volume 60
	note Gn3, 8
	rest 4
	volume 80
	note Gs3, 8
	rest 4
	note Gs3, 8
	rest 4
	note An3, 8
	rest 4
	volume 60
	note An3, 8
	rest 12
	volume 30
	note An4, 16
	note Gn4, 16
	volume 40
	note Fn4, 16
	volume 20
	note En4, 16
	rest 80
	jump sound_effect_177_track_2
	end_track

	.include "asm/sound/song_15.inc"
	.include "asm/sound/song_16.inc"
	.include "asm/sound/song_17.inc"
	.include "asm/sound/song_18.inc"
	.include "asm/sound/song_19.inc"
	.include "asm/sound/song_20.inc"
	.include "asm/sound/song_21.inc"
	.include "asm/sound/song_22.inc"
	.include "asm/sound/song_23.inc"
	.include "asm/sound/song_24.inc"
	.include "asm/sound/song_25.inc"

	sequence dSoundEffect179, 10, 11 @ 081BA498
	track_offset sound_effect_179_track_1
	track_offset sound_effect_179_track_2

sound_effect_179_track_1: @ Channel 10
	instrument 198
	rest 12
	volume 65
	note Bn5, 8
	note En6, 24
	volume 20
	note En6, 8
	end_track

sound_effect_179_track_2: @ Channel 11
	instrument 195
	volume 200
	note En4, 4
	volume 100
	note En4, 4
	volume 40
	note En4, 4
	volume 20
	note En4, 4
	end_track

	sequence dSoundEffect178, 10, 11 @ 081BA4C0
	track_offset sound_effect_178_track_1
	track_offset sound_effect_178_track_2

sound_effect_178_track_1: @ Channel 10
	instrument 198
	volume 80
	note An8, 2
	rest 2
	note Dn8, 2
	rest 2
	note An7, 2
	rest 2
	note Dn7, 2
	rest 2
	note An6, 2
	rest 2
	note An8, 2
	rest 2
	note Dn8, 2
	rest 2
	note An7, 2
	rest 2
	note Dn7, 2
	rest 2
	note An6, 2
	rest 2
	volume 60
	note An8, 2
	rest 2
	note Dn8, 2
	rest 2
	note An7, 2
	rest 2
	note Dn7, 2
	rest 2
	note An6, 2
	rest 2
	volume 40
	note An8, 2
	rest 2
	note Dn8, 2
	rest 2
	note An7, 2
	rest 2
	note Dn7, 2
	rest 2
	note An6, 2
	rest 2
	instrument 198
	volume 60
	note Fn5, 2
	note Gn5, 2
	note Cn6, 2
	note Fn6, 2
	note Gn6, 2
	volume 80
	note Cn7, 2
	note Cn8, 30
	volume 20
	note Cn8, 8
	volume 10
	note Cn8, 8
	end_track

sound_effect_178_track_2: @ Channel 11
	@ Bar 1
	rest 22
	instrument 195
	volume 20
	note Bn5, 4
	volume 40
	note An5, 4
	volume 60
	note Gn5, 4
	volume 80
	note Fn5, 4
	volume 100
	note En5, 4
	volume 120
	note Dn5, 4
	volume 140
	note Cn5, 4
	volume 160
	note Bn4, 4
	volume 180
	note An4, 4
	note Gn4, 4
	note Fn4, 4
	volume 120
	note An4, 4
	note An3, 16
	volume 80
	note An5, 32
	volume 40
	note An5, 32
	volume 20
	note An5, 32
	volume 10
	note An5, 32
	end_track

	sequence dSoundEffect180, 10, 11 @ 081BA580
	track_offset sound_effect_180_track_1
	track_offset sound_effect_180_track_2

sound_effect_180_track_1: @ Channel 10
	tempo 120
	instrument 199
	volume 120
	note Gs2, 4
	note Gs4, 3
	note Gs5, 3
	rest 2
	note Gs2, 4
	note Fs4, 3
	note Fs5, 3
	rest 14
	note Gs2, 4
	note Fs4, 3
	note Fs5, 3
	rest 2
	note Gs2, 4
	note Fs4, 3
	note Fs5, 3
	rest 8
	note As2, 4
	note Fn4, 3
	note Fn5, 3
	rest 8
	note Cn3, 4
	note Ds4, 3
	note Ds5, 3
	rest 8
	note Cs3, 4
	note Cs4, 3
	note Cs5, 3
	rest 2
	note Gs2, 5
	note Gs3, 5
	rest 14
	note Gs2, 5
	note Gs3, 5
	rest 2
	note Cs2, 5
	note Cs3, 5
	end_track

sound_effect_180_track_2: @ Channel 11
	tempo 120
	instrument 195
	volume 80
	note Gn4, 2
	rest 10
	note Gn4, 2
	rest 22
	note Gn4, 2
	rest 10
	note Gn4, 2
	rest 16
	note Gn4, 2
	rest 16
	note Gn4, 2
	rest 16
	note Gn4, 2
	rest 10
	note Gn4, 2
	rest 10
	note Gn4, 2
	rest 10
	note Gn4, 2
	rest 10
	note Gn4, 2
	end_track

	.include "asm/sound/song_26.inc"

	sequence dSoundEffect181, 11 @ 081BA918
	track_offset sound_effect_181_track_2

sound_effect_181_track_1: @ Unused
	instrument 198
	rest 12
	volume 65
	note Bn5, 8
	note En6, 24
	volume 20
	note En6, 8
	end_track

sound_effect_181_track_2: @ Channel 11
	instrument 195
	volume 200
	note En4, 4
	volume 100
	note En4, 4
	volume 40
	note En4, 4
	volume 20
	note En4, 4
	end_track

	sequence dSoundEffect182, 1 @ 081BA940
	track_offset sound_effect_182_track_1

sound_effect_182_track_1: @ Channel 1
	instrument 247
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect183, 1 @ 081BA94C
	track_offset sound_effect_183_track_1

sound_effect_183_track_1: @ Channel 1
	instrument 245
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect184, 1 @ 081BA958
	track_offset sound_effect_184_track_1

sound_effect_184_track_1: @ Channel 1
	instrument 246
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect185, 1 @ 081BA964
	track_offset sound_effect_185_track_1

sound_effect_185_track_1: @ Channel 1
	instrument 244
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect186, 1 @ 081BA970
	track_offset sound_effect_186_track_1

sound_effect_186_track_1: @ Channel 1
	instrument 253
	volume 200
	note Cn4, 86
	end_track

	sequence dSoundEffect187, 1 @ 081BA97C
	track_offset sound_effect_187_track_1

sound_effect_187_track_1: @ Channel 1
	instrument 254
	volume 200
	note Cn4, 86
	end_track

	sequence dSoundEffect211, 10 @ 081BA988
	track_offset sound_effect_211_track_1

sound_effect_211_track_1: @ Channel 10
	tempo 80
	instrument 198
	bend_range 64
	volume 80
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 56
	tie An3, 1
	pitch_bend 64
	tie An3, 1
	pitch_bend 72
	tie An3, 1
	pitch_bend 80
	tie An3, 1
	pitch_bend 88
	tie An3, 1
	pitch_bend 96
	volume 30
	pan 150
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 56
	tie An3, 1
	pitch_bend 64
	tie An3, 1
	pitch_bend 72
	tie An3, 1
	pitch_bend 80
	tie An3, 1
	pitch_bend 88
	tie An3, 1
	pitch_bend 96
	volume 10
	pan 120
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 56
	tie An3, 1
	pitch_bend 64
	tie An3, 1
	pitch_bend 72
	tie An3, 1
	pitch_bend 80
	tie An3, 1
	pitch_bend 88
	tie An3, 1
	pitch_bend 96
	end_track

	sequence dSoundEffect210, 10 @ 081BAA44
	track_offset sound_effect_210_track_1

sound_effect_210_track_1: @ Channel 10
	instrument 198
	volume 20
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	volume 50
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	volume 20
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	volume 10
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	note Gn6, 1
	note Gs6, 1
	jump sound_effect_210_track_1
	end_track

	sequence dSoundEffect207, 11 @ 081BAAD8
	track_offset sound_effect_207_track_1

sound_effect_207_track_1: @ Channel 11
	instrument 195
	volume 60
	note Fn4, 2
	note Gn4, 6
	note An4, 6
	volume 40
	note An4, 6
	note Fn4, 6
	volume 40
	note Fn4, 6
	end_track

	sequence dSoundEffect208, 10 @ 081BAAF4
	track_offset sound_effect_208_track_1

sound_effect_208_track_1: @ Channel 10
	instrument 195
	volume 120
	note En2, 3
	end_track

	sequence dSoundEffect198, 0 @ 081BAB00
	track_offset sound_effect_198_track_1

sound_effect_198_track_1: @ Channel 0
	volume 255
	instrument 131
	note Cn4, 56
	end_track

	sequence dSoundEffect199, 1 @ 081BAB0C
	track_offset sound_effect_199_track_1

sound_effect_199_track_1: @ Channel 1
	volume 255
	instrument 132
	note Cn4, 56
	end_track

	sequence dSoundEffect201, 1 @ 081BAB18
	track_offset sound_effect_201_track_1

sound_effect_201_track_1: @ Channel 1
	volume 255
	instrument 134
	note Cn4, 184
	end_track

	sequence dSoundEffect212, 10, 11 @ 081BAB24
	track_offset sound_effect_212_track_1
	track_offset sound_effect_212_track_2

sound_effect_212_track_1: @ Channel 10
	instrument 198
	volume 80
	rest 4
	note En5, 2
	end_track

sound_effect_212_track_2: @ Channel 11
	instrument 195
	volume 140
	note An6, 3
	end_track

	sequence dSoundEffect213, 10 @ 081BAB3C
	track_offset sound_effect_213_track_1

sound_effect_213_track_1: @ Channel 10
	tempo 140
	instrument 198
	bend_range 48
	volume 100
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 0
	volume 30
	pan 130
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 0
	volume 10
	pan 110
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 48
	tie An3, 1
	pitch_bend 40
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 0
	end_track

	sequence dSoundEffect209, 11 @ 081BAC0C
	track_offset sound_effect_209_track_1

sound_effect_209_track_1: @ Channel 11
	instrument 195
	volume 140
	note Cn6, 6
	volume 200
	note Bn3, 2
	note Dn4, 6
	volume 100
	note Dn4, 6
	volume 40
	note Dn4, 6
	volume 20
	note Dn4, 6
	volume 10
	note Dn4, 6
	end_track

	sequence dSoundEffect188, 1, 10 @ 081BAC30
	track_offset sound_effect_188_track_1
	track_offset sound_effect_188_track_2

sound_effect_188_track_1: @ Channel 1
	volume 200
	instrument 150
	note Cn4, 64
	instrument 255
	note Cn4, 64
	end_track

sound_effect_188_track_2: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	rest 132
sound_effect_188_track_2_loop:
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 0
	jump sound_effect_188_track_2_loop
	end_track

	sequence dSoundEffect189, 1, 10 @ 081BAD4C
	track_offset sound_effect_189_track_1
	track_offset sound_effect_189_track_2

sound_effect_189_track_1: @ Channel 1
	volume 200
	instrument 251
	note Cn4, 60
	instrument 249
	note Cn4, 56
	end_track

sound_effect_189_track_2: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	rest 128
sound_effect_189_track_2_loop:
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 0
	jump sound_effect_189_track_2_loop
	end_track

	sequence dSoundEffect190, 1, 10 @ 081BAE68
	track_offset sound_effect_190_track_1
	track_offset sound_effect_190_track_2

sound_effect_190_track_1: @ Channel 1
	volume 200
	instrument 248
	note Cn4, 56
	instrument 250
	note Cn4, 56
	end_track

sound_effect_190_track_2: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	rest 120
sound_effect_190_track_2_loop:
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 0
	jump sound_effect_190_track_2_loop
	end_track

	sequence dSoundEffect206, 10, 11 @ 081BAF84
	track_offset sound_effect_206_track_1
	track_offset sound_effect_206_track_2

sound_effect_206_track_1: @ Channel 10
	tempo 60
	instrument 198
	volume 40
	bend_range 20
	pitch_bend 0
	tie Bn5, 1
	pitch_bend -16
	tie Bn5, 1
	pitch_bend -24
	tie Bn5, 1
	pitch_bend -32
	tie Bn5, 1
	pitch_bend -40
	tie Bn5, 1
	pitch_bend -48
	tie Bn5, 1
	pitch_bend -56
	tie Bn5, 1
	pitch_bend -64
	tie Bn5, 1
	pitch_bend -72
	tie Bn5, 1
	pitch_bend -80
	tie Bn5, 1
	pitch_bend -88
	tie Bn5, 1
	pitch_bend -96
	tie Bn5, 1
	pitch_bend -104
	note Bn5, 1
	tempo 100
	volume 140
	pitch_bend 0
	note Gn2, 2
	note Dn3, 2
	rest 2
	note Gn5, 2
	rest 2
	volume 10
	note Gn5, 2
	end_track

sound_effect_206_track_2: @ Channel 11
	tempo 60
	instrument 195
	volume 100
	rest 13
	tempo 100
	note Cn5, 3
	end_track

	sequence dSoundEffect191, 1, 10 @ 081BAFF4
	track_offset sound_effect_191_track_1
	track_offset sound_effect_191_track_2

sound_effect_191_track_1: @ Channel 1
	volume 200
	instrument 252
	note Cn4, 56
	instrument 151
	note Cn4, 56
	end_track

sound_effect_191_track_2: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	rest 120
sound_effect_191_track_2_loop:
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 64
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	pitch_bend 32
	rest 2
	pitch_bend 64
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 0
	jump sound_effect_191_track_2_loop
	end_track

	sequence dSoundEffect197, 1 @ 081BB110
	track_offset sound_effect_197_track_1

sound_effect_197_track_1: @ Channel 1
	volume 255
	instrument 130
	note Cn4, 120
	end_track

	sequence dSoundEffect202, 1 @ 081BB11C
	track_offset sound_effect_202_track_1

sound_effect_202_track_1: @ Channel 1
	volume 220
	instrument 133
	note Cn4, 80
	end_track

	sequence dSoundEffect200, 0 @ 081BB128
	track_offset sound_effect_200_track_1

sound_effect_200_track_1: @ Channel 0
	volume 255
	instrument 131
	note En4, 56
	end_track

	sequence dSoundEffect203, 1 @ 081BB134
	track_offset sound_effect_203_track_1

sound_effect_203_track_1: @ Channel 1
	volume 255
	instrument 135
	note Cn4, 120
	end_track

	sequence dSoundEffect204, 1 @ 081BB140
	track_offset sound_effect_204_track_1

sound_effect_204_track_1: @ Channel 1
	volume 220
	instrument 136
	note Cn4, 72
	end_track

	sequence dSoundEffect205, 1 @ 081BB14C
	track_offset sound_effect_205_track_1

sound_effect_205_track_1: @ Channel 1
	tempo 80
	volume 220
	instrument 137
	bend_range 40
	pitch_bend 0
	tie Cn4, 32
	volume 210
	pitch_bend -1
	tie Cn4, 2
	volume 200
	pitch_bend -2
	tie Cn4, 2
	volume 190
	pitch_bend -3
	tie Cn4, 2
	volume 180
	pitch_bend -4
	tie Cn4, 2
	volume 170
	pitch_bend -5
	tie Cn4, 2
	volume 160
	pitch_bend -6
	tie Cn4, 2
	volume 150
	pitch_bend -7
	tie Cn4, 2
	volume 140
	pitch_bend -8
	tie Cn4, 2
	volume 130
	pitch_bend -9
	tie Cn4, 2
	volume 120
	pitch_bend -10
	tie Cn4, 2
	volume 110
	pitch_bend -11
	tie Cn4, 2
	volume 100
	pitch_bend -12
	tie Cn4, 2
	volume 90
	pitch_bend -13
	tie Cn4, 2
	volume 80
	pitch_bend -14
	tie Cn4, 2
	volume 70
	pitch_bend -15
	tie Cn4, 2
	volume 60
	pitch_bend -16
	volume 50
	note Cn4, 2
	end_track

	sequence dSoundEffect219, 11 @ 081BB1D0
	track_offset sound_effect_219_track_1

sound_effect_219_track_1: @ Channel 11
	instrument 195
	volume 80
	note Cn7, 4
	rest 4
	note Cn6, 4
	rest 4
	note Cn5, 4
	rest 4
	note Cn4, 4
	rest 4
	volume 40
	note Cn7, 4
	rest 4
	note Cn6, 4
	rest 4
	note Cn5, 4
	rest 4
	note Cn4, 4
	rest 4
	jump sound_effect_219_track_1
	end_track

	sequence dSoundEffect218, 11 @ 081BB200
	track_offset sound_effect_218_track_1

sound_effect_218_track_1: @ Channel 11
	instrument 195
	volume 80
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 16
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	volume 40
	note Cn4, 4
	rest 1
	note Cn4, 4
	rest 8
	volume 20
	note Cn4, 4
	rest 1
	note Cn4, 4
	jump sound_effect_218_track_1
	end_track

	sequence dSoundEffect215, 10 @ 081BB270
	track_offset sound_effect_215_track_1

sound_effect_215_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 32
	pitch_bend 0
	tie Fn5, 2
	pitch_bend 8
	tie Fn5, 2
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 24
	tie Fn5, 1
	pitch_bend 32
	tie Fn5, 1
	pitch_bend 40
	note Fn5, 1
	pitch_bend 48
	rest 6
	volume 30
	pitch_bend 0
	tie Fn5, 2
	pitch_bend 8
	tie Fn5, 2
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 24
	tie Fn5, 1
	pitch_bend 32
	tie Fn5, 1
	pitch_bend 40
	note Fn5, 1
	pitch_bend 48
	rest 6
	volume 10
	pitch_bend 0
	tie Fn5, 2
	pitch_bend 8
	tie Fn5, 2
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 24
	tie Fn5, 1
	pitch_bend 32
	tie Fn5, 1
	pitch_bend 40
	note Fn5, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect216, 10 @ 081BB2E0
	track_offset sound_effect_216_track_1

sound_effect_216_track_1: @ Channel 10
	tempo 140
	instrument 198
	bend_range 32
	volume 80
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 8
	volume 30
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 8
	volume 80
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 8
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 8
	volume 10
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect217, 10 @ 081BB398
	track_offset sound_effect_217_track_1

sound_effect_217_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 32
	pitch_bend 0
	tie Dn5, 2
	pitch_bend 8
	tie Dn5, 2
	pitch_bend 16
	tie Dn5, 1
	pitch_bend 24
	tie Dn5, 1
	pitch_bend 32
	tie Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 48
	rest 6
	volume 30
	pitch_bend 0
	tie Dn5, 2
	pitch_bend 8
	tie Dn5, 2
	pitch_bend 16
	tie Dn5, 1
	pitch_bend 24
	tie Dn5, 1
	pitch_bend 32
	tie Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 48
	rest 6
	volume 10
	pitch_bend 0
	tie Dn5, 2
	pitch_bend 8
	tie Dn5, 2
	pitch_bend 16
	tie Dn5, 1
	pitch_bend 24
	tie Dn5, 1
	pitch_bend 32
	tie Dn5, 1
	pitch_bend 40
	note Dn5, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect214, 10 @ 081BB408
	track_offset sound_effect_214_track_1

sound_effect_214_track_1: @ Channel 10
	instrument 3
	volume 160
	rest 24
	bend_range 48
	pitch_bend 0
	tie Gn3, 4
	pitch_bend 8
	tie Gn3, 2
	pitch_bend 16
	tie Gn3, 2
	pitch_bend 24
	tie Gn3, 1
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	note Gn3, 1
	volume 40
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	note Gn3, 1
	end_track

	sequence dSoundEffect192, 1 @ 081BB4A4
	track_offset sound_effect_192_track_1

sound_effect_192_track_1: @ Channel 1
	instrument 152
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect193, 1 @ 081BB4B0
	track_offset sound_effect_193_track_1

sound_effect_193_track_1: @ Channel 1
	instrument 153
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect194, 1 @ 081BB4BC
	track_offset sound_effect_194_track_1

sound_effect_194_track_1: @ Channel 1
	instrument 154
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect195, 1 @ 081BB4C8
	track_offset sound_effect_195_track_1

sound_effect_195_track_1: @ Channel 1
	instrument 155
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect196, 1 @ 081BB4D4
	track_offset sound_effect_196_track_1

sound_effect_196_track_1: @ Channel 1
	instrument 156
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect226, 1 @ 081BB4E0
	track_offset sound_effect_226_track_1

sound_effect_226_track_1: @ Channel 1
	instrument 161
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect227, 1 @ 081BB4EC
	track_offset sound_effect_227_track_1

sound_effect_227_track_1: @ Channel 1
	instrument 162
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect228, 1 @ 081BB4F8
	track_offset sound_effect_228_track_1

sound_effect_228_track_1: @ Channel 1
	instrument 163
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect229, 1 @ 081BB504
	track_offset sound_effect_229_track_1

sound_effect_229_track_1: @ Channel 1
	instrument 164
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect230, 1 @ 081BB510
	track_offset sound_effect_230_track_1

sound_effect_230_track_1: @ Channel 1
	instrument 165
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect222, 0 @ 081BB51C
	track_offset sound_effect_222_track_1

sound_effect_222_track_1: @ Channel 0
	instrument 157
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect223, 0 @ 081BB528
	track_offset sound_effect_223_track_1

sound_effect_223_track_1: @ Channel 0
	instrument 158
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect224, 0 @ 081BB534
	track_offset sound_effect_224_track_1

sound_effect_224_track_1: @ Channel 0
	instrument 159
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect225, 0 @ 081BB540
	track_offset sound_effect_225_track_1

sound_effect_225_track_1: @ Channel 0
	instrument 160
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect220, 0 @ 081BB54C
	track_offset sound_effect_220_track_1

sound_effect_220_track_1: @ Channel 0
	instrument 166
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect221, 0, 1 @ 081BB558
	track_offset sound_effect_221_track_1
	track_offset sound_effect_221_track_2

sound_effect_221_track_1: @ Channel 0
	rest 1
	instrument 175
	volume 220
	pan 180
	note Cn4, 120
	end_track

sound_effect_221_track_2: @ Channel 1
	instrument 144
	volume 220
	pan 60
	note Cn4, 120
	end_track

	sequence dSoundEffect231, 0 @ 081BB574
	track_offset sound_effect_231_track_1

sound_effect_231_track_1: @ Channel 0
	instrument 173
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect232, 0 @ 081BB580
	track_offset sound_effect_232_track_1

sound_effect_232_track_1: @ Channel 0
	instrument 168
	volume 250
	note Cn4, 160
	end_track

	sequence dSoundEffect234, 0 @ 081BB58C
	track_offset sound_effect_234_track_1

sound_effect_234_track_1: @ Channel 0
	@ Bar 1
	instrument 170
	volume 240
	tie Cn4, 192
	@ Bar 2
	tie Cn4, 192
	@ Bar 3
	note Cn4, 192
	@ Bar 4
	instrument 171
	tie Cn4, 192
	@ Bar 5
	tie Cn4, 192
	@ Bar 6
	note Cn4, 192
	jump sound_effect_234_track_1
	end_track

	sequence dSoundEffect235, 0 @ 081BB5AC
	track_offset sound_effect_235_track_1

sound_effect_235_track_1: @ Channel 0
	instrument 172
	volume 240
	note Cn4, 120
	end_track

	sequence dSoundEffect236, 0 @ 081BB5B8
	track_offset sound_effect_236_track_1

sound_effect_236_track_1: @ Channel 0
	instrument 167
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect237, 0 @ 081BB5C4
	track_offset sound_effect_237_track_1

sound_effect_237_track_1: @ Channel 0
	instrument 174
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect238, 0 @ 081BB5D0
	track_offset sound_effect_238_track_1

sound_effect_238_track_1: @ Channel 0
	instrument 176
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect239, 0 @ 081BB5DC
	track_offset sound_effect_239_track_1

sound_effect_239_track_1: @ Channel 0
	instrument 177
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect240, 0 @ 081BB5E8
	track_offset sound_effect_240_track_1

sound_effect_240_track_1: @ Channel 0
	instrument 178
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect241, 0 @ 081BB5F4
	track_offset sound_effect_241_track_1

sound_effect_241_track_1: @ Channel 0
	instrument 179
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect244, 0 @ 081BB600
	track_offset sound_effect_244_track_1

sound_effect_244_track_1: @ Channel 0
	instrument 182
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect245, 1 @ 081BB60C
	track_offset sound_effect_245_track_1

sound_effect_245_track_1: @ Channel 1
	instrument 183
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect246, 1 @ 081BB618
	track_offset sound_effect_246_track_1

sound_effect_246_track_1: @ Channel 1
	instrument 184
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect247, 1 @ 081BB624
	track_offset sound_effect_247_track_1

sound_effect_247_track_1: @ Channel 1
	instrument 185
	volume 250
	note Cn4, 176
	end_track

	sequence dSoundEffect248, 1 @ 081BB630
	track_offset sound_effect_248_track_1

sound_effect_248_track_1: @ Channel 1
	instrument 186
	volume 240
	note Cn4, 144
	end_track

	sequence dSoundEffect249, 1 @ 081BB63C
	track_offset sound_effect_249_track_1

sound_effect_249_track_1: @ Channel 1
	instrument 187
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect250, 1 @ 081BB648
	track_offset sound_effect_250_track_1

sound_effect_250_track_1: @ Channel 1
	instrument 188
	volume 250
	note Cn4, 160
	end_track

	sequence dSoundEffect252, 1 @ 081BB654
	track_offset sound_effect_252_track_1

sound_effect_252_track_1: @ Channel 1
	instrument 189
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect253, 1 @ 081BB660
	track_offset sound_effect_253_track_1

sound_effect_253_track_1: @ Channel 1
	instrument 141
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect254, 1 @ 081BB66C
	track_offset sound_effect_254_track_1

sound_effect_254_track_1: @ Channel 1
	rest 2
	instrument 142
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect256, 1 @ 081BB67C
	track_offset sound_effect_256_track_1

sound_effect_256_track_1: @ Channel 1
	instrument 143
	volume 220
	note Cn4, 86
	end_track

	sequence dSoundEffect257, 1 @ 081BB688
	track_offset sound_effect_257_track_1

sound_effect_257_track_1: @ Channel 1
	instrument 145
	volume 250
	note Cn4, 120
	end_track

	sequence dSoundEffect258, 1 @ 081BB694
	track_offset sound_effect_258_track_1

sound_effect_258_track_1: @ Channel 1
	instrument 146
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect260, 1 @ 081BB6A0
	track_offset sound_effect_260_track_1

sound_effect_260_track_1: @ Channel 1
	instrument 147
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect261, 1 @ 081BB6AC
	track_offset sound_effect_261_track_1

sound_effect_261_track_1: @ Channel 1
	instrument 148
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect262, 1 @ 081BB6B8
	track_offset sound_effect_262_track_1

sound_effect_262_track_1: @ Channel 1
	instrument 149
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect263, 1 @ 081BB6C4
	track_offset sound_effect_263_track_1

sound_effect_263_track_1: @ Channel 1
	instrument 129
	volume 230
	note Cn4, 86
	end_track

	sequence dSoundEffect264, 1 @ 081BB6D0
	track_offset sound_effect_264_track_1

sound_effect_264_track_1: @ Channel 1
	instrument 128
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect265, 1 @ 081BB6DC
	track_offset sound_effect_265_track_1

sound_effect_265_track_1: @ Channel 1
	instrument 127
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect266, 10 @ 081BB6E8
	track_offset sound_effect_266_track_1

sound_effect_266_track_1: @ Channel 10
	instrument 3
	volume 160
	note An6, 4
	note En7, 4
	note An7, 8
	volume 80
	note An7, 4
	volume 40
	note An7, 4
	volume 20
	note An7, 4
	end_track

	sequence dSoundEffect267, 10 @ 081BB704
	track_offset sound_effect_267_track_1

sound_effect_267_track_1: @ Channel 10
	instrument 199
	volume 80
	bend_range 24
	pitch_bend 0
	note An6, 1
	note Gs6, 1
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	volume 60
	pitch_bend -8
	note An6, 1
	note Gs6, 1
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	volume 40
	pitch_bend -16
	note An6, 1
	note Gs6, 1
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	volume 20
	pitch_bend -24
	note An6, 1
	note Gs6, 1
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	volume 10
	pitch_bend -32
	note An6, 1
	note Gs6, 1
	note Gn6, 1
	note Fs6, 1
	note Fn6, 1
	note En6, 1
	note Ds6, 1
	note Dn6, 1
	end_track

	sequence dSoundEffect268, 10, 11 @ 081BB774
	track_offset sound_effect_268_track_1
	track_offset sound_effect_268_track_2

sound_effect_268_track_1: @ Channel 10
	instrument 3
	bend_range 64
	volume 120
	pitch_bend 0
	tie An3, 1
	pitch_bend 8
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 32
	tie An3, 1
	pitch_bend 24
	tie An3, 1
	pitch_bend 16
	tie An3, 1
	pitch_bend 8
	note An3, 1
	pitch_bend 0
	volume 100
	pitch_bend 0
	tie As3, 1
	pitch_bend 8
	tie As3, 1
	pitch_bend 16
	tie As3, 1
	pitch_bend 24
	tie As3, 1
	pitch_bend 32
	tie As3, 1
	pitch_bend 24
	tie As3, 1
	pitch_bend 16
	tie As3, 1
	pitch_bend 8
	note As3, 1
	pitch_bend 0
	volume 80
	pitch_bend 0
	tie Bn3, 1
	pitch_bend 8
	tie Bn3, 1
	pitch_bend 16
	tie Bn3, 1
	pitch_bend 24
	tie Bn3, 1
	pitch_bend 32
	tie Bn3, 1
	pitch_bend 24
	tie Bn3, 1
	pitch_bend 16
	tie Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 0
	volume 60
	pitch_bend 0
	tie Cn4, 1
	pitch_bend 8
	tie Cn4, 1
	pitch_bend 16
	tie Cn4, 1
	pitch_bend 24
	tie Cn4, 1
	pitch_bend 32
	tie Cn4, 1
	pitch_bend 24
	tie Cn4, 1
	pitch_bend 16
	tie Cn4, 1
	pitch_bend 8
	note Cn4, 1
	pitch_bend 0
	volume 40
	pitch_bend 0
	tie Cs4, 1
	pitch_bend 8
	tie Cs4, 1
	pitch_bend 16
	tie Cs4, 1
	pitch_bend 24
	tie Cs4, 1
	pitch_bend 32
	tie Cs4, 1
	pitch_bend 24
	tie Cs4, 1
	pitch_bend 16
	tie Cs4, 1
	pitch_bend 8
	note Cs4, 1
	pitch_bend 0
	jump sound_effect_268_track_1
	end_track

sound_effect_268_track_2: @ Channel 11
	instrument 195
	volume 20
	note Bn5, 4
	volume 40
	note An5, 4
	volume 60
	note Gn5, 4
	note Fn5, 4
	note En5, 4
	note Dn5, 4
	note En5, 4
	note Fn5, 4
	note Gn5, 4
	volume 40
	note An5, 4
	volume 20
	note Bn5, 4
	jump sound_effect_268_track_2
	end_track

	sequence dSoundEffect269, 11 @ 081BB880
	track_offset sound_effect_269_track_1

sound_effect_269_track_1: @ Channel 11
	instrument 195
	volume 80
	note An3, 8
	note Fn4, 2
	note Gn4, 8
	note An4, 4
	volume 40
	note An4, 4
	note Fn4, 4
	volume 40
	note Fn4, 4
	end_track

	sequence dSoundEffect270, 10, 11 @ 081BB89C
	track_offset sound_effect_270_track_1
	track_offset sound_effect_270_track_2

sound_effect_270_track_1: @ Channel 10
	instrument 198
	rest 16
	volume 100
	note An7, 2
	rest 4
	note En7, 2
	rest 4
	note Bn6, 2
	rest 0
	volume 60
	note An7, 2
	rest 4
	note En7, 2
	rest 4
	note Bn6, 2
	rest 4
	volume 20
	note An7, 2
	rest 4
	note En7, 2
	rest 4
	note Bn6, 2
	end_track

sound_effect_270_track_2: @ Channel 11
	instrument 195
	volume 40
	note Bn5, 4
	note Fn5, 4
	volume 80
	note Dn5, 4
	note An4, 4
	note An3, 4
	pitch_bend 20
	note An3, 4
	end_track

	sequence dSoundEffect271, 10, 11 @ 081BB8E4
	track_offset sound_effect_271_track_1
	track_offset sound_effect_271_track_2

sound_effect_271_track_1: @ Channel 10
	instrument 197
	volume 80
	bend_range 48
	note Fn3, 2
	note Gn3, 2
	note An3, 2
	note Bn3, 2
	note Cn3, 2
	note Dn3, 2
	note En3, 2
	note Fn3, 2
	volume 40
	pitch_bend 0
	tie Fn3, 1
	pitch_bend -8
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -32
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -8
	note Fn3, 1
	pitch_bend 0
	note Fn3, 2
	note Gn3, 2
	note An3, 2
	note Bn3, 2
	note Cn3, 2
	note Dn3, 2
	note En3, 2
	note Fn3, 2
	volume 40
	pitch_bend 0
	tie Fn3, 1
	pitch_bend -8
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -32
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -8
	note Fn3, 1
	pitch_bend 0
	volume 10
	tie Fn3, 1
	pitch_bend -8
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -32
	tie Fn3, 1
	pitch_bend -24
	tie Fn3, 1
	pitch_bend -16
	tie Fn3, 1
	pitch_bend -8
	note Fn3, 1
	pitch_bend 0
	end_track

sound_effect_271_track_2: @ Channel 11
	instrument 195
	volume 80
	note Fn3, 24
	volume 40
	note Fn3, 24
	volume 20
	note Fn3, 24
	end_track

	sequence dSoundEffect272, 11 @ 081BB9A0
	track_offset sound_effect_272_track_1

sound_effect_272_track_1: @ Channel 11
	instrument 195
	volume 80
	note Fn4, 4
	note An4, 4
	note Dn4, 16
	volume 40
	note Dn4, 8
	volume 20
	note Dn4, 8
	end_track

	sequence dSoundEffect273, 10, 11 @ 081BB9B8
	track_offset sound_effect_273_track_1
	track_offset sound_effect_273_track_2

sound_effect_273_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 24
	pitch_bend 0
	tie An6, 4
	pitch_bend -8
	tie An6, 4
	pitch_bend -16
	tie An6, 4
	pitch_bend -24
	note An6, 4
	pitch_bend -32
	volume 40
	tie An6, 2
	pitch_bend -40
	tie An6, 2
	pitch_bend -48
	tie An6, 2
	pitch_bend -56
	note An6, 2
	pitch_bend -64
	volume 20
	tie An6, 2
	pitch_bend -72
	tie An6, 2
	pitch_bend -80
	tie An6, 2
	pitch_bend -88
	note An6, 2
	pitch_bend -106
	end_track

sound_effect_273_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 60
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 40
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 30
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 20
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 10
	note Gn4, 1
	note Gn5, 1
	rest 2
	end_track

	sequence dSoundEffect274, 10, 11 @ 081BBA5C
	track_offset sound_effect_274_track_1
	track_offset sound_effect_274_track_2

sound_effect_274_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 32
	pitch_bend 0
	note An4, 1
	note Bn4, 1
	note Cn5, 1
	note Dn5, 1
	note En5, 1
	note Fn5, 1
	pitch_bend 8
	note An4, 1
	note Bn4, 1
	note Cn5, 1
	note Dn5, 1
	note En5, 1
	note Fn5, 1
	volume 40
	pitch_bend 16
	note An4, 1
	note Bn4, 1
	note Cn5, 1
	note Dn5, 1
	note En5, 1
	note Fn5, 1
	volume 20
	pitch_bend 24
	note An4, 1
	note Bn4, 1
	note Cn5, 1
	note Dn5, 1
	note En5, 1
	note Fn5, 1
	volume 10
	pitch_bend 24
	note An4, 1
	note Bn4, 1
	note Cn5, 1
	note Dn5, 1
	note En5, 1
	note Fn5, 1
	end_track

sound_effect_274_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 60
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 40
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 30
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 20
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 10
	note Gn4, 1
	note Gn5, 1
	rest 2
	end_track

	sequence dSoundEffect275, 10, 11 @ 081BBB0C
	track_offset sound_effect_275_track_1
	track_offset sound_effect_275_track_2

sound_effect_275_track_1: @ Channel 10
	instrument 197
	volume 160
	bend_range 48
	pitch_bend 0
	note Gn2, 1
	note Cn3, 1
	pitch_bend -8
	note Gn2, 1
	note Cn3, 1
	pitch_bend -16
	note Gn2, 1
	note Cn3, 1
	pitch_bend -24
	note Gn2, 1
	note Cn3, 1
	pitch_bend -32
	note Gn2, 1
	note Cn3, 1
	pitch_bend -40
	note Gn2, 1
	note Cn3, 1
	volume 80
	pitch_bend -48
	note Gn2, 1
	note Cn3, 1
	volume 40
	pitch_bend -56
	note Gn2, 1
	note Cn3, 1
	pitch_bend -64
	end_track

sound_effect_275_track_2: @ Channel 11
	instrument 195
	volume 120
	note Bn3, 4
	volume 60
	note Bn3, 4
	volume 30
	note Bn3, 4
	end_track

	sequence dSoundEffect276, 10, 11 @ 081BBB60
	track_offset sound_effect_276_track_1
	track_offset sound_effect_276_track_2

sound_effect_276_track_1: @ Channel 10
	instrument 197
	volume 160
	bend_range 48
	pitch_bend 0
	note Gn2, 1
	note Cn3, 1
	pitch_bend -8
	note Gn2, 1
	note Cn3, 1
	pitch_bend -16
	note Gn2, 1
	note Cn3, 1
	pitch_bend -24
	note Gn2, 1
	note Cn3, 1
	rest 1
	pitch_bend 32
	note Gn2, 1
	note Cn3, 1
	pitch_bend 24
	note Gn2, 1
	note Cn3, 1
	pitch_bend 16
	note Gn2, 1
	note Cn3, 1
	pitch_bend 8
	note Gn2, 1
	note Cn3, 1
	volume 80
	pitch_bend 0
	note Gn2, 1
	note Cn3, 1
	pitch_bend -8
	note Gn2, 1
	note Cn3, 1
	pitch_bend -16
	volume 40
	note Gn2, 1
	note Cn3, 1
	pitch_bend -24
	note Gn2, 1
	note Cn3, 1
	pitch_bend -32
	end_track

sound_effect_276_track_2: @ Channel 11
	instrument 195
	volume 80
	note Bn3, 4
	volume 60
	note Bn3, 4
	rest 1
	volume 40
	note En4, 8
	volume 60
	note En4, 4
	volume 20
	note En4, 4
	end_track

	sequence dSoundEffect277, 10 @ 081BBBD8
	track_offset sound_effect_277_track_1

sound_effect_277_track_1: @ Channel 10
	instrument 198
	bend_range 48
	volume 80
	note An4, 3
	rest 3
	pitch_bend 0
	tie An6, 4
	pitch_bend -8
	tie An6, 4
	pitch_bend -16
	tie An6, 2
	pitch_bend -24
	note An6, 2
	volume 40
	pitch_bend -32
	tie An6, 2
	pitch_bend -40
	note An6, 2
	volume 20
	pitch_bend -48
	tie An6, 1
	pitch_bend -56
	note An6, 1
	pitch_bend -64
	end_track

	sequence dSoundEffect278, 10, 11 @ 081BBC14
	track_offset sound_effect_278_track_1
	track_offset sound_effect_278_track_2

sound_effect_278_track_1: @ Channel 10
	instrument 197
	volume 80
	bend_range 48
	pitch_bend 0
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	pitch_bend 8
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	pitch_bend 16
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	pitch_bend 24
	volume 40
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	pitch_bend 32
	volume 20
	note Dn4, 2
	note Ds4, 2
	note En4, 2
	note Fn4, 2
	note Fs4, 2
	note Gn4, 2
	end_track

sound_effect_278_track_2: @ Channel 11
	instrument 195
	volume 60
	note Dn6, 8
	rest 4
	note Gn7, 24
	volume 40
	note Gn7, 8
	volume 20
	note Gn7, 8
	end_track

	sequence dSoundEffect279, 10, 11 @ 081BBC98
	track_offset sound_effect_279_track_1
	track_offset sound_effect_279_track_2

sound_effect_279_track_1: @ Channel 10
	instrument 198
	bend_range 48
	volume 40
	pitch_bend 0
	tie An2, 2
	pitch_bend -8
	tie An2, 2
	pitch_bend -16
	tie An2, 2
	pitch_bend -24
	note An2, 2
	volume 40
	pitch_bend -32
	tie An2, 2
	pitch_bend -40
	note An2, 2
	volume 20
	pitch_bend -48
	tie An2, 2
	pitch_bend -56
	note An2, 2
	pitch_bend -64
	rest 8
	pitch_bend 0
	tie Gn2, 2
	pitch_bend -8
	tie Gn2, 2
	pitch_bend -16
	tie Gn2, 2
	pitch_bend -24
	note Gn2, 2
	volume 40
	pitch_bend -32
	tie Gn2, 2
	pitch_bend -40
	note Gn2, 2
	volume 20
	pitch_bend -48
	tie Gn2, 2
	pitch_bend -56
	note Gn2, 2
	pitch_bend -64
	rest 8
	jump sound_effect_279_track_1
	end_track

sound_effect_279_track_2: @ Channel 11
	instrument 195
	volume 60
	note Cn4, 8
	note An3, 8
	volume 10
	note An3, 4
	rest 28
	jump sound_effect_279_track_2
	end_track

	sequence dSoundEffect280, 10, 11 @ 081BBD14
	track_offset sound_effect_280_track_1
	track_offset sound_effect_280_track_2

sound_effect_280_track_1: @ Channel 10
	instrument 198
	volume 60
	rest 8
	note An7, 2
	note An8, 2
	volume 20
	note An7, 2
	note An8, 2
	end_track

sound_effect_280_track_2: @ Channel 11
	instrument 195
	volume 80
	note Fn4, 4
	note An4, 4
	end_track

	sequence dSoundEffect281, 10 @ 081BBD34
	track_offset sound_effect_281_track_1

sound_effect_281_track_1: @ Channel 10
	instrument 3
	volume 200
	note Fn3, 2
	note Bn3, 2
	note En4, 2
	note An4, 2
	volume 100
	note Fn3, 2
	note Bn3, 2
	note En4, 2
	note An4, 2
	volume 40
	note Fn3, 2
	note Bn3, 2
	note En4, 2
	note An4, 2
	end_track

	sequence dSoundEffect282, 10, 11 @ 081BBD5C
	track_offset sound_effect_282_track_1
	track_offset sound_effect_282_track_2

sound_effect_282_track_1: @ Channel 10
	instrument 198
	volume 60
	note En6, 1
	note An6, 1
	rest 8
	note Gn5, 1
	note Cn6, 1
	rest 4
	note Dn5, 1
	note Gn4, 1
	rest 4
	jump sound_effect_282_track_1
	end_track

sound_effect_282_track_2: @ Channel 11
	instrument 195
	volume 40
	note An3, 2
	rest 8
	note An5, 2
	rest 4
	note An4, 2
	rest 4
	jump sound_effect_282_track_2
	end_track

	sequence dSoundEffect283, 11 @ 081BBD90
	track_offset sound_effect_283_track_1

sound_effect_283_track_1: @ Channel 11
	instrument 195
	volume 60
	note An3, 4
	note Dn3, 4
	rest 8
	note Bn3, 4
	note En4, 4
	rest 4
	jump sound_effect_283_track_1
	end_track

	sequence dSoundEffect284, 10 @ 081BBDA8
	track_offset sound_effect_284_track_1

sound_effect_284_track_1: @ Channel 10
	instrument 197
	volume 60
	bend_range 48
	pitch_bend 0
	tie En7, 1
	pitch_bend 8
	tie En7, 1
	pitch_bend 16
	tie En7, 1
	pitch_bend 24
	note En7, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	tie Cn7, 1
	pitch_bend 8
	tie Cn7, 1
	pitch_bend 16
	tie Cn7, 1
	pitch_bend 24
	note Cn7, 1
	pitch_bend 32
	rest 4
	jump sound_effect_284_track_1
	end_track

	sequence dSoundEffect285, 10 @ 081BBDE4
	track_offset sound_effect_285_track_1

sound_effect_285_track_1: @ Channel 10
	instrument 198
	volume 60
	bend_range 48
	pitch_bend 0
	tie Dn6, 2
	pitch_bend 8
	tie Dn6, 2
	pitch_bend 16
	tie Dn6, 1
	pitch_bend 24
	tie Dn6, 1
	pitch_bend 32
	tie Dn6, 1
	pitch_bend 40
	note Dn6, 1
	pitch_bend 48
	pitch_bend 0
	tie Cn6, 2
	pitch_bend 8
	tie Cn6, 2
	pitch_bend 16
	tie Cn6, 1
	pitch_bend 24
	tie Cn6, 1
	pitch_bend 32
	tie Cn6, 1
	pitch_bend 40
	note Cn6, 1
	pitch_bend 48
	rest 4
	volume 40
	pitch_bend 0
	tie Bn5, 2
	pitch_bend 8
	tie Bn5, 2
	pitch_bend 16
	tie Bn5, 1
	pitch_bend 24
	tie Bn5, 1
	pitch_bend 32
	tie Bn5, 1
	pitch_bend 40
	note Bn5, 1
	pitch_bend 48
	rest 4
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 4
	volume 20
	pitch_bend 0
	tie Gn5, 2
	pitch_bend 8
	tie Gn5, 2
	pitch_bend 16
	tie Gn5, 1
	pitch_bend 24
	tie Gn5, 1
	pitch_bend 32
	tie Gn5, 1
	pitch_bend 40
	note Gn5, 1
	pitch_bend 48
	rest 4
	pitch_bend 0
	tie Fn5, 2
	pitch_bend 8
	tie Fn5, 2
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 24
	tie Fn5, 1
	pitch_bend 32
	tie Fn5, 1
	pitch_bend 40
	note Fn5, 1
	pitch_bend 48
	rest 4
	end_track

	sequence dSoundEffect286, 10 @ 081BBEB8
	track_offset sound_effect_286_track_1

sound_effect_286_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 48
	pitch_bend 0
	tie Fn5, 2
	pitch_bend 8
	tie Fn5, 2
	pitch_bend 16
	tie Fn5, 1
	pitch_bend 24
	tie Fn5, 1
	pitch_bend 32
	tie Fn5, 1
	pitch_bend 40
	note Fn5, 1
	pitch_bend 48
	rest 4
	pitch_bend 0
	tie Gn5, 2
	pitch_bend 8
	tie Gn5, 2
	pitch_bend 16
	tie Gn5, 1
	pitch_bend 24
	tie Gn5, 1
	pitch_bend 32
	tie Gn5, 1
	pitch_bend 40
	note Gn5, 1
	pitch_bend 48
	rest 4
	volume 40
	pitch_bend 0
	tie An5, 2
	pitch_bend 8
	tie An5, 2
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	note An5, 1
	pitch_bend 48
	rest 4
	pitch_bend 0
	tie Bn5, 2
	pitch_bend 8
	tie Bn5, 2
	pitch_bend 16
	tie Bn5, 1
	pitch_bend 24
	tie Bn5, 1
	pitch_bend 32
	tie Bn5, 1
	pitch_bend 40
	note Bn5, 1
	pitch_bend 48
	rest 4
	volume 20
	pitch_bend 0
	tie Cn6, 2
	pitch_bend 8
	tie Cn6, 2
	pitch_bend 16
	tie Cn6, 1
	pitch_bend 24
	tie Cn6, 1
	pitch_bend 32
	tie Cn6, 1
	pitch_bend 40
	note Cn6, 1
	pitch_bend 48
	rest 4
	pitch_bend 0
	tie Dn6, 2
	pitch_bend 8
	tie Dn6, 2
	pitch_bend 16
	tie Dn6, 1
	pitch_bend 24
	tie Dn6, 1
	pitch_bend 32
	tie Dn6, 1
	pitch_bend 40
	note Dn6, 1
	pitch_bend 48
	end_track

	sequence dSoundEffect287, 10 @ 081BBF8C
	track_offset sound_effect_287_track_1

sound_effect_287_track_1: @ Channel 10
	instrument 3
	bend_range 64
	volume 100
	pitch_bend 32
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	note Cs4, 1
	note Cn4, 1
	note Bn3, 1
	note As3, 1
	note An3, 1
	pitch_bend 24
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	note Cs4, 1
	note Cn4, 1
	note Bn3, 1
	note As3, 1
	note An3, 1
	volume 80
	pitch_bend 16
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	note Cs4, 1
	note Cn4, 1
	note Bn3, 1
	note As3, 1
	note An3, 1
	volume 60
	pitch_bend 8
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	note Cs4, 1
	note Cn4, 1
	note Bn3, 1
	note As3, 1
	note An3, 1
	pitch_bend 0
	note En4, 1
	note Ds4, 1
	note Dn4, 1
	note Cs4, 1
	note Cn4, 1
	note Bn3, 1
	note As3, 1
	note An3, 1
	end_track

sound_effect_287_track_2: @ Unused
	instrument 195
	volume 80
	end_track

	sequence dSoundEffect288, 10 @ 081BBFFC
	track_offset sound_effect_288_track_1

sound_effect_288_track_1: @ Channel 10
	instrument 3
	bend_range 64
	volume 100
	pitch_bend 0
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	pitch_bend 8
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	volume 80
	pitch_bend 16
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	volume 60
	pitch_bend 24
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	volume 40
	pitch_bend 32
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	end_track

sound_effect_288_track_2: @ Unused
	instrument 195
	volume 80
	end_track

	sequence dSoundEffect289, 11 @ 081BC06C
	track_offset sound_effect_289_track_1

sound_effect_289_track_1: @ Channel 11
	instrument 195
	volume 60
	note An5, 2
	volume 100
	note Bn5, 2
	note Dn4, 2
	note En6, 2
	rest 4
	note En6, 2
	volume 40
	note En6, 2
	end_track

	sequence dSoundEffect290, 10, 11 @ 081BC088
	track_offset sound_effect_290_track_1
	track_offset sound_effect_290_track_2

sound_effect_290_track_1: @ Channel 10
	instrument 198
	volume 160
	note Dn2, 4
	note Gn2, 4
	rest 1
	note Bn1, 4
	note En2, 4
	rest 16
	volume 60
	note Cn8, 3
	volume 20
	note Cn8, 3
	end_track

sound_effect_290_track_2: @ Channel 11
	instrument 195
	rest 9
	volume 80
	note Bn3, 8
	note En4, 8
	note Bn3, 8
	volume 40
	note Bn3, 2
	volume 20
	note Bn3, 2
	end_track

	sequence dSoundEffect291, 10 @ 081BC0BC
	track_offset sound_effect_291_track_1

sound_effect_291_track_1: @ Channel 10
	instrument 198
	volume 40
	note Dn6, 2
	rest 6
	note An5, 2
	rest 3
	note Dn6, 2
	rest 6
	note An5, 2
	rest 3
	note En5, 2
	rest 6
	note An5, 2
	rest 3
	note En5, 2
	rest 6
	jump sound_effect_291_track_1
	end_track

	sequence dSoundEffect292, 10, 11 @ 081BC0E4
	track_offset sound_effect_292_track_1
	track_offset sound_effect_292_track_2

sound_effect_292_track_1: @ Channel 10
	instrument 198
	volume 40
	note Dn6, 2
	rest 6
	note An5, 2
	rest 19
	note Dn6, 2
	rest 6
	note An5, 2
	rest 3
	note En5, 2
	rest 22
	note An5, 2
	rest 3
	note En5, 2
	rest 14
	jump sound_effect_292_track_1
	end_track

sound_effect_292_track_2: @ Channel 11
	instrument 195
	volume 80
	rest 13
	note Bn3, 16
	rest 21
	note Bn3, 16
	rest 13
	note Bn3, 8
	jump sound_effect_292_track_2
	end_track

	sequence dSoundEffect293, 11 @ 081BC124
	track_offset sound_effect_293_track_1

sound_effect_293_track_1: @ Channel 11
	instrument 195
	volume 80
	note An5, 4
	volume 120
	note Bn5, 4
	note Dn4, 4
	volume 40
	note Dn4, 2
	end_track

	sequence dSoundEffect294, 10, 11 @ 081BC13C
	track_offset sound_effect_294_track_1
	track_offset sound_effect_294_track_2

sound_effect_294_track_1: @ Channel 10
	instrument 197
	bend_range 64
	volume 80
	pitch_bend 0
	tie An6, 1
	pitch_bend 8
	tie An6, 1
	pitch_bend 16
	note An6, 1
	pitch_bend 24
	rest 16
	pitch_bend 0
	tie An6, 1
	pitch_bend -8
	tie An6, 1
	pitch_bend -16
	note An6, 1
	pitch_bend -24
	rest 24
	jump sound_effect_294_track_1
	end_track

sound_effect_294_track_2: @ Channel 11
	instrument 195
	volume 80
	note Fn5, 2
	note Cn5, 2
	rest 8
	note Dn6, 2
	rest 16
	note Gn5, 2
	rest 2
	note Dn5, 2
	rest 8
	jump sound_effect_294_track_2
	end_track

	sequence dSoundEffect295, 10, 11 @ 081BC18C
	track_offset sound_effect_295_track_1
	track_offset sound_effect_295_track_2

sound_effect_295_track_1: @ Channel 10
	instrument 198
	volume 60
	bend_range 48
	pitch_bend 0
	tie En6, 1
	pitch_bend 8
	tie En6, 1
	pitch_bend 16
	tie En6, 1
	pitch_bend 24
	tie En6, 1
	pitch_bend 32
	tie En6, 1
	pitch_bend 40
	tie En6, 1
	pitch_bend 48
	tie En6, 1
	pitch_bend 56
	tie En6, 1
	pitch_bend 64
	note En6, 24
	volume 40
	note En6, 12
	volume 20
	note En6, 12
	end_track

sound_effect_295_track_2: @ Channel 11
	rest 24
	instrument 195
	volume 20
	note Bn5, 3
	volume 40
	note An5, 3
	volume 60
	note Gn5, 3
	volume 80
	note Fn5, 3
	volume 100
	note En5, 3
	volume 120
	note Dn5, 3
	volume 140
	note Cn5, 3
	volume 160
	note Bn4, 3
	volume 180
	note An4, 3
	note Gn4, 3
	note Fn4, 3
	volume 120
	note An4, 4
	note An3, 8
	volume 80
	note An5, 16
	volume 40
	note An5, 8
	volume 20
	note An5, 8
	volume 10
	note An5, 8
	end_track

	sequence dSoundEffect296, 10 @ 081BC210
	track_offset sound_effect_296_track_1

sound_effect_296_track_1: @ Channel 10
	instrument 198
	bend_range 24
	volume 80
	pitch_bend 0
	tie Gn5, 1
	pitch_bend 8
	tie Gn5, 1
	pitch_bend 16
	tie Gn5, 1
	pitch_bend 24
	tie Gn5, 1
	pitch_bend 32
	tie Gn5, 1
	pitch_bend 40
	note Gn5, 1
	pitch_bend 48
	volume 20
	tie Gn5, 1
	pitch_bend 56
	note Gn5, 1
	pitch_bend 64
	end_track

	sequence dSoundEffect297, 11 @ 081BC248
	track_offset sound_effect_297_track_1

sound_effect_297_track_1: @ Channel 11
	instrument 195
	volume 80
	note Gn3, 8
	rest 2
	note Gn3, 8
	rest 4
	note Gn3, 16
	rest 2
	note Gn3, 8
	rest 4
	note Gn3, 16
	rest 2
	jump sound_effect_297_track_1
	end_track

	sequence dSoundEffect298, 10, 11 @ 081BC268
	track_offset sound_effect_298_track_1
	track_offset sound_effect_298_track_2

sound_effect_298_track_1: @ Channel 10
	instrument 197
	volume 20
	note Dn7, 2
	rest 8
	note An7, 2
	rest 4
	note Bn6, 2
	rest 16
	note Gn7, 2
	rest 2
	note En7, 2
	jump sound_effect_298_track_1
	end_track

sound_effect_298_track_2: @ Channel 11
	instrument 195
	volume 80
	note Gn3, 8
	rest 2
	note Gn3, 8
	rest 4
	note Gn3, 16
	rest 2
	note Gn3, 8
	rest 4
	note Gn3, 16
	rest 2
	jump sound_effect_298_track_2
	end_track

	sequence dSoundEffect299, 10, 11 @ 081BC2A4
	track_offset sound_effect_299_track_1
	track_offset sound_effect_299_track_2

sound_effect_299_track_1: @ Channel 10
	rest 12
	instrument 198
	volume 120
	bend_range 48
	pitch_bend 0
	tie Gn2, 2
	pitch_bend -8
	tie Gn2, 2
	pitch_bend -16
	tie Gn2, 2
	pitch_bend -24
	tie Gn2, 2
	pitch_bend -32
	tie Gn2, 2
	pitch_bend -40
	tie Gn2, 2
	pitch_bend -48
	tie Gn2, 2
	pitch_bend -56
	note Gn2, 2
	pitch_bend -64
	end_track

sound_effect_299_track_2: @ Channel 11
	instrument 195
	volume 100
	note Gn3, 4
	rest 2
	note Bn3, 4
	rest 2
	note Gn3, 8
	volume 40
	note Gn3, 8
	volume 20
	note Gn3, 8
	end_track

	sequence dSoundEffect233, 0 @ 081BC2F4
	track_offset sound_effect_233_track_1

sound_effect_233_track_1: @ Channel 0
	instrument 169
	volume 240
	note Cn4, 96
	end_track

	sequence dSoundEffect243, 0 @ 081BC300
	track_offset sound_effect_243_track_1

sound_effect_243_track_1: @ Channel 0
	instrument 181
	volume 250
	note Cn4, 181
	end_track

	sequence dSoundEffect242, 0 @ 081BC30C
	track_offset sound_effect_242_track_1

sound_effect_242_track_1: @ Channel 0
	instrument 180
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect251, 1 @ 081BC318
	track_offset sound_effect_251_track_1

sound_effect_251_track_1: @ Channel 1
	instrument 124
	volume 240
	note Cn4, 160
	end_track

	sequence dSoundEffect255, 1 @ 081BC324
	track_offset sound_effect_255_track_1

sound_effect_255_track_1: @ Channel 1
	instrument 126
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect259, 1 @ 081BC330
	track_offset sound_effect_259_track_1

sound_effect_259_track_1: @ Channel 1
	instrument 125
	volume 250
	note Cn4, 120
	end_track

	.include "asm/sound/song_27.inc"
	.include "asm/sound/song_28.inc"
	.include "asm/sound/song_29.inc"
	.include "asm/sound/song_30.inc"
	.include "asm/sound/song_31.inc"
	.include "asm/sound/song_32.inc"
	.include "asm/sound/song_33.inc"
	.include "asm/sound/song_34.inc"
	.include "asm/sound/song_35.inc"
	.include "asm/sound/song_36.inc"
	.include "asm/sound/song_37.inc"
	.include "asm/sound/song_38.inc"
	.include "asm/sound/song_39.inc"
	.include "asm/sound/song_40.inc"
	.include "asm/sound/song_41.inc"
	.include "asm/sound/song_42.inc"
	.include "asm/sound/song_43.inc"
	.include "asm/sound/song_44.inc"
	.include "asm/sound/song_46.inc"
	.include "asm/sound/song_45.inc"
	.include "asm/sound/song_47.inc"
	.include "asm/sound/song_48.inc"
	.include "asm/sound/song_49.inc"

	sequence dSoundEffect300, 10 @ 081D8CA4
	track_offset sound_effect_300_track_1

sound_effect_300_track_1: @ Channel 10
	instrument 3
	bend_range 48
	volume 180
	pitch_bend 0
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend -24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 60
	pitch_bend -40
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -48
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 30
	pitch_bend -56
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -74
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	jump sound_effect_300_track_1
	end_track

	sequence dSoundEffect301, 10 @ 081D8D24
	track_offset sound_effect_301_track_1

sound_effect_301_track_1: @ Channel 10
	tempo 150
	instrument 198
	volume 20
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	volume 50
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	volume 20
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	volume 10
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	note Gn6, 1
	note Gs6, 1
	jump sound_effect_301_track_1
	end_track

	sequence dSoundEffect302, 10 @ 081D8DB8
	track_offset sound_effect_302_track_1

sound_effect_302_track_1: @ Channel 10
	tempo 180
	instrument 198
	volume 20
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	volume 50
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	volume 20
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	volume 10
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	note Gn6, 1
	note Gs6, 1
	jump sound_effect_302_track_1
	end_track

	sequence dSoundEffect303, 10 @ 081D8E4C
	track_offset sound_effect_303_track_1

sound_effect_303_track_1: @ Channel 10
	tempo 210
	instrument 198
	volume 20
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	volume 50
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	volume 20
	note Ds5, 1
	note En5, 1
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	volume 10
	note Fn5, 1
	note Fs5, 1
	note Gn5, 1
	note Gs5, 1
	note An5, 1
	note As5, 1
	note Bn5, 1
	note Cn6, 1
	note Cs6, 1
	note Dn6, 1
	note Ds6, 1
	note En6, 1
	note Fn6, 1
	note Fs6, 1
	note Gn6, 1
	note Gs6, 1
	jump sound_effect_303_track_1
	end_track

	sequence dSoundEffect313, 0 @ 081D8EE0
	track_offset sound_effect_313_track_1

sound_effect_313_track_1: @ Channel 0
	volume 220
	instrument 121
	tie Cn4, 120
	jump sound_effect_313_track_1
	end_track

	sequence dSoundEffect314, 0 @ 081D8EF0
	track_offset sound_effect_314_track_1

sound_effect_314_track_1: @ Channel 0
	volume 255
	instrument 120
	note Cn4, 120
	end_track

	sequence dSoundEffect315, 0 @ 081D8EFC
	track_offset sound_effect_315_track_1

sound_effect_315_track_1: @ Channel 0
	volume 220
	instrument 119
	note Cn4, 120
	end_track

	sequence dSoundEffect316, 0 @ 081D8F08
	track_offset sound_effect_316_track_1

sound_effect_316_track_1: @ Channel 0
	volume 220
	instrument 118
	note Cn4, 120
	end_track

	sequence dSoundEffect317, 0 @ 081D8F14
	track_offset sound_effect_317_track_1

sound_effect_317_track_1: @ Channel 0
	volume 220
	instrument 117
	note Cn4, 120
	end_track

	sequence dSoundEffect318, 1 @ 081D8F20
	track_offset sound_effect_318_track_1

sound_effect_318_track_1: @ Channel 1
	volume 220
	instrument 116
	tie Cn4, 120
	jump sound_effect_318_track_1
	end_track

	sequence dSoundEffect319, 1 @ 081D8F30
	track_offset sound_effect_319_track_1

sound_effect_319_track_1: @ Channel 1
	volume 220
	instrument 115
	note Cn4, 120
	end_track

	sequence dSoundEffect320, 1 @ 081D8F3C
	track_offset sound_effect_320_track_1

sound_effect_320_track_1: @ Channel 1
	volume 220
	instrument 114
	note Cn4, 120
	end_track

	sequence dSoundEffect321, 1 @ 081D8F48
	track_offset sound_effect_321_track_1

sound_effect_321_track_1: @ Channel 1
	volume 220
	instrument 113
	note Cn4, 120
	end_track

	sequence dSoundEffect322, 1 @ 081D8F54
	track_offset sound_effect_322_track_1

sound_effect_322_track_1: @ Channel 1
	tempo 80
	volume 220
	instrument 137
	bend_range 40
	pitch_bend -16
	tie Cn4, 2
	volume 50
	pitch_bend -15
	tie Cn4, 2
	volume 60
	pitch_bend -14
	tie Cn4, 2
	volume 70
	pitch_bend -13
	tie Cn4, 2
	volume 80
	pitch_bend -12
	tie Cn4, 2
	volume 90
	pitch_bend -11
	tie Cn4, 2
	volume 100
	pitch_bend -10
	tie Cn4, 2
	volume 110
	pitch_bend -9
	tie Cn4, 2
	volume 120
	pitch_bend -8
	tie Cn4, 2
	volume 130
	pitch_bend -7
	tie Cn4, 2
	volume 140
	pitch_bend -6
	tie Cn4, 2
	volume 150
	pitch_bend -5
	tie Cn4, 2
	volume 160
	pitch_bend -4
	tie Cn4, 2
	volume 170
	pitch_bend -3
	tie Cn4, 2
	volume 180
	pitch_bend -2
	tie Cn4, 2
	volume 190
	pitch_bend -1
	tie Cn4, 2
	volume 200
	pitch_bend 0
	volume 210
sound_effect_322_track_1_loop:
	tie Cn4, 120
	jump sound_effect_322_track_1_loop
	end_track

	sequence dSoundEffect306, 11 @ 081D8FDC
	track_offset sound_effect_306_track_1

sound_effect_306_track_1: @ Channel 11
	tempo 80
	instrument 198
	volume 250
	note Gn3, 8
	note Gs3, 8
	note An3, 6
	note As3, 6
	note Bn3, 6
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
sound_effect_306_track_1_loop:
	volume 180
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
	volume 120
	note Cn4, 4
	note Cs4, 4
	note Dn4, 4
	note Ds4, 4
	note En4, 4
	note Fn4, 4
	volume 60
	note Fn4, 4
	volume 20
	note Fn4, 4
	jump sound_effect_306_track_1_loop
	end_track

	sequence dSoundEffect307, 10 @ 081D9020
	track_offset sound_effect_307_track_1

sound_effect_307_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 20
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	note An5, 1
	rest 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 56
	tie An5, 1
	pitch_bend 0
	tie An5, 1
	pitch_bend 8
	tie An5, 1
	pitch_bend 16
	tie An5, 1
	pitch_bend 24
	tie An5, 1
	pitch_bend 32
	tie An5, 1
	pitch_bend 40
	tie An5, 1
	pitch_bend 48
	tie An5, 1
	pitch_bend 56
	note An5, 1
	pitch_bend 64
	end_track

	sequence dSoundEffect308, 10 @ 081D9094
	track_offset sound_effect_308_track_1

sound_effect_308_track_1: @ Channel 10
	instrument 198
	volume 80
	bend_range 20
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	note An4, 1
	rest 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	tie An4, 1
	pitch_bend 0
	tie An4, 1
	pitch_bend 8
	tie An4, 1
	pitch_bend 16
	tie An4, 1
	pitch_bend 24
	tie An4, 1
	pitch_bend 32
	tie An4, 1
	pitch_bend 40
	tie An4, 1
	pitch_bend 48
	tie An4, 1
	pitch_bend 56
	note An4, 1
	pitch_bend 0
	end_track

	sequence dSoundEffect309, 10 @ 081D9108
	track_offset sound_effect_309_track_1

sound_effect_309_track_1: @ Channel 10
	instrument 198
	volume 120
	note En4, 2
	note En5, 2
	note An5, 2
	note Dn4, 2
	rest 4
	note Dn4, 2
	note Gn3, 2
	rest 8
	note An3, 2
	note An5, 2
	rest 4
	note An6, 2
	note En5, 2
	note En4, 2
	note Cn5, 2
	note Bn4, 2
	end_track

	sequence dSoundEffect310, 10 @ 081D9134
	track_offset sound_effect_310_track_1

sound_effect_310_track_1: @ Channel 10
	instrument 3
	volume 160
	bend_range 24
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	tie Cn3, 1
	pitch_bend 32
	tie Cn3, 1
	pitch_bend 40
	tie Cn3, 1
	pitch_bend 48
	tie Cn3, 1
	pitch_bend 56
	tie Cn3, 1
	pitch_bend 72
	note Cn3, 1
	pitch_bend 80
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	tie Cn3, 1
	pitch_bend 32
	tie Cn3, 1
	pitch_bend 40
	tie Cn3, 1
	pitch_bend 48
	tie Cn3, 1
	pitch_bend 56
	tie Cn3, 1
	pitch_bend 72
	note Cn3, 1
	pitch_bend 80
	pitch_bend 0
	rest 2
	pitch_bend 0
	tie An2, 1
	pitch_bend 8
	tie An2, 1
	pitch_bend 16
	tie An2, 1
	pitch_bend 24
	note An2, 1
	pitch_bend 32
	pitch_bend 0
	end_track

	sequence dSoundEffect304, 10 @ 081D91D4
	track_offset sound_effect_304_track_1

sound_effect_304_track_1: @ Channel 10
	instrument 3
	volume 160
	bend_range 48
	pitch_bend 0
	tie Gn3, 4
	pitch_bend 8
	tie Gn3, 2
	pitch_bend 16
	tie Gn3, 2
	pitch_bend 24
	tie Gn3, 1
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	note Gn3, 1
	volume 40
	pitch_bend 32
	tie Gn3, 1
	pitch_bend 40
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 64
	tie Gn3, 1
	pitch_bend 56
	tie Gn3, 1
	pitch_bend 48
	tie Gn3, 1
	pitch_bend 40
	note Gn3, 1
	end_track

	sequence dSoundEffect305, 10, 11 @ 081D926C
	track_offset sound_effect_305_track_1
	track_offset sound_effect_305_track_2

sound_effect_305_track_1: @ Channel 10
	instrument 198
	volume 120
	bend_range 48
	pitch_bend 0
	note Dn3, 1
	pitch_bend 8
	note Dn3, 1
	pitch_bend 16
	note Dn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note En3, 1
	pitch_bend 8
	note En3, 1
	pitch_bend 16
	note En3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Gn3, 1
	pitch_bend 8
	note Gn3, 1
	pitch_bend 16
	note Gn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note En3, 1
	pitch_bend 8
	note En3, 1
	pitch_bend 16
	note En3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Gn3, 1
	pitch_bend 8
	note Gn3, 1
	pitch_bend 16
	note Gn3, 1
	pitch_bend 32
	volume 100
	rest 8
	pitch_bend 0
	note Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 16
	note Bn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Dn4, 1
	pitch_bend 8
	note Dn4, 1
	pitch_bend 16
	note Dn4, 1
	pitch_bend 32
	volume 60
	rest 8
	pitch_bend 0
	note Fn4, 1
	pitch_bend 8
	note Fn4, 1
	pitch_bend 16
	note Fn4, 1
	pitch_bend 32
	volume 40
	rest 8
	pitch_bend 0
	note Bn3, 1
	pitch_bend 8
	note Bn3, 1
	pitch_bend 16
	note Bn3, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Dn4, 1
	pitch_bend 8
	note Dn4, 1
	pitch_bend 16
	note Dn4, 1
	pitch_bend 32
	volume 20
	rest 8
	pitch_bend 0
	note Fn4, 1
	pitch_bend 8
	note Fn4, 1
	pitch_bend 16
	note Fn4, 1
	pitch_bend 32
	volume 10
	rest 8
	pitch_bend 0
	note An4, 1
	pitch_bend 8
	note An4, 1
	pitch_bend 16
	note An4, 1
	pitch_bend 32
	rest 8
	pitch_bend 0
	note Bn4, 1
	pitch_bend 8
	note Bn4, 1
	pitch_bend 16
	note Bn4, 1
	pitch_bend 32
	end_track

sound_effect_305_track_2: @ Channel 11
	instrument 195
	volume 20
	note Cn5, 12
	volume 40
	note Cn5, 12
	volume 60
	note Cn5, 48
	volume 40
	note Cn5, 24
	volume 20
	note Cn5, 24
	volume 10
	note Cn5, 16
	end_track

	sequence dSoundEffect311, 11 @ 081D936C
	track_offset sound_effect_311_track_1

sound_effect_311_track_1: @ Channel 11
	instrument 195
	volume 120
	note Gn3, 4
	rest 2
	note Gn4, 2
	note Dn4, 2
	rest 2
	volume 20
	note Gn3, 2
	rest 2
	note Gn3, 2
	rest 24
	volume 100
	note Fn3, 4
	rest 2
	note Fn4, 2
	note Cn4, 2
	rest 2
	volume 20
	note Fn3, 2
	rest 2
	note Fn3, 2
	rest 24
	jump sound_effect_311_track_1
	end_track

	sequence dSoundEffect312, 11 @ 081D93A4
	track_offset sound_effect_312_track_1

sound_effect_312_track_1: @ Channel 11
	instrument 195
	volume 120
	note Gn3, 4
	rest 2
	note Gn4, 2
	note Dn4, 2
	rest 2
	volume 20
	note Gn3, 2
	rest 2
	note Gn3, 2
	end_track

	.include "asm/sound/song_50.inc"

	sequence dSoundEffect323, 0 @ 081D9C1C
	track_offset sound_effect_323_track_1

sound_effect_323_track_1: @ Channel 0
	@ Bar 1
	volume 220
	instrument 112
	tie Cn4, 160
	volume 180
	tie Cn4, 48
	@ Bar 2
	volume 140
	tie Cn4, 48
	volume 100
	tie Cn4, 48
	volume 80
	tie Cn4, 48
	volume 40
	tie Cn4, 48
	@ Bar 3
	volume 20
	tie Cn4, 48
	volume 10
	note Cn4, 48
	end_track

	sequence dSoundEffect324, 1 @ 081D9C4C
	track_offset sound_effect_324_track_1

sound_effect_324_track_1: @ Channel 1
	@ Bar 1
	volume 250
	instrument 108
	note En4, 96
	note En4, 96
	@ Bar 2
	note En4, 96
	note En4, 96
	jump sound_effect_324_track_1
	end_track

	sequence dSoundEffect325, 1 @ 081D9C60
	track_offset sound_effect_325_track_1

sound_effect_325_track_1: @ Channel 1
	@ Bar 1
	volume 180
	instrument 108
	note En5, 48
	note En5, 48
	note En5, 48
	note En5, 48
	jump sound_effect_325_track_1
	end_track

	sequence dSoundEffect326, 1 @ 081D9C74
	track_offset sound_effect_326_track_1

sound_effect_326_track_1: @ Channel 1
	volume 140
	instrument 108
	note An5, 24
	note An5, 24
	note An5, 24
	note An5, 24
	jump sound_effect_326_track_1
	end_track

	sequence dSoundEffect327, 0 @ 081D9C88
	track_offset sound_effect_327_track_1

sound_effect_327_track_1: @ Channel 0
	instrument 78
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect328, 0 @ 081D9C94
	track_offset sound_effect_328_track_1

sound_effect_328_track_1: @ Channel 0
	instrument 79
	volume 250
	note Cn4, 96
	end_track

	sequence dSoundEffect329, 0 @ 081D9CA0
	track_offset sound_effect_329_track_1

sound_effect_329_track_1: @ Channel 0
	instrument 80
	volume 250
	note Cn4, 48
	end_track

	sequence dSoundEffect330, 0 @ 081D9CAC
	track_offset sound_effect_330_track_1

sound_effect_330_track_1: @ Channel 0
	instrument 81
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect331, 1 @ 081D9CB8
	track_offset sound_effect_331_track_1

sound_effect_331_track_1: @ Channel 1
	instrument 74
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect332, 1 @ 081D9CC4
	track_offset sound_effect_332_track_1

sound_effect_332_track_1: @ Channel 1
	instrument 75
	volume 250
	note Cn4, 86
	end_track

	sequence dSoundEffect333, 1 @ 081D9CD0
	track_offset sound_effect_333_track_1

sound_effect_333_track_1: @ Channel 1
	instrument 76
	volume 250
	note Cn4, 96
	end_track

	sequence dSoundEffect334, 1 @ 081D9CDC
	track_offset sound_effect_334_track_1

sound_effect_334_track_1: @ Channel 1
	rest 4
	instrument 77
	volume 240
	note Cn4, 86
	end_track

	sequence dSoundEffect339, 10, 11 @ 081D9CEC
	track_offset sound_effect_339_track_1
	track_offset sound_effect_339_track_2

sound_effect_339_track_1: @ Channel 10
	instrument 3
	bend_range 48
	volume 160
	pitch_bend 56
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 48
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend 40
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 160
	pitch_bend 40
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend 24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 160
	pitch_bend 24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend 8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 0
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 140
	pitch_bend 8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend 0
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 80
	pitch_bend -8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 120
	pitch_bend -8
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -16
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 60
	pitch_bend -24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 100
	pitch_bend -24
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -32
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	volume 40
	pitch_bend -40
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -48
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	pitch_bend -56
	note Gn4, 1
	note Cn5, 1
	note Fn5, 1
	note Dn5, 1
	note An4, 1
	end_track

sound_effect_339_track_2: @ Channel 11
	instrument 195
	volume 60
	note An3, 8
	note As3, 8
	note Bn3, 8
	note Cn4, 8
	note Cs4, 8
	note Dn4, 8
	note Ds4, 8
	note En4, 8
	note Fn4, 8
	note Fs4, 8
	note Gn4, 8
	note Gs4, 8
	note An4, 4
	note As4, 4
	note Bn4, 4
	note Cn5, 4
	note Cs5, 4
	note Dn5, 4
	note Ds5, 4
	volume 40
	note En5, 4
	note Fn5, 4
	volume 20
	note Fs5, 4
	note Gn5, 4
	volume 10
	note Gs5, 4
	note An5, 4
	end_track

	sequence dSoundEffect340, 10, 11 @ 081D9E78
	track_offset sound_effect_340_track_1
	track_offset sound_effect_340_track_2

sound_effect_340_track_1: @ Channel 10
	instrument 197
	volume 120
	bend_range 240
	pitch_bend 0
	tie Dn2, 2
	pitch_bend 1
	tie Dn2, 2
	pitch_bend 2
	tie Dn2, 2
	pitch_bend 3
	tie Dn2, 2
	pitch_bend 4
	tie Dn2, 2
	pitch_bend 5
	note Dn2, 2
	pitch_bend 6
	note Dn2, 2
	pitch_bend 0
	rest 52
	pitch_bend 0
	tie En2, 2
	pitch_bend 1
	tie En2, 2
	pitch_bend 2
	tie En2, 2
	pitch_bend 3
	tie En2, 2
	pitch_bend 4
	tie En2, 2
	pitch_bend 5
	note En2, 2
	pitch_bend 6
	note En2, 8
	pitch_bend 0
	rest 72
	pitch_bend 0
	tie Dn2, 1
	pitch_bend -1
	tie Dn2, 1
	pitch_bend -2
	tie Dn2, 1
	pitch_bend -3
	tie Dn2, 1
	pitch_bend -4
	tie Dn2, 1
	pitch_bend -5
	note Dn2, 1
	pitch_bend 0
	end_track

sound_effect_340_track_2: @ Channel 11
	@ Bar 1
	instrument 195
	volume 60
	note Gn3, 14
	rest 52
	volume 80
	note Gn3, 20
	rest 72
	note Fn5, 2
	note Fn4, 8
	volume 60
	note En4, 8
	note Dn4, 8
	volume 30
	note Cn4, 8
	@ Bar 2
	note Bn3, 8
	end_track

	sequence dSoundEffect335, 1, 10 @ 081D9F10
	track_offset sound_effect_335_track_2
	track_offset sound_effect_335_track_3

sound_effect_335_track_1: @ Unused
	@ Bar 1
	instrument 210
	volume 220
	rest 32
	note Cn4, 192
	end_track

sound_effect_335_track_2: @ Channel 1
	@ Bar 1
	instrument 124
	volume 220
	rest 64
	note Cn4, 192
	end_track

sound_effect_335_track_3: @ Channel 10
	instrument 197
	instrument 198
	volume 100
	note Fn3, 1
	note Fs3, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	volume 60
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	volume 30
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	volume 10
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	end_track

	sequence dSoundEffect336, 0, 10 @ 081D9FEC
	track_offset sound_effect_336_track_1
	track_offset sound_effect_336_track_3

sound_effect_336_track_1: @ Channel 0
	@ Bar 1
	instrument 209
	volume 220
	rest 64
	note Cn4, 192
	end_track

sound_effect_336_track_2: @ Unused
	@ Bar 1
	instrument 229
	volume 220
	rest 96
	note Cn4, 192
	end_track

sound_effect_336_track_3: @ Channel 10
	instrument 197
	instrument 198
	volume 100
	note Fn3, 1
	note Fs3, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Gn3, 1
	note Gs3, 1
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	volume 60
	note An3, 1
	note As3, 1
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	volume 30
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	volume 10
	note Bn3, 1
	note Cn4, 1
	note Cs4, 1
	note Dn4, 1
	note Ds4, 1
	note En4, 1
	note Fn4, 1
	note Fs4, 1
	note Gn4, 1
	note Gs4, 1
	note An4, 1
	note As4, 1
	note Bn4, 1
	note Cn5, 1
	note Cs5, 1
	note Dn5, 1
	note Ds5, 1
	note En5, 1
	end_track

	sequence dSoundEffect337, 10, 11 @ 081DA0C8
	track_offset sound_effect_337_track_1
	track_offset sound_effect_337_track_2

sound_effect_337_track_1: @ Channel 10
	instrument 198
	volume 40
	bend_range 16
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	note Cn3, 1
	pitch_bend 0
	rest 8
	tie Gn5, 1
	pitch_bend -8
	tie Gn5, 1
	pitch_bend -16
	tie Gn5, 1
	pitch_bend -24
	note Gn5, 1
	pitch_bend 0
	volume 30
	tie Cn3, 1
	pitch_bend 8
	tie Cn3, 1
	pitch_bend 16
	tie Cn3, 1
	pitch_bend 24
	note Cn3, 1
	pitch_bend 0
	rest 8
	tie Gn5, 1
	pitch_bend -8
	tie Gn5, 1
	pitch_bend -16
	tie Gn5, 1
	pitch_bend -24
	note Gn5, 1
	pitch_bend 0
	end_track

sound_effect_337_track_2: @ Channel 11
	instrument 195
	volume 80
	note An3, 2
	rest 10
	note An4, 2
	volume 20
	note An3, 2
	rest 10
	note An4, 2
	end_track

	sequence dSoundEffect338, 10 @ 081DA13C
	track_offset sound_effect_338_track_1

sound_effect_338_track_1: @ Channel 10
	tempo 150
	instrument 198
	bend_range 200
	pitch_bend 2
	volume 120
	note Cn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	pitch_bend 4
	note Cn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	volume 60
	pitch_bend 6
	note Cn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	volume 20
	pitch_bend 8
	note Cn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	note En5, 2
	rest 2
	note Gn5, 2
	rest 2
	end_track

sound_effect_338_track_2: @ Unused
	instrument 195
	volume 60
	note Gn5, 12
	volume 40
	note Gn5, 12
	volume 20
	note Gn4, 12
	end_track

	sequence dSoundEffect341, 10 @ 081DA1B4
	track_offset sound_effect_341_track_1

sound_effect_341_track_1: @ Channel 10
	instrument 198
	volume 100
	note Bn5, 2
	note En6, 2
	note Cn6, 2
	note Fn6, 2
	note Dn6, 2
	note Gn6, 2
	note En6, 2
	note An6, 2
	note Fs6, 2
	note Bn6, 2
	note Gn6, 2
	note Cn7, 8
	volume 60
	note Cn7, 4
	volume 40
	note Cn7, 4
	end_track

	sequence dSoundEffect346, 1 @ 081DA1E0
	track_offset sound_effect_346_track_1

sound_effect_346_track_1: @ Channel 1
	tempo 80
	volume 240
	instrument 137
	bend_range 80
	pitch_bend 0
	tie Cn4, 12
	pitch_bend -1
	tie Cn4, 2
	pitch_bend -2
	tie Cn4, 2
	pitch_bend -3
	tie Cn4, 2
	pitch_bend -4
	tie Cn4, 2
	pitch_bend -5
	tie Cn4, 2
	pitch_bend -6
	tie Cn4, 2
	pitch_bend -7
	tie Cn4, 2
	pitch_bend -8
	tie Cn4, 2
	pitch_bend -9
	tie Cn4, 2
	pitch_bend -10
	tie Cn4, 2
	pitch_bend -11
	tie Cn4, 2
	pitch_bend -12
	tie Cn4, 4
	pitch_bend -13
	tie Cn4, 2
	pitch_bend -14
	tie Cn4, 2
	pitch_bend -15
	tie Cn4, 2
	pitch_bend -16
	tie Cn4, 2
	pitch_bend -17
	tie Cn4, 2
	pitch_bend -18
	tie Cn4, 2
	pitch_bend -19
	tie Cn4, 2
	pitch_bend -20
	tie Cn4, 2
	pitch_bend -21
	tie Cn4, 2
	pitch_bend -22
	tie Cn4, 2
	pitch_bend -23
	tie Cn4, 2
	pitch_bend -24
	note Cn4, 4
	end_track

	sequence dSoundEffect342, 10 @ 081DA26C
	track_offset sound_effect_342_track_1

sound_effect_342_track_1: @ Channel 10
	tempo 150
	instrument 3
	volume 70
	bend_range 24
	pitch_bend 0
	tie Cn4, 1
	pitch_bend 8
	tie Cn4, 1
	pitch_bend 16
	tie Cn4, 1
	pitch_bend 24
	tie Cn4, 1
	pitch_bend 32
	tie Cn4, 1
	pitch_bend 40
	tie Cn4, 1
	pitch_bend 48
	tie Cn4, 1
	pitch_bend 56
	tie Cn4, 1
	pitch_bend 64
	tie Cn4, 1
	pitch_bend 72
	tie Cn4, 1
	pitch_bend 80
	tie Cn4, 1
	pitch_bend 88
	tie Cn4, 1
	pitch_bend 96
	tie Cn4, 1
	pitch_bend 104
	tie Cn4, 1
	pitch_bend 112
	tie Cn4, 1
	pitch_bend 120
	tie Cn4, 1
	pitch_bend -128
	tie Cn4, 1
	pitch_bend -120
	tie Cn4, 1
	pitch_bend -112
	tie Cn4, 1
	pitch_bend -104
	tie Cn4, 1
	pitch_bend -96
	tie Cn4, 1
	pitch_bend -88
	tie Cn4, 1
	pitch_bend -82
	note An3, 1
	jump sound_effect_342_track_1
	end_track

	sequence dSoundEffect343, 11 @ 081DA2F0
	track_offset sound_effect_343_track_1

sound_effect_343_track_1: @ Channel 11
	tempo 90
	instrument 195
	volume 75
	note Gn3, 8
	note An3, 8
	note Bn3, 8
	note Cn4, 8
	note Gn3, 8
	note An3, 8
	note Bn3, 8
	note Cn4, 8
	jump sound_effect_343_track_1
	end_track

	sequence dSoundEffect344, 11 @ 081DA310
	track_offset sound_effect_344_track_1

sound_effect_344_track_1: @ Channel 11
	tempo 160
	instrument 195
	volume 65
	note Bn3, 8
	note Cn4, 8
	note Dn4, 8
	note En4, 8
	note Bn3, 8
	note Cn4, 8
	note Dn4, 8
	note En4, 8
	jump sound_effect_344_track_1
	end_track

	sequence dSoundEffect345, 10, 11 @ 081DA330
	track_offset sound_effect_345_track_1
	track_offset sound_effect_345_track_2

sound_effect_345_track_1: @ Channel 10
	instrument 198
	volume 220
	bend_range 120
	pitch_bend 0
	tie An1, 2
	pitch_bend -1
	tie An1, 2
	pitch_bend -2
	tie An1, 2
	pitch_bend -3
	note An1, 2
	pitch_bend -4
	end_track

sound_effect_345_track_2: @ Channel 11
	instrument 195
	volume 120
	note Gn3, 8
	note Bn3, 8
	note Cn4, 4
	note Dn4, 4
	note En4, 4
	note Fn4, 8
	volume 60
	note Fn4, 8
	volume 30
	note Fn4, 8
	volume 10
	note Fn4, 8
	end_track

	sequence dSoundEffect347, 11 @ 081DA370
	track_offset sound_effect_347_track_1

sound_effect_347_track_1: @ Channel 11
	instrument 195
	volume 80
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 8
	note Gn4, 1
	note Gn5, 1
	rest 6
	note Gn4, 1
	note Gn5, 1
	rest 4
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	note Gn4, 1
	note Gn5, 1
	rest 2
	volume 40
	note Gn4, 1
	note Gn5, 1
	rest 2
	jump sound_effect_347_track_1
	end_track

	sequence dSoundEffect348, 11 @ 081DA3C8
	track_offset sound_effect_348_track_1

sound_effect_348_track_1: @ Channel 11
	instrument 195
	volume 80
	note Bn3, 8
	note Cn4, 8
	note Bn3, 8
	note Gn3, 8
	volume 40
	note An3, 8
	volume 20
	note An3, 8
	rest 8
	jump sound_effect_348_track_1
	end_track

	sequence dSoundEffect349, 1, 10 @ 081DA3E8
	track_offset sound_effect_349_track_1
	track_offset sound_effect_349_track_2

sound_effect_349_track_1: @ Channel 1
	volume 220
	instrument 107
	note En4, 64
	end_track

sound_effect_349_track_2: @ Channel 10
	instrument 198
	volume 60
	rest 4
	note An7, 1
	note En8, 2
	volume 30
	note En8, 2
	end_track

	sequence dSoundEffect350, 0, 10 @ 081DA404
	track_offset sound_effect_350_track_1
	track_offset sound_effect_350_track_2

sound_effect_350_track_1: @ Channel 0
	volume 220
	instrument 107
	note En4, 64
	end_track

sound_effect_350_track_2: @ Channel 10
	instrument 198
	volume 60
	rest 4
	note An7, 1
	note En8, 2
	volume 30
	note En8, 2
	end_track

	sequence dSoundEffect351, 1 @ 081DA420
	track_offset sound_effect_351_track_1

sound_effect_351_track_1: @ Channel 1
	tempo 80
	volume 250
	instrument 106
	note Cn4, 48
	end_track

	sequence dSoundEffect352, 1 @ 081DA430
	track_offset sound_effect_352_track_1

sound_effect_352_track_1: @ Channel 1
	instrument 12
	volume 100
	note An7, 3
	note Gs7, 3
	note Gn7, 3
	note Fs7, 3
	note Fn7, 3
	note En7, 3
	note Ds7, 3
	note Dn7, 3
	note Cs7, 3
	note Cn7, 3
	note Bn6, 3
	note As6, 3
	note An6, 3
	note Gs6, 3
	note Gn6, 3
	volume 60
	note Fs6, 3
	note Fn6, 3
	note En6, 3
	note Ds6, 3
	volume 40
	note Dn6, 3
	note Cs6, 3
	note Cn6, 3
	note Bn5, 3
	volume 20
	note As5, 3
	note An5, 3
	note Gs5, 3
	note Gn5, 3
	end_track

	sequence dSoundEffect353, 1 @ 081DA478
	track_offset sound_effect_353_track_1

sound_effect_353_track_1: @ Channel 1
	instrument 32
	bend_range 80
	volume 100
	pitch_bend 0
	tie An5, 3
	pitch_bend -1
	tie An5, 3
	pitch_bend -2
	tie An5, 3
	pitch_bend -3
	tie An5, 3
	pitch_bend -4
	tie An5, 3
	pitch_bend -5
	tie An5, 3
	pitch_bend -6
	tie An5, 3
	pitch_bend -7
	tie An5, 3
	pitch_bend -8
	tie An5, 3
	pitch_bend -9
	tie An5, 3
	pitch_bend -10
	tie An5, 3
	pitch_bend -11
	tie An5, 3
	pitch_bend -12
	tie An5, 3
	pitch_bend -13
	tie An5, 3
	pitch_bend -14
	tie An5, 3
	pitch_bend -15
	tie An5, 3
	pitch_bend -16
	tie An5, 3
	pitch_bend -17
	volume 80
	tie An5, 2
	pitch_bend -18
	tie An5, 2
	pitch_bend -19
	tie An5, 2
	pitch_bend -20
	tie An5, 2
	pitch_bend -21
	volume 40
	tie An5, 2
	pitch_bend -22
	tie An5, 2
	pitch_bend -23
	tie An5, 2
	pitch_bend -24
	tie An5, 2
	pitch_bend -25
	volume 20
	tie An5, 2
	pitch_bend -26
	tie An5, 2
	pitch_bend -27
	tie An5, 2
	pitch_bend -28
	note An5, 2
	end_track

	sequence dSoundEffect354, 1 @ 081DA51C
	track_offset sound_effect_354_track_1

sound_effect_354_track_1: @ Channel 1
	instrument 32
	bend_range 50
	volume 100
	pitch_bend 0
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	volume 130
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	volume 160
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	pitch_bend 8
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	volume 130
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	volume 100
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 0
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	volume 130
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	volume 160
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	pitch_bend 8
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	volume 130
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	volume 100
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 0
	volume 60
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	volume 80
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	volume 100
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	pitch_bend 8
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	volume 80
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	volume 60
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 0
	volume 40
	tie Cn4, 2
	pitch_bend 1
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	volume 60
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	volume 80
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	pitch_bend 8
	tie Cn4, 2
	pitch_bend 7
	tie Cn4, 2
	volume 60
	pitch_bend 6
	tie Cn4, 2
	pitch_bend 5
	tie Cn4, 2
	pitch_bend 4
	tie Cn4, 2
	volume 40
	pitch_bend 3
	tie Cn4, 2
	pitch_bend 2
	tie Cn4, 2
	volume 20
	pitch_bend 1
	note Cn4, 2
	pitch_bend 0
	end_track

	.align 2, 0
