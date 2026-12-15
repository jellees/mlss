	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank7Info
dSpriteBank7Info: @ 083D03D0
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=0, tiles=1, animation=1 @ 1
	sprite_info palette=0, tiles=2, animation=2 @ 2
	sprite_info palette=1, tiles=3, animation=3 @ 3
	sprite_info palette=1, tiles=4, animation=4 @ 4
	sprite_info palette=1, tiles=5, animation=5 @ 5
	sprite_info palette=1, tiles=6, animation=6 @ 6
	sprite_info palette=2, tiles=7, animation=7 @ 7
	sprite_info palette=1, tiles=8, animation=8 @ 8
	sprite_info palette=3, tiles=9, animation=9 @ 9
	sprite_info palette=1, tiles=10, animation=10 @ 10
	sprite_info palette=3, tiles=11, animation=11 @ 11
	sprite_info palette=0, tiles=12, animation=12 @ 12
	sprite_info palette=0, tiles=13, animation=13 @ 13
	sprite_info palette=4, tiles=14, animation=14 @ 14
	sprite_info palette=0, tiles=15, animation=15 @ 15
	sprite_info palette=1, tiles=16, animation=16 @ 16
	sprite_info palette=1, tiles=17, animation=17 @ 17
	sprite_info palette=1, tiles=18, animation=18 @ 18
	sprite_info palette=0, tiles=19, animation=19 @ 19
	sprite_info palette=3, tiles=20, animation=20 @ 20
	sprite_info palette=5, tiles=21, animation=21 @ 21
	sprite_info palette=6, tiles=22, animation=22 @ 22
	sprite_info palette=7, tiles=23, animation=23 @ 23
	sprite_info palette=8, tiles=24, animation=24 @ 24
	sprite_info palette=9, tiles=24, animation=24 @ 25
	sprite_info palette=10, tiles=24, animation=24 @ 26
	sprite_info palette=11, tiles=25, animation=25 @ 27
	sprite_info palette=12, tiles=26, animation=26 @ 28
	sprite_info palette=13, tiles=27, animation=27 @ 29
	sprite_info palette=14, tiles=28, animation=28 @ 30
	sprite_info palette=15, tiles=29, animation=29, field_0_29=1 @ 31
	sprite_info palette=16, tiles=30, animation=30 @ 32
	sprite_info palette=17, tiles=31, animation=31 @ 33
	sprite_info palette=18, tiles=32, animation=32 @ 34
	sprite_info palette=19, tiles=33, animation=33 @ 35
	sprite_info palette=20, tiles=34, animation=34 @ 36
	sprite_info palette=21, tiles=35, animation=35 @ 37
	sprite_info palette=22, tiles=36, animation=36 @ 38
	sprite_info palette=23, tiles=37, animation=37 @ 39
	sprite_info palette=24, tiles=38, animation=38 @ 40
	sprite_info palette=25, tiles=39, animation=39 @ 41
	sprite_info palette=26, tiles=40, animation=40 @ 42
	sprite_info palette=27, tiles=40, animation=40 @ 43
	sprite_info palette=28, tiles=41, animation=41 @ 44
	sprite_info palette=29, tiles=42, animation=42 @ 45
	sprite_info palette=30, tiles=43, animation=43 @ 46
	sprite_info palette=31, tiles=44, animation=44 @ 47
	sprite_info palette=32, tiles=45, animation=45 @ 48
	sprite_info palette=33, tiles=46, animation=46 @ 49
	sprite_info palette=34, tiles=47, animation=47 @ 50
	sprite_info palette=35, tiles=48, animation=48 @ 51
	sprite_info palette=35, tiles=49, animation=49 @ 52
	sprite_info palette=36, tiles=50, animation=50 @ 53
	sprite_info palette=37, tiles=51, animation=51 @ 54
	sprite_info palette=38, tiles=52, animation=52 @ 55
	sprite_info palette=39, tiles=53, animation=53 @ 56
	sprite_info palette=40, tiles=54, animation=54 @ 57
	sprite_info palette=41, tiles=55, animation=55 @ 58
	sprite_info palette=42, tiles=56, animation=56 @ 59
	sprite_info palette=43, tiles=57, animation=57 @ 60
	sprite_info palette=44, tiles=57, animation=57 @ 61
	sprite_info palette=45, tiles=57, animation=57 @ 62
	sprite_info palette=46, tiles=58, animation=58 @ 63
	sprite_info palette=46, tiles=58, animation=59 @ 64
	sprite_info palette=47, tiles=59, animation=60 @ 65
	sprite_info palette=48, tiles=60, animation=61 @ 66
	sprite_info palette=49, tiles=60, animation=61 @ 67
	sprite_info palette=50, tiles=61, animation=62 @ 68
	sprite_info palette=51, tiles=61, animation=62 @ 69
	sprite_info palette=52, tiles=61, animation=62 @ 70
	sprite_info palette=50, tiles=62, animation=63 @ 71
	sprite_info palette=53, tiles=63, animation=64 @ 72
	sprite_info palette=54, tiles=64, animation=65 @ 73
	sprite_info palette=55, tiles=65, animation=66 @ 74
	sprite_info palette=55, tiles=65, animation=67 @ 75
	sprite_info palette=55, tiles=65, animation=68 @ 76
	sprite_info palette=55, tiles=65, animation=69 @ 77
	sprite_info palette=56, tiles=66, animation=70 @ 78
	sprite_info palette=56, tiles=67, animation=71 @ 79
	sprite_info palette=57, tiles=68, animation=72 @ 80
	sprite_info palette=58, tiles=69, animation=73 @ 81
	sprite_info palette=59, tiles=69, animation=73 @ 82
	sprite_info palette=60, tiles=70, animation=74 @ 83
	sprite_info palette=60, tiles=71, animation=74 @ 84
	sprite_info palette=60, tiles=72, animation=74 @ 85
	sprite_info palette=61, tiles=73, animation=74 @ 86
	sprite_info palette=62, tiles=73, animation=74 @ 87
	sprite_info palette=63, tiles=73, animation=74 @ 88
	sprite_info palette=64, tiles=74, animation=75 @ 89
	sprite_info palette=65, tiles=75, animation=76 @ 90
	sprite_info palette=66, tiles=76, animation=77 @ 91
	sprite_info palette=67, tiles=77, animation=78 @ 92
	sprite_info palette=68, tiles=78, animation=79 @ 93
	sprite_info palette=69, tiles=79, animation=80 @ 94
	sprite_info palette=70, tiles=80, animation=81 @ 95
	sprite_info palette=33, tiles=81, animation=82 @ 96
	sprite_info palette=71, tiles=82, animation=83 @ 97
	sprite_info palette=72, tiles=83, animation=84 @ 98
	sprite_info palette=73, tiles=84, animation=85 @ 99
	sprite_info palette=74, tiles=85, animation=86 @ 100
	sprite_info palette=75, tiles=86, animation=87 @ 101
	sprite_info palette=76, tiles=87, animation=88 @ 102
	sprite_info palette=77, tiles=88, animation=89 @ 103
	sprite_info palette=78, tiles=75, animation=76 @ 104
	sprite_info palette=79, tiles=75, animation=76 @ 105
	sprite_info palette=80, tiles=89, animation=90 @ 106
	sprite_info palette=80, tiles=90, animation=91, field_0_29=1 @ 107
	sprite_info palette=81, tiles=91, animation=92 @ 108
	sprite_info palette=82, tiles=92, animation=93 @ 109
	sprite_info palette=83, tiles=93, animation=94 @ 110
	sprite_info palette=78, tiles=75, animation=95 @ 111
	sprite_info palette=65, tiles=94, animation=96 @ 112
	sprite_info palette=84, tiles=95, animation=97 @ 113
	sprite_info palette=85, tiles=96, animation=98 @ 114
	sprite_info palette=86, tiles=97, animation=99 @ 115
	sprite_info palette=87, tiles=98, animation=100 @ 116
	sprite_info palette=65, tiles=94, animation=101 @ 117
	sprite_info palette=88, tiles=99, animation=102 @ 118
	sprite_info palette=89, tiles=100, animation=103 @ 119
	sprite_info palette=90, tiles=101, animation=104 @ 120
	sprite_info palette=91, tiles=102, animation=105 @ 121
	sprite_info palette=92, tiles=103, animation=106 @ 122
	sprite_info palette=93, tiles=104, animation=107 @ 123
	sprite_info palette=94, tiles=104, animation=107 @ 124
	sprite_info palette=95, tiles=105, animation=108 @ 125
	sprite_info palette=96, tiles=106, animation=109 @ 126
	sprite_info palette=97, tiles=107, animation=110 @ 127
	sprite_info palette=98, tiles=108, animation=111 @ 128
	sprite_info palette=99, tiles=109, animation=56 @ 129
	sprite_info palette=100, tiles=110, animation=56 @ 130
	sprite_info palette=101, tiles=111, animation=56 @ 131
	sprite_info palette=102, tiles=112, animation=112 @ 132
	sprite_info palette=65, tiles=113, animation=113 @ 133
	sprite_info palette=103, tiles=114, animation=114 @ 134
	sprite_info palette=104, tiles=115, animation=115 @ 135
	sprite_info palette=105, tiles=116, animation=116 @ 136
	sprite_info palette=106, tiles=117, animation=117 @ 137
	sprite_info palette=107, tiles=118, animation=118 @ 138
	sprite_info palette=108, tiles=68, animation=72 @ 139
	sprite_info palette=109, tiles=119, animation=119 @ 140
	sprite_info palette=16, tiles=30, animation=120 @ 141
	sprite_info palette=110, tiles=120, animation=121 @ 142
	sprite_info palette=111, tiles=121, animation=122 @ 143
	sprite_info palette=112, tiles=122, animation=123 @ 144
	sprite_info palette=109, tiles=123, animation=124 @ 145
	sprite_info palette=113, tiles=124, animation=125 @ 146
	sprite_info palette=114, tiles=125, animation=126 @ 147
	sprite_info palette=115, tiles=126, animation=127 @ 148
	sprite_info palette=116, tiles=127, animation=128 @ 149
	sprite_info palette=117, tiles=128, animation=129 @ 150
	sprite_info palette=118, tiles=129, animation=130 @ 151
	sprite_info palette=119, tiles=130, animation=131 @ 152
	sprite_info palette=120, tiles=131, animation=132 @ 153
	sprite_info palette=121, tiles=132, animation=133 @ 154
	sprite_info palette=122, tiles=133, animation=134 @ 155
	sprite_info palette=35, tiles=134, animation=48 @ 156
	sprite_info palette=123, tiles=135, animation=135 @ 157
	sprite_info palette=124, tiles=136, animation=136 @ 158
	sprite_info palette=125, tiles=137, animation=137 @ 159
	sprite_info palette=126, tiles=138, animation=138 @ 160
	sprite_info palette=127, tiles=139, animation=139 @ 161
	sprite_info palette=128, tiles=140, animation=140 @ 162
	sprite_info palette=128, tiles=141, animation=141 @ 163
	sprite_info palette=129, tiles=142, animation=142 @ 164
	sprite_info palette=130, tiles=143, animation=143 @ 165
	sprite_info palette=131, tiles=144, animation=144 @ 166
	sprite_info palette=132, tiles=145, animation=145 @ 167
	sprite_info palette=133, tiles=146, animation=146 @ 168
	sprite_info palette=134, tiles=147, animation=147 @ 169
	sprite_info palette=135, tiles=148, animation=148 @ 170
	sprite_info palette=136, tiles=149, animation=149 @ 171
	sprite_info palette=137, tiles=150, animation=150 @ 172
	sprite_info palette=138, tiles=151, animation=151 @ 173
	sprite_info palette=139, tiles=152, animation=152 @ 174
	sprite_info palette=140, tiles=153, animation=153 @ 175
	sprite_info palette=140, tiles=153, animation=154, field_0_29=1 @ 176
	sprite_info palette=141, tiles=154, animation=155 @ 177
	sprite_info palette=142, tiles=155, animation=156 @ 178
	sprite_info palette=143, tiles=156, animation=157 @ 179
	sprite_info palette=144, tiles=157, animation=158 @ 180
	sprite_info palette=145, tiles=158, animation=159 @ 181
	sprite_info palette=146, tiles=159, animation=160 @ 182
	sprite_info palette=147, tiles=160, animation=161 @ 183
	sprite_info palette=148, tiles=161, animation=162 @ 184
	sprite_info palette=149, tiles=162, animation=163 @ 185
	sprite_info palette=150, tiles=163, animation=164 @ 186
	sprite_info palette=150, tiles=164, animation=165 @ 187
	sprite_info palette=151, tiles=165, animation=166 @ 188
	sprite_info palette=152, tiles=166, animation=167 @ 189
	sprite_info palette=153, tiles=167, animation=168 @ 190
	sprite_info palette=153, tiles=168, animation=169 @ 191
	sprite_info palette=154, tiles=169, animation=170 @ 192
	sprite_info palette=155, tiles=170, animation=171 @ 193
	sprite_info palette=156, tiles=171, animation=172 @ 194
	sprite_info palette=157, tiles=172, animation=173, uncompressed=1 @ 195
	sprite_info palette=158, tiles=173, animation=174, uncompressed=1 @ 196
	sprite_info palette=159, tiles=174, animation=175 @ 197
	sprite_info palette=160, tiles=175, animation=176 @ 198
	sprite_info palette=161, tiles=176, animation=177 @ 199
	sprite_info palette=162, tiles=177, animation=178 @ 200
	sprite_info palette=163, tiles=178, animation=179 @ 201
	sprite_info palette=164, tiles=179, animation=180 @ 202
	sprite_info palette=165, tiles=180, animation=181 @ 203
	sprite_info palette=166, tiles=181, animation=182 @ 204
	sprite_info palette=167, tiles=182, animation=183 @ 205
	sprite_info palette=168, tiles=183, animation=184 @ 206
	sprite_info palette=169, tiles=184, animation=185 @ 207
	sprite_info palette=170, tiles=185, animation=186 @ 208
	sprite_info palette=171, tiles=186, animation=187 @ 209
	sprite_info palette=172, tiles=187, animation=188 @ 210
	sprite_info palette=173, tiles=188, animation=189 @ 211
	sprite_info palette=174, tiles=189, animation=190 @ 212
	sprite_info palette=175, tiles=190, animation=191 @ 213
	sprite_info palette=176, tiles=191, animation=192 @ 214
	sprite_info palette=177, tiles=192, animation=193 @ 215
	sprite_info palette=178, tiles=193, animation=194 @ 216
	sprite_info palette=179, tiles=194, animation=195 @ 217
	sprite_info palette=180, tiles=195, animation=196 @ 218
	sprite_info palette=180, tiles=196, animation=197 @ 219
	sprite_info palette=181, tiles=197, animation=198 @ 220
	sprite_info palette=182, tiles=198, animation=199 @ 221
	sprite_info palette=183, tiles=199, animation=200 @ 222
	sprite_info palette=184, tiles=200, animation=201 @ 223
	sprite_info palette=185, tiles=201, animation=202 @ 224
	sprite_info palette=186, tiles=202, animation=203 @ 225
	sprite_info palette=187, tiles=203, animation=204 @ 226
	sprite_info palette=188, tiles=204, animation=205 @ 227
	sprite_info palette=180, tiles=205, animation=206 @ 228
	sprite_info palette=189, tiles=206, animation=207 @ 229
	sprite_info palette=190, tiles=207, animation=208 @ 230
	sprite_info palette=191, tiles=208, animation=209 @ 231
	sprite_info palette=192, tiles=209, animation=210 @ 232
	sprite_info palette=192, tiles=210, animation=211 @ 233
	sprite_info palette=193, tiles=211, animation=212 @ 234
	sprite_info palette=193, tiles=212, animation=213 @ 235
	sprite_info palette=194, tiles=213, animation=214 @ 236
	sprite_info palette=195, tiles=214, animation=215 @ 237
	sprite_info palette=196, tiles=215, animation=216 @ 238
	sprite_info palette=197, tiles=216, animation=217 @ 239
	sprite_info palette=198, tiles=217, animation=218 @ 240
	sprite_info palette=199, tiles=218, animation=219 @ 241
	sprite_info palette=200, tiles=219, animation=220 @ 242
	sprite_info palette=180, tiles=220, animation=221 @ 243
	sprite_info palette=201, tiles=221, animation=222 @ 244
	sprite_info palette=202, tiles=222, animation=223 @ 245
	sprite_info palette=203, tiles=223, animation=224 @ 246
	sprite_info palette=204, tiles=224, animation=225 @ 247
	sprite_info palette=205, tiles=225, animation=226 @ 248
	sprite_info palette=206, tiles=226, animation=227 @ 249
	sprite_info palette=207, tiles=227, animation=228, uncompressed=1 @ 250
	sprite_info palette=207, tiles=228, animation=229, uncompressed=1 @ 251
	sprite_info palette=208, tiles=229, animation=230 @ 252
	sprite_info palette=209, tiles=230, animation=231 @ 253
	sprite_info palette=210, tiles=231, animation=232 @ 254
	sprite_info palette=65, tiles=232, animation=233 @ 255
	sprite_info palette=211, tiles=233, animation=234 @ 256
	sprite_info palette=212, tiles=234, animation=235 @ 257
	sprite_info palette=213, tiles=235, animation=236 @ 258
	sprite_info palette=101, tiles=236, animation=237 @ 259
	sprite_info palette=99, tiles=237, animation=237 @ 260
	sprite_info palette=100, tiles=238, animation=237 @ 261
	sprite_info palette=214, tiles=239, animation=238 @ 262
	sprite_info palette=215, tiles=240, animation=239 @ 263
	sprite_info palette=215, tiles=241, animation=240 @ 264
	sprite_info palette=215, tiles=242, animation=241 @ 265
	sprite_info palette=216, tiles=243, animation=242 @ 266
	sprite_info palette=217, tiles=243, animation=242 @ 267
	sprite_info palette=218, tiles=243, animation=242 @ 268
	sprite_info palette=219, tiles=244, animation=243 @ 269
	sprite_info palette=220, tiles=245, animation=244 @ 270
	sprite_info palette=221, tiles=246, animation=245 @ 271
	sprite_info palette=222, tiles=247, animation=246 @ 272
	sprite_info palette=223, tiles=248, animation=247 @ 273
	sprite_info palette=223, tiles=249, animation=248 @ 274
	sprite_info palette=224, tiles=250, animation=249 @ 275
	sprite_info palette=224, tiles=251, animation=250 @ 276
	sprite_info palette=225, tiles=252, animation=251 @ 277
	sprite_info palette=226, tiles=253, animation=252 @ 278
	sprite_info palette=227, tiles=254, animation=253 @ 279
	sprite_info palette=228, tiles=255, animation=254 @ 280
	sprite_info palette=229, tiles=256, animation=255 @ 281
	sprite_info palette=230, tiles=257, animation=256 @ 282
	sprite_info palette=230, tiles=258, animation=257 @ 283
	sprite_info palette=231, tiles=257, animation=256 @ 284
	sprite_info palette=232, tiles=257, animation=256 @ 285
	sprite_info palette=233, tiles=257, animation=256 @ 286
	sprite_info palette=234, tiles=257, animation=256 @ 287
	sprite_info palette=235, tiles=257, animation=256 @ 288
	sprite_info palette=236, tiles=257, animation=256 @ 289
	sprite_info palette=158, tiles=259, animation=258 @ 290
	sprite_info palette=158, tiles=260, animation=259 @ 291
	sprite_info palette=158, tiles=261, animation=260 @ 292
	sprite_info palette=158, tiles=262, animation=261 @ 293
	sprite_info palette=207, tiles=263, animation=262, uncompressed=1 @ 294
	sprite_info palette=207, tiles=264, animation=263, uncompressed=1 @ 295
	sprite_info palette=207, tiles=265, animation=264, uncompressed=1 @ 296
	sprite_info palette=207, tiles=266, animation=265, uncompressed=1 @ 297
	sprite_info palette=207, tiles=267, animation=266, uncompressed=1 @ 298
	sprite_info palette=237, tiles=268, animation=267 @ 299
	sprite_info palette=238, tiles=269, animation=268 @ 300
	sprite_info palette=239, tiles=270, animation=269 @ 301
	sprite_info palette=240, tiles=271, animation=270 @ 302
	sprite_info palette=241, tiles=272, animation=271 @ 303
	sprite_info palette=242, tiles=273, animation=272 @ 304
	sprite_info palette=243, tiles=274, animation=273 @ 305
	sprite_info palette=244, tiles=274, animation=273 @ 306
	sprite_info palette=245, tiles=275, animation=274 @ 307
	sprite_info palette=246, tiles=275, animation=274 @ 308
	sprite_info palette=63, tiles=276, animation=275 @ 309
	sprite_info palette=180, tiles=277, animation=276 @ 310
	sprite_info palette=180, tiles=278, animation=277 @ 311
	sprite_info palette=180, tiles=279, animation=278 @ 312
	sprite_info palette=180, tiles=280, animation=279 @ 313
	sprite_info palette=247, tiles=281, animation=280 @ 314
	sprite_info palette=35, tiles=282, animation=281 @ 315
	sprite_info palette=248, tiles=283, animation=282 @ 316
	sprite_info palette=248, tiles=284, animation=283 @ 317
	sprite_info palette=249, tiles=285, animation=284 @ 318
	sprite_info palette=250, tiles=286, animation=285 @ 319
	sprite_info palette=250, tiles=287, animation=286 @ 320
	sprite_info palette=248, tiles=283, animation=287 @ 321
	sprite_info palette=251, tiles=288, animation=288 @ 322
	sprite_info palette=252, tiles=289, animation=289 @ 323
	sprite_info palette=252, tiles=290, animation=290 @ 324
	sprite_info palette=253, tiles=291, animation=291 @ 325
	sprite_info palette=254, tiles=292, animation=292 @ 326
	sprite_info palette=255, tiles=293, animation=293 @ 327
	sprite_info palette=256, tiles=294, animation=294 @ 328
	sprite_info palette=257, tiles=295, animation=295 @ 329
	sprite_info palette=258, tiles=296, animation=296 @ 330
	sprite_info palette=259, tiles=297, animation=297 @ 331
	sprite_info palette=260, tiles=84, animation=85 @ 332
	sprite_info palette=261, tiles=298, animation=298 @ 333
	sprite_info palette=262, tiles=299, animation=299 @ 334
	sprite_info palette=263, tiles=300, animation=300 @ 335
	sprite_info palette=240, tiles=301, animation=301 @ 336
	sprite_info palette=238, tiles=302, animation=302 @ 337
	sprite_info palette=238, tiles=303, animation=303 @ 338
	sprite_info palette=238, tiles=304, animation=304 @ 339
	sprite_info palette=240, tiles=305, animation=305 @ 340
	sprite_info palette=240, tiles=301, animation=301 @ 341
	sprite_info palette=238, tiles=302, animation=302 @ 342
	sprite_info palette=238, tiles=303, animation=303 @ 343
	sprite_info palette=238, tiles=304, animation=304 @ 344
	sprite_info palette=240, tiles=305, animation=305 @ 345

	.global dSpriteBank7Animations
dSpriteBank7Animations: @ 083D0938
	.4byte dSpriteBank7Animation0 + 0x2d
	.4byte dSpriteBank7Animation1 + 0x83
	.4byte dSpriteBank7Animation2 + 0xd2
	.4byte dSpriteBank7Animation3 + 0x90
	.4byte dSpriteBank7Animation4 + 0x111
	.4byte dSpriteBank7Animation5 + 0x59
	.4byte dSpriteBank7Animation6 + 0xc
	.4byte dSpriteBank7Animation7 + 0x15
	.4byte dSpriteBank7Animation8 + 0x2b
	.4byte dSpriteBank7Animation9 + 0xe10
	.4byte dSpriteBank7Animation10 + 0x3c
	.4byte dSpriteBank7Animation11 + 0x41a
	.4byte dSpriteBank7Animation12 + 0x22
	.4byte dSpriteBank7Animation13 + 0x2e
	.4byte dSpriteBank7Animation14 + 0x11
	.4byte dSpriteBank7Animation15 + 0x2d
	.4byte dSpriteBank7Animation16 + 0xf
	.4byte dSpriteBank7Animation17 + 0xc
	.4byte dSpriteBank7Animation18 + 0xc
	.4byte dSpriteBank7Animation19 + 0x81f
	.4byte dSpriteBank7Animation20 + 0x131
	.4byte dSpriteBank7Animation21 + 0xc
	.4byte dSpriteBank7Animation22 + 0x22
	.4byte dSpriteBank7Animation23 + 0xf
	.4byte dSpriteBank7Animation24 + 0x77
	.4byte dSpriteBank7Animation25 + 0x730
	.4byte dSpriteBank7Animation26 + 0x3d
	.4byte dSpriteBank7Animation27 + 0x2d
	.4byte dSpriteBank7Animation28 + 0x107
	.4byte dSpriteBank7Animation29 + 0x18d
	.4byte dSpriteBank7Animation30 + 0xc8
	.4byte dSpriteBank7Animation31 + 0xc
	.4byte dSpriteBank7Animation32 + 0x88
	.4byte dSpriteBank7Animation33 + 0x56d
	.4byte dSpriteBank7Animation34 + 0x43
	.4byte dSpriteBank7Animation35 + 0x22
	.4byte dSpriteBank7Animation36 + 0xc
	.4byte dSpriteBank7Animation37 + 0x145
	.4byte dSpriteBank7Animation38 + 0x218
	.4byte dSpriteBank7Animation39 + 0x1b3
	.4byte dSpriteBank7Animation40 + 0xb6
	.4byte dSpriteBank7Animation41 + 0x22
	.4byte dSpriteBank7Animation42 + 0x3c
	.4byte dSpriteBank7Animation43 + 0xf
	.4byte dSpriteBank7Animation44 + 0x75
	.4byte dSpriteBank7Animation45 + 0xf
	.4byte dSpriteBank7Animation46 + 0x61b
	.4byte dSpriteBank7Animation47 + 0x9d
	.4byte dSpriteBank7Animation48 + 0x2b
	.4byte dSpriteBank7Animation49 + 0x17
	.4byte dSpriteBank7Animation50 + 0x50
	.4byte dSpriteBank7Animation51 + 0x1a
	.4byte dSpriteBank7Animation52 + 0x17e
	.4byte dSpriteBank7Animation53 + 0x5f
	.4byte dSpriteBank7Animation54 + 0x22
	.4byte dSpriteBank7Animation55 + 0x7d
	.4byte dSpriteBank7Animation56 + 0x17
	.4byte dSpriteBank7Animation57 + 0xd2
	.4byte dSpriteBank7Animation58 + 0x2f4
	.4byte dSpriteBank7Animation59 + 0xd1
	.4byte dSpriteBank7Animation60 + 0xdc
	.4byte dSpriteBank7Animation61 + 0x85
	.4byte dSpriteBank7Animation62 + 0x8f
	.4byte dSpriteBank7Animation63 + 0x15
	.4byte dSpriteBank7Animation64 + 0x15
	.4byte dSpriteBank7Animation65 + 0x1a
	.4byte dSpriteBank7Animation66 + 0xbb
	.4byte dSpriteBank7Animation67 + 0xd6
	.4byte dSpriteBank7Animation68 + 0xc1
	.4byte dSpriteBank7Animation69 + 0xd6
	.4byte dSpriteBank7Animation70 + 0xdc
	.4byte dSpriteBank7Animation71 + 0xa1
	.4byte dSpriteBank7Animation72 + 0xc
	.4byte dSpriteBank7Animation73 + 0x41
	.4byte dSpriteBank7Animation74 + 0xd5
	.4byte dSpriteBank7Animation75 + 0xc
	.4byte dSpriteBank7Animation76 + 0xed
	.4byte dSpriteBank7Animation77 + 0x339
	.4byte dSpriteBank7Animation78 + 0x54
	.4byte dSpriteBank7Animation79 + 0x17
	.4byte dSpriteBank7Animation80 + 0x44
	.4byte dSpriteBank7Animation81 + 0x3c
	.4byte dSpriteBank7Animation82 + 0x17
	.4byte dSpriteBank7Animation83 + 0x11
	.4byte dSpriteBank7Animation84 + 0x9a
	.4byte dSpriteBank7Animation85 + 0x8d
	.4byte dSpriteBank7Animation86 + 0x2c3
	.4byte dSpriteBank7Animation87 + 0x122
	.4byte dSpriteBank7Animation88 + 0xd0
	.4byte dSpriteBank7Animation89 + 0xde
	.4byte dSpriteBank7Animation90 + 0x31
	.4byte dSpriteBank7Animation91 + 0x79
	.4byte dSpriteBank7Animation92 + 0x274
	.4byte dSpriteBank7Animation93 + 0x61
	.4byte dSpriteBank7Animation94 + 0x10a
	.4byte dSpriteBank7Animation95 + 0x1a8
	.4byte dSpriteBank7Animation96 + 0x59e
	.4byte dSpriteBank7Animation97 + 0x119
	.4byte dSpriteBank7Animation98 + 0xec
	.4byte dSpriteBank7Animation99 + 0xd4
	.4byte dSpriteBank7Animation100 + 0x11
	.4byte dSpriteBank7Animation101 + 0x22
	.4byte dSpriteBank7Animation102 + 0x11d
	.4byte dSpriteBank7Animation103 + 0xc
	.4byte dSpriteBank7Animation104 + 0xc
	.4byte dSpriteBank7Animation105 + 0x9b
	.4byte dSpriteBank7Animation106 + 0xc
	.4byte dSpriteBank7Animation107 + 0x129
	.4byte dSpriteBank7Animation108 + 0x10d
	.4byte dSpriteBank7Animation109 + 0x67
	.4byte dSpriteBank7Animation110 + 0x19
	.4byte dSpriteBank7Animation111 + 0xc
	.4byte dSpriteBank7Animation112 + 0x31
	.4byte dSpriteBank7Animation113 + 0xf1
	.4byte dSpriteBank7Animation114 + 0xa7
	.4byte dSpriteBank7Animation115 + 0xf
	.4byte dSpriteBank7Animation116 + 0x43
	.4byte dSpriteBank7Animation117 + 0x39
	.4byte dSpriteBank7Animation118 + 0x166
	.4byte dSpriteBank7Animation119 + 0x124
	.4byte dSpriteBank7Animation120 + 0x1c3
	.4byte dSpriteBank7Animation121 + 0x11
	.4byte dSpriteBank7Animation122 + 0xc
	.4byte dSpriteBank7Animation123 + 0xf
	.4byte dSpriteBank7Animation124 + 0x2d
	.4byte dSpriteBank7Animation125 + 0xc3
	.4byte dSpriteBank7Animation126 + 0xc
	.4byte dSpriteBank7Animation127 + 0x343
	.4byte dSpriteBank7Animation128 + 0x1d
	.4byte dSpriteBank7Animation129 + 0x2e
	.4byte dSpriteBank7Animation130 + 0xf7
	.4byte dSpriteBank7Animation131 + 0x19
	.4byte dSpriteBank7Animation132 + 0x181
	.4byte dSpriteBank7Animation133 + 0x180
	.4byte dSpriteBank7Animation134 + 0x98
	.4byte dSpriteBank7Animation135 + 0x2b
	.4byte dSpriteBank7Animation136 + 0x15
	.4byte dSpriteBank7Animation137 + 0x51
	.4byte dSpriteBank7Animation138 + 0xf
	.4byte dSpriteBank7Animation139 + 0x2b
	.4byte dSpriteBank7Animation140 + 0x72
	.4byte dSpriteBank7Animation141 + 0xf
	.4byte dSpriteBank7Animation142 + 0xc
	.4byte dSpriteBank7Animation143 + 0xd
	.4byte dSpriteBank7Animation144 + 0x109
	.4byte dSpriteBank7Animation145 + 0x77
	.4byte dSpriteBank7Animation146 + 0x85
	.4byte dSpriteBank7Animation147 + 0x21f
	.4byte dSpriteBank7Animation148 + 0x75
	.4byte dSpriteBank7Animation149 + 0x7f
	.4byte dSpriteBank7Animation150 + 0x114
	.4byte dSpriteBank7Animation151 + 0x471
	.4byte dSpriteBank7Animation152 + 0x60
	.4byte dSpriteBank7Animation153 + 0xce
	.4byte dSpriteBank7Animation154 + 0x64
	.4byte dSpriteBank7Animation155 + 0x11
	.4byte dSpriteBank7Animation156 + 0x31
	.4byte dSpriteBank7Animation157 + 0xc
	.4byte dSpriteBank7Animation158 + 0x22
	.4byte dSpriteBank7Animation159 + 0x183
	.4byte dSpriteBank7Animation160 + 0x18f
	.4byte dSpriteBank7Animation161 + 0x20
	.4byte dSpriteBank7Animation162 + 0xf
	.4byte dSpriteBank7Animation163 + 0x36
	.4byte dSpriteBank7Animation164 + 0x64
	.4byte dSpriteBank7Animation165 + 0x2d
	.4byte dSpriteBank7Animation166 + 0x1ea
	.4byte dSpriteBank7Animation167 + 0x16f
	.4byte dSpriteBank7Animation168 + 0x14c
	.4byte dSpriteBank7Animation169 + 0x70
	.4byte dSpriteBank7Animation170 + 0x6b
	.4byte dSpriteBank7Animation171 + 0x2d
	.4byte dSpriteBank7Animation172 + 0xe7
	.4byte dSpriteBank7Animation173 + 0x2b4
	.4byte dSpriteBank7Animation174 + 0x284
	.4byte dSpriteBank7Animation175 + 0x17
	.4byte dSpriteBank7Animation176 + 0x57
	.4byte dSpriteBank7Animation177 + 0xc
	.4byte dSpriteBank7Animation178 + 0x323
	.4byte dSpriteBank7Animation179 + 0x36
	.4byte dSpriteBank7Animation180 + 0x135
	.4byte dSpriteBank7Animation181 + 0x21
	.4byte dSpriteBank7Animation182 + 0x6d
	.4byte dSpriteBank7Animation183 + 0xc3
	.4byte dSpriteBank7Animation184 + 0xc
	.4byte dSpriteBank7Animation185 + 0xc
	.4byte dSpriteBank7Animation186 + 0x36
	.4byte dSpriteBank7Animation187 + 0xc
	.4byte dSpriteBank7Animation188 + 0x1d
	.4byte dSpriteBank7Animation189 + 0x208
	.4byte dSpriteBank7Animation190 + 0x2d
	.4byte dSpriteBank7Animation191 + 0xdf
	.4byte dSpriteBank7Animation192 + 0x6e
	.4byte dSpriteBank7Animation193 + 0x402
	.4byte dSpriteBank7Animation194 + 0x43
	.4byte dSpriteBank7Animation195 + 0x9b
	.4byte dSpriteBank7Animation196 + 0x59
	.4byte dSpriteBank7Animation197 + 0x2d
	.4byte dSpriteBank7Animation198 + 0x58
	.4byte dSpriteBank7Animation199 + 0x1d6
	.4byte dSpriteBank7Animation200 + 0x61
	.4byte dSpriteBank7Animation201 + 0xbe
	.4byte dSpriteBank7Animation202 + 0x178
	.4byte dSpriteBank7Animation203 + 0xc
	.4byte dSpriteBank7Animation204 + 0x949
	.4byte dSpriteBank7Animation205 + 0x8ad
	.4byte dSpriteBank7Animation206 + 0x67
	.4byte dSpriteBank7Animation207 + 0xd
	.4byte dSpriteBank7Animation208 + 0x15f
	.4byte dSpriteBank7Animation209 + 0x5ec
	.4byte dSpriteBank7Animation210 + 0x22
	.4byte dSpriteBank7Animation211 + 0x46
	.4byte dSpriteBank7Animation212 + 0xc
	.4byte dSpriteBank7Animation213 + 0x15
	.4byte dSpriteBank7Animation214 + 0x17
	.4byte dSpriteBank7Animation215 + 0x177
	.4byte dSpriteBank7Animation216 + 0x22
	.4byte dSpriteBank7Animation217 + 0x15
	.4byte dSpriteBank7Animation218 + 0x29
	.4byte dSpriteBank7Animation219 + 0x8e
	.4byte dSpriteBank7Animation220 + 0x24
	.4byte dSpriteBank7Animation221 + 0x57
	.4byte dSpriteBank7Animation222 + 0xa93
	.4byte dSpriteBank7Animation223 + 0xf
	.4byte dSpriteBank7Animation224 + 0x61
	.4byte dSpriteBank7Animation225 + 0x7d
	.4byte dSpriteBank7Animation226 + 0x43
	.4byte dSpriteBank7Animation227 + 0x64
	.4byte dSpriteBank7Animation228 + 0x3f6
	.4byte dSpriteBank7Animation229 + 0x3f6
	.4byte dSpriteBank7Animation230 + 0xc
	.4byte dSpriteBank7Animation231 + 0x22
	.4byte dSpriteBank7Animation232 + 0x8b
	.4byte dSpriteBank7Animation233 + 0xc
	.4byte dSpriteBank7Animation234 + 0x1d
	.4byte dSpriteBank7Animation235 + 0x27
	.4byte dSpriteBank7Animation236 + 0x32
	.4byte dSpriteBank7Animation237 + 0xf
	.4byte dSpriteBank7Animation238 + 0xc
	.4byte dSpriteBank7Animation239 + 0x61b
	.4byte dSpriteBank7Animation240 + 0x61b
	.4byte dSpriteBank7Animation241 + 0xc
	.4byte dSpriteBank7Animation242 + 0x967
	.4byte dSpriteBank7Animation243 + 0x74
	.4byte dSpriteBank7Animation244 + 0x109
	.4byte dSpriteBank7Animation245 + 0x15
	.4byte dSpriteBank7Animation246 + 0xc
	.4byte dSpriteBank7Animation247 + 0xc
	.4byte dSpriteBank7Animation248 + 0xf
	.4byte dSpriteBank7Animation249 + 0x22
	.4byte dSpriteBank7Animation250 + 0x22
	.4byte dSpriteBank7Animation251 + 0x67
	.4byte dSpriteBank7Animation252 + 0xbf
	.4byte dSpriteBank7Animation253 + 0x21
	.4byte dSpriteBank7Animation254 + 0xd8
	.4byte dSpriteBank7Animation255 + 0x1d
	.4byte dSpriteBank7Animation256 + 0x28
	.4byte dSpriteBank7Animation257 + 0x28
	.4byte dSpriteBank7Animation258 + 0x2ed
	.4byte dSpriteBank7Animation259 + 0x2ed
	.4byte dSpriteBank7Animation260 + 0x2ed
	.4byte dSpriteBank7Animation261 + 0x2ed
	.4byte dSpriteBank7Animation262 + 0x3f6
	.4byte dSpriteBank7Animation263 + 0x3f6
	.4byte dSpriteBank7Animation264 + 0x3f6
	.4byte dSpriteBank7Animation265 + 0x3f6
	.4byte dSpriteBank7Animation266 + 0x74d
	.4byte dSpriteBank7Animation267 + 0xc
	.4byte dSpriteBank7Animation268 + 0x9f
	.4byte dSpriteBank7Animation269 + 0x243
	.4byte dSpriteBank7Animation270 + 0x171
	.4byte dSpriteBank7Animation271 + 0x392
	.4byte dSpriteBank7Animation272 + 0x3c
	.4byte dSpriteBank7Animation273 + 0xc8
	.4byte dSpriteBank7Animation274 + 0x17
	.4byte dSpriteBank7Animation275 + 0x22
	.4byte dSpriteBank7Animation276 + 0x6f
	.4byte dSpriteBank7Animation277 + 0x57
	.4byte dSpriteBank7Animation278 + 0x57
	.4byte dSpriteBank7Animation279 + 0x6f
	.4byte dSpriteBank7Animation280 + 0x216
	.4byte dSpriteBank7Animation281 + 0xc
	.4byte dSpriteBank7Animation282 + 0x8f
	.4byte dSpriteBank7Animation283 + 0xd6
	.4byte dSpriteBank7Animation284 + 0x166
	.4byte dSpriteBank7Animation285 + 0x90
	.4byte dSpriteBank7Animation286 + 0xba
	.4byte dSpriteBank7Animation287 + 0x3d
	.4byte dSpriteBank7Animation288 + 0x87
	.4byte dSpriteBank7Animation289 + 0x151
	.4byte dSpriteBank7Animation290 + 0x21
	.4byte dSpriteBank7Animation291 + 0xf
	.4byte dSpriteBank7Animation292 + 0xcc
	.4byte dSpriteBank7Animation293 + 0x232
	.4byte dSpriteBank7Animation294 + 0x68
	.4byte dSpriteBank7Animation295 + 0x33
	.4byte dSpriteBank7Animation296 + 0x2d
	.4byte dSpriteBank7Animation297 + 0x498
	.4byte dSpriteBank7Animation298 + 0x63
	.4byte dSpriteBank7Animation299 + 0xd33
	.4byte dSpriteBank7Animation300 + 0x426
	.4byte dSpriteBank7Animation301 + 0xc
	.4byte dSpriteBank7Animation302 + 0xc
	.4byte dSpriteBank7Animation303 + 0xc
	.4byte dSpriteBank7Animation304 + 0xc
	.4byte dSpriteBank7Animation305 + 0xc

dSpriteBank7Palette0: @ 083D0E00
	.incbin "assets/sprites/bank7/palettes/0.gbapal"
dSpriteBank7GameBoyPlayerPalette0: @ 083D0E20
	.incbin "assets/sprites/bank7/palettes/0_gbp.gbapal"
dSpriteBank7Palette1: @ 083D0E40
	.incbin "assets/sprites/bank7/palettes/1.gbapal"
dSpriteBank7GameBoyPlayerPalette1: @ 083D0E60
	.incbin "assets/sprites/bank7/palettes/1_gbp.gbapal"
dSpriteBank7Palette2: @ 083D0E80
	.incbin "assets/sprites/bank7/palettes/2.gbapal"
dSpriteBank7GameBoyPlayerPalette2: @ 083D0EA0
	.incbin "assets/sprites/bank7/palettes/2_gbp.gbapal"
dSpriteBank7Palette3: @ 083D0EC0
	.incbin "assets/sprites/bank7/palettes/3.gbapal"
dSpriteBank7GameBoyPlayerPalette3: @ 083D0EE0
	.incbin "assets/sprites/bank7/palettes/3_gbp.gbapal"
dSpriteBank7Palette4: @ 083D0F00
	.incbin "assets/sprites/bank7/palettes/4.gbapal"
dSpriteBank7GameBoyPlayerPalette4: @ 083D0F20
	.incbin "assets/sprites/bank7/palettes/4_gbp.gbapal"
dSpriteBank7Palette5: @ 083D0F40
	.incbin "assets/sprites/bank7/palettes/5.gbapal"
dSpriteBank7GameBoyPlayerPalette5: @ 083D0F60
	.incbin "assets/sprites/bank7/palettes/5_gbp.gbapal"
dSpriteBank7Palette6: @ 083D0F80
	.incbin "assets/sprites/bank7/palettes/6.gbapal"
dSpriteBank7GameBoyPlayerPalette6: @ 083D0FC0
	.incbin "assets/sprites/bank7/palettes/6_gbp.gbapal"
dSpriteBank7Palette7: @ 083D1000
	.incbin "assets/sprites/bank7/palettes/7.gbapal"
dSpriteBank7GameBoyPlayerPalette7: @ 083D1020
	.incbin "assets/sprites/bank7/palettes/7_gbp.gbapal"
dSpriteBank7Palette8: @ 083D1040
	.incbin "assets/sprites/bank7/palettes/8.gbapal"
dSpriteBank7GameBoyPlayerPalette8: @ 083D1060
	.incbin "assets/sprites/bank7/palettes/8_gbp.gbapal"
dSpriteBank7Palette9: @ 083D1080
	.incbin "assets/sprites/bank7/palettes/9.gbapal"
dSpriteBank7GameBoyPlayerPalette9: @ 083D10A0
	.incbin "assets/sprites/bank7/palettes/9_gbp.gbapal"
dSpriteBank7Palette10: @ 083D10C0
	.incbin "assets/sprites/bank7/palettes/10.gbapal"
dSpriteBank7GameBoyPlayerPalette10: @ 083D10E0
	.incbin "assets/sprites/bank7/palettes/10_gbp.gbapal"
dSpriteBank7Palette11: @ 083D1100
	.incbin "assets/sprites/bank7/palettes/11.gbapal"
dSpriteBank7GameBoyPlayerPalette11: @ 083D1120
	.incbin "assets/sprites/bank7/palettes/11_gbp.gbapal"
dSpriteBank7Palette12: @ 083D1140
	.incbin "assets/sprites/bank7/palettes/12.gbapal"
dSpriteBank7GameBoyPlayerPalette12: @ 083D1160
	.incbin "assets/sprites/bank7/palettes/12_gbp.gbapal"
dSpriteBank7Palette13: @ 083D1180
	.incbin "assets/sprites/bank7/palettes/13.gbapal"
dSpriteBank7GameBoyPlayerPalette13: @ 083D11A0
	.incbin "assets/sprites/bank7/palettes/13_gbp.gbapal"
dSpriteBank7Palette14: @ 083D11C0
	.incbin "assets/sprites/bank7/palettes/14.gbapal"
dSpriteBank7GameBoyPlayerPalette14: @ 083D11E0
	.incbin "assets/sprites/bank7/palettes/14_gbp.gbapal"
dSpriteBank7Palette15: @ 083D1200
	.incbin "assets/sprites/bank7/palettes/15.gbapal"
dSpriteBank7GameBoyPlayerPalette15: @ 083D1220
	.incbin "assets/sprites/bank7/palettes/15_gbp.gbapal"
dSpriteBank7Palette16: @ 083D1240
	.incbin "assets/sprites/bank7/palettes/16.gbapal"
dSpriteBank7GameBoyPlayerPalette16: @ 083D1260
	.incbin "assets/sprites/bank7/palettes/16_gbp.gbapal"
dSpriteBank7Palette17: @ 083D1280
	.incbin "assets/sprites/bank7/palettes/17.gbapal"
dSpriteBank7GameBoyPlayerPalette17: @ 083D12A0
	.incbin "assets/sprites/bank7/palettes/17_gbp.gbapal"
dSpriteBank7Palette18: @ 083D12C0
	.incbin "assets/sprites/bank7/palettes/18.gbapal"
dSpriteBank7GameBoyPlayerPalette18: @ 083D12E0
	.incbin "assets/sprites/bank7/palettes/18_gbp.gbapal"
dSpriteBank7Palette19: @ 083D1300
	.incbin "assets/sprites/bank7/palettes/19.gbapal"
dSpriteBank7GameBoyPlayerPalette19: @ 083D1320
	.incbin "assets/sprites/bank7/palettes/19_gbp.gbapal"
dSpriteBank7Palette20: @ 083D1340
	.incbin "assets/sprites/bank7/palettes/20.gbapal"
dSpriteBank7GameBoyPlayerPalette20: @ 083D1360
	.incbin "assets/sprites/bank7/palettes/20_gbp.gbapal"
dSpriteBank7Palette21: @ 083D1380
	.incbin "assets/sprites/bank7/palettes/21.gbapal"
dSpriteBank7GameBoyPlayerPalette21: @ 083D13A0
	.incbin "assets/sprites/bank7/palettes/21_gbp.gbapal"
dSpriteBank7Palette22: @ 083D13C0
	.incbin "assets/sprites/bank7/palettes/22.gbapal"
dSpriteBank7GameBoyPlayerPalette22: @ 083D13E0
	.incbin "assets/sprites/bank7/palettes/22_gbp.gbapal"
dSpriteBank7Palette23: @ 083D1400
	.incbin "assets/sprites/bank7/palettes/23.gbapal"
dSpriteBank7GameBoyPlayerPalette23: @ 083D1420
	.incbin "assets/sprites/bank7/palettes/23_gbp.gbapal"
dSpriteBank7Palette24: @ 083D1440
	.incbin "assets/sprites/bank7/palettes/24.gbapal"
dSpriteBank7GameBoyPlayerPalette24: @ 083D1460
	.incbin "assets/sprites/bank7/palettes/24_gbp.gbapal"
dSpriteBank7Palette25: @ 083D1480
	.incbin "assets/sprites/bank7/palettes/25.gbapal"
dSpriteBank7GameBoyPlayerPalette25: @ 083D14A0
	.incbin "assets/sprites/bank7/palettes/25_gbp.gbapal"
dSpriteBank7Palette26: @ 083D14C0
	.incbin "assets/sprites/bank7/palettes/26.gbapal"
dSpriteBank7GameBoyPlayerPalette26: @ 083D14E0
	.incbin "assets/sprites/bank7/palettes/26_gbp.gbapal"
dSpriteBank7Palette27: @ 083D1500
	.incbin "assets/sprites/bank7/palettes/27.gbapal"
dSpriteBank7GameBoyPlayerPalette27: @ 083D1520
	.incbin "assets/sprites/bank7/palettes/27_gbp.gbapal"
dSpriteBank7Palette28: @ 083D1540
	.incbin "assets/sprites/bank7/palettes/28.gbapal"
dSpriteBank7GameBoyPlayerPalette28: @ 083D1560
	.incbin "assets/sprites/bank7/palettes/28_gbp.gbapal"
dSpriteBank7Palette29: @ 083D1580
	.incbin "assets/sprites/bank7/palettes/29.gbapal"
dSpriteBank7GameBoyPlayerPalette29: @ 083D15A0
	.incbin "assets/sprites/bank7/palettes/29_gbp.gbapal"
dSpriteBank7Palette30: @ 083D15C0
	.incbin "assets/sprites/bank7/palettes/30.gbapal"
dSpriteBank7GameBoyPlayerPalette30: @ 083D15E0
	.incbin "assets/sprites/bank7/palettes/30_gbp.gbapal"
dSpriteBank7Palette31: @ 083D1600
	.incbin "assets/sprites/bank7/palettes/31.gbapal"
dSpriteBank7GameBoyPlayerPalette31: @ 083D1620
	.incbin "assets/sprites/bank7/palettes/31_gbp.gbapal"
dSpriteBank7Palette32: @ 083D1640
	.incbin "assets/sprites/bank7/palettes/32.gbapal"
dSpriteBank7GameBoyPlayerPalette32: @ 083D1660
	.incbin "assets/sprites/bank7/palettes/32_gbp.gbapal"
dSpriteBank7Palette33: @ 083D1680
	.incbin "assets/sprites/bank7/palettes/33.gbapal"
dSpriteBank7GameBoyPlayerPalette33: @ 083D16A0
	.incbin "assets/sprites/bank7/palettes/33_gbp.gbapal"
dSpriteBank7Palette34: @ 083D16C0
	.incbin "assets/sprites/bank7/palettes/34.gbapal"
dSpriteBank7GameBoyPlayerPalette34: @ 083D16E0
	.incbin "assets/sprites/bank7/palettes/34_gbp.gbapal"
dSpriteBank7Palette35: @ 083D1700
	.incbin "assets/sprites/bank7/palettes/35.gbapal"
dSpriteBank7GameBoyPlayerPalette35: @ 083D1720
	.incbin "assets/sprites/bank7/palettes/35_gbp.gbapal"
dSpriteBank7Palette36: @ 083D1740
	.incbin "assets/sprites/bank7/palettes/36.gbapal"
dSpriteBank7GameBoyPlayerPalette36: @ 083D1760
	.incbin "assets/sprites/bank7/palettes/36_gbp.gbapal"
dSpriteBank7Palette37: @ 083D1780
	.incbin "assets/sprites/bank7/palettes/37.gbapal"
dSpriteBank7GameBoyPlayerPalette37: @ 083D17A0
	.incbin "assets/sprites/bank7/palettes/37_gbp.gbapal"
dSpriteBank7Palette38: @ 083D17C0
	.incbin "assets/sprites/bank7/palettes/38.gbapal"
dSpriteBank7GameBoyPlayerPalette38: @ 083D17E0
	.incbin "assets/sprites/bank7/palettes/38_gbp.gbapal"
dSpriteBank7Palette39: @ 083D1800
	.incbin "assets/sprites/bank7/palettes/39.gbapal"
dSpriteBank7GameBoyPlayerPalette39: @ 083D1820
	.incbin "assets/sprites/bank7/palettes/39_gbp.gbapal"
dSpriteBank7Palette40: @ 083D1840
	.incbin "assets/sprites/bank7/palettes/40.gbapal"
dSpriteBank7GameBoyPlayerPalette40: @ 083D1860
	.incbin "assets/sprites/bank7/palettes/40_gbp.gbapal"
dSpriteBank7Palette41: @ 083D1880
	.incbin "assets/sprites/bank7/palettes/41.gbapal"
dSpriteBank7GameBoyPlayerPalette41: @ 083D18A0
	.incbin "assets/sprites/bank7/palettes/41_gbp.gbapal"
dSpriteBank7Palette42: @ 083D18C0
	.incbin "assets/sprites/bank7/palettes/42.gbapal"
dSpriteBank7GameBoyPlayerPalette42: @ 083D18E0
	.incbin "assets/sprites/bank7/palettes/42_gbp.gbapal"
dSpriteBank7Palette43: @ 083D1900
	.incbin "assets/sprites/bank7/palettes/43.gbapal"
dSpriteBank7GameBoyPlayerPalette43: @ 083D1920
	.incbin "assets/sprites/bank7/palettes/43_gbp.gbapal"
dSpriteBank7Palette44: @ 083D1940
	.incbin "assets/sprites/bank7/palettes/44.gbapal"
dSpriteBank7GameBoyPlayerPalette44: @ 083D1960
	.incbin "assets/sprites/bank7/palettes/44_gbp.gbapal"
dSpriteBank7Palette45: @ 083D1980
	.incbin "assets/sprites/bank7/palettes/45.gbapal"
dSpriteBank7GameBoyPlayerPalette45: @ 083D19A0
	.incbin "assets/sprites/bank7/palettes/45_gbp.gbapal"
dSpriteBank7Palette46: @ 083D19C0
	.incbin "assets/sprites/bank7/palettes/46.gbapal"
dSpriteBank7GameBoyPlayerPalette46: @ 083D19E0
	.incbin "assets/sprites/bank7/palettes/46_gbp.gbapal"
dSpriteBank7Palette47: @ 083D1A00
	.incbin "assets/sprites/bank7/palettes/47.gbapal"
dSpriteBank7GameBoyPlayerPalette47: @ 083D1A20
	.incbin "assets/sprites/bank7/palettes/47_gbp.gbapal"
dSpriteBank7Palette48: @ 083D1A40
	.incbin "assets/sprites/bank7/palettes/48.gbapal"
dSpriteBank7GameBoyPlayerPalette48: @ 083D1A60
	.incbin "assets/sprites/bank7/palettes/48_gbp.gbapal"
dSpriteBank7Palette49: @ 083D1A80
	.incbin "assets/sprites/bank7/palettes/49.gbapal"
dSpriteBank7GameBoyPlayerPalette49: @ 083D1AA0
	.incbin "assets/sprites/bank7/palettes/49_gbp.gbapal"
dSpriteBank7Palette50: @ 083D1AC0
	.incbin "assets/sprites/bank7/palettes/50.gbapal"
dSpriteBank7GameBoyPlayerPalette50: @ 083D1AE0
	.incbin "assets/sprites/bank7/palettes/50_gbp.gbapal"
dSpriteBank7Palette51: @ 083D1B00
	.incbin "assets/sprites/bank7/palettes/51.gbapal"
dSpriteBank7GameBoyPlayerPalette51: @ 083D1B20
	.incbin "assets/sprites/bank7/palettes/51_gbp.gbapal"
dSpriteBank7Palette52: @ 083D1B40
	.incbin "assets/sprites/bank7/palettes/52.gbapal"
dSpriteBank7GameBoyPlayerPalette52: @ 083D1B60
	.incbin "assets/sprites/bank7/palettes/52_gbp.gbapal"
dSpriteBank7Palette53: @ 083D1B80
	.incbin "assets/sprites/bank7/palettes/53.gbapal"
dSpriteBank7GameBoyPlayerPalette53: @ 083D1BA0
	.incbin "assets/sprites/bank7/palettes/53_gbp.gbapal"
dSpriteBank7Palette54: @ 083D1BC0
	.incbin "assets/sprites/bank7/palettes/54.gbapal"
dSpriteBank7GameBoyPlayerPalette54: @ 083D1BE0
	.incbin "assets/sprites/bank7/palettes/54_gbp.gbapal"
dSpriteBank7Palette55: @ 083D1C00
	.incbin "assets/sprites/bank7/palettes/55.gbapal"
dSpriteBank7GameBoyPlayerPalette55: @ 083D1C20
	.incbin "assets/sprites/bank7/palettes/55_gbp.gbapal"
dSpriteBank7Palette56: @ 083D1C40
	.incbin "assets/sprites/bank7/palettes/56.gbapal"
dSpriteBank7GameBoyPlayerPalette56: @ 083D1CC0
	.incbin "assets/sprites/bank7/palettes/56_gbp.gbapal"
dSpriteBank7Palette57: @ 083D1D40
	.incbin "assets/sprites/bank7/palettes/57.gbapal"
dSpriteBank7GameBoyPlayerPalette57: @ 083D1D60
	.incbin "assets/sprites/bank7/palettes/57_gbp.gbapal"
dSpriteBank7Palette58: @ 083D1D80
	.incbin "assets/sprites/bank7/palettes/58.gbapal"
dSpriteBank7GameBoyPlayerPalette58: @ 083D1DA0
	.incbin "assets/sprites/bank7/palettes/58_gbp.gbapal"
dSpriteBank7Palette59: @ 083D1DC0
	.incbin "assets/sprites/bank7/palettes/59.gbapal"
dSpriteBank7GameBoyPlayerPalette59: @ 083D1DE0
	.incbin "assets/sprites/bank7/palettes/59_gbp.gbapal"
dSpriteBank7Palette60: @ 083D1E00
	.incbin "assets/sprites/bank7/palettes/60.gbapal"
dSpriteBank7GameBoyPlayerPalette60: @ 083D1E20
	.incbin "assets/sprites/bank7/palettes/60_gbp.gbapal"
dSpriteBank7Palette61: @ 083D1E40
	.incbin "assets/sprites/bank7/palettes/61.gbapal"
dSpriteBank7GameBoyPlayerPalette61: @ 083D1E60
	.incbin "assets/sprites/bank7/palettes/61_gbp.gbapal"
dSpriteBank7Palette62: @ 083D1E80
	.incbin "assets/sprites/bank7/palettes/62.gbapal"
dSpriteBank7GameBoyPlayerPalette62: @ 083D1EA0
	.incbin "assets/sprites/bank7/palettes/62_gbp.gbapal"
dSpriteBank7Palette63: @ 083D1EC0
	.incbin "assets/sprites/bank7/palettes/63.gbapal"
dSpriteBank7GameBoyPlayerPalette63: @ 083D1EE0
	.incbin "assets/sprites/bank7/palettes/63_gbp.gbapal"
dSpriteBank7Palette64: @ 083D1F00
	.incbin "assets/sprites/bank7/palettes/64.gbapal"
dSpriteBank7GameBoyPlayerPalette64: @ 083D1F20
	.incbin "assets/sprites/bank7/palettes/64_gbp.gbapal"
dSpriteBank7Palette65: @ 083D1F40
	.incbin "assets/sprites/bank7/palettes/65.gbapal"
dSpriteBank7GameBoyPlayerPalette65: @ 083D1F60
	.incbin "assets/sprites/bank7/palettes/65_gbp.gbapal"
dSpriteBank7Palette66: @ 083D1F80
	.incbin "assets/sprites/bank7/palettes/66.gbapal"
dSpriteBank7GameBoyPlayerPalette66: @ 083D1FA0
	.incbin "assets/sprites/bank7/palettes/66_gbp.gbapal"
dSpriteBank7Palette67: @ 083D1FC0
	.incbin "assets/sprites/bank7/palettes/67.gbapal"
dSpriteBank7GameBoyPlayerPalette67: @ 083D1FE0
	.incbin "assets/sprites/bank7/palettes/67_gbp.gbapal"
dSpriteBank7Palette68: @ 083D2000
	.incbin "assets/sprites/bank7/palettes/68.gbapal"
dSpriteBank7GameBoyPlayerPalette68: @ 083D2020
	.incbin "assets/sprites/bank7/palettes/68_gbp.gbapal"
dSpriteBank7Palette69: @ 083D2040
	.incbin "assets/sprites/bank7/palettes/69.gbapal"
dSpriteBank7GameBoyPlayerPalette69: @ 083D2060
	.incbin "assets/sprites/bank7/palettes/69_gbp.gbapal"
dSpriteBank7Palette70: @ 083D2080
	.incbin "assets/sprites/bank7/palettes/70.gbapal"
dSpriteBank7GameBoyPlayerPalette70: @ 083D20A0
	.incbin "assets/sprites/bank7/palettes/70_gbp.gbapal"
dSpriteBank7Palette71: @ 083D20C0
	.incbin "assets/sprites/bank7/palettes/71.gbapal"
dSpriteBank7GameBoyPlayerPalette71: @ 083D20E0
	.incbin "assets/sprites/bank7/palettes/71_gbp.gbapal"
dSpriteBank7Palette72: @ 083D2100
	.incbin "assets/sprites/bank7/palettes/72.gbapal"
dSpriteBank7GameBoyPlayerPalette72: @ 083D2120
	.incbin "assets/sprites/bank7/palettes/72_gbp.gbapal"
dSpriteBank7Palette73: @ 083D2140
	.incbin "assets/sprites/bank7/palettes/73.gbapal"
dSpriteBank7GameBoyPlayerPalette73: @ 083D2160
	.incbin "assets/sprites/bank7/palettes/73_gbp.gbapal"
dSpriteBank7Palette74: @ 083D2180
	.incbin "assets/sprites/bank7/palettes/74.gbapal"
dSpriteBank7GameBoyPlayerPalette74: @ 083D21A0
	.incbin "assets/sprites/bank7/palettes/74_gbp.gbapal"
dSpriteBank7Palette75: @ 083D21C0
	.incbin "assets/sprites/bank7/palettes/75.gbapal"
dSpriteBank7GameBoyPlayerPalette75: @ 083D21E0
	.incbin "assets/sprites/bank7/palettes/75_gbp.gbapal"
dSpriteBank7Palette76: @ 083D2200
	.incbin "assets/sprites/bank7/palettes/76.gbapal"
dSpriteBank7GameBoyPlayerPalette76: @ 083D2220
	.incbin "assets/sprites/bank7/palettes/76_gbp.gbapal"
dSpriteBank7Palette77: @ 083D2240
	.incbin "assets/sprites/bank7/palettes/77.gbapal"
dSpriteBank7GameBoyPlayerPalette77: @ 083D2260
	.incbin "assets/sprites/bank7/palettes/77_gbp.gbapal"
dSpriteBank7Palette78: @ 083D2280
	.incbin "assets/sprites/bank7/palettes/78.gbapal"
dSpriteBank7GameBoyPlayerPalette78: @ 083D22A0
	.incbin "assets/sprites/bank7/palettes/78_gbp.gbapal"
dSpriteBank7Palette79: @ 083D22C0
	.incbin "assets/sprites/bank7/palettes/79.gbapal"
dSpriteBank7GameBoyPlayerPalette79: @ 083D22E0
	.incbin "assets/sprites/bank7/palettes/79_gbp.gbapal"
dSpriteBank7Palette80: @ 083D2300
	.incbin "assets/sprites/bank7/palettes/80.gbapal"
dSpriteBank7GameBoyPlayerPalette80: @ 083D2320
	.incbin "assets/sprites/bank7/palettes/80_gbp.gbapal"
dSpriteBank7Palette81: @ 083D2340
	.incbin "assets/sprites/bank7/palettes/81.gbapal"
dSpriteBank7GameBoyPlayerPalette81: @ 083D2360
	.incbin "assets/sprites/bank7/palettes/81_gbp.gbapal"
dSpriteBank7Palette82: @ 083D2380
	.incbin "assets/sprites/bank7/palettes/82.gbapal"
dSpriteBank7GameBoyPlayerPalette82: @ 083D23A0
	.incbin "assets/sprites/bank7/palettes/82_gbp.gbapal"
dSpriteBank7Palette83: @ 083D23C0
	.incbin "assets/sprites/bank7/palettes/83.gbapal"
dSpriteBank7GameBoyPlayerPalette83: @ 083D23E0
	.incbin "assets/sprites/bank7/palettes/83_gbp.gbapal"
dSpriteBank7Palette84: @ 083D2400
	.incbin "assets/sprites/bank7/palettes/84.gbapal"
dSpriteBank7GameBoyPlayerPalette84: @ 083D2420
	.incbin "assets/sprites/bank7/palettes/84_gbp.gbapal"
dSpriteBank7Palette85: @ 083D2440
	.incbin "assets/sprites/bank7/palettes/85.gbapal"
dSpriteBank7GameBoyPlayerPalette85: @ 083D2460
	.incbin "assets/sprites/bank7/palettes/85_gbp.gbapal"
dSpriteBank7Palette86: @ 083D2480
	.incbin "assets/sprites/bank7/palettes/86.gbapal"
dSpriteBank7GameBoyPlayerPalette86: @ 083D24A0
	.incbin "assets/sprites/bank7/palettes/86_gbp.gbapal"
dSpriteBank7Palette87: @ 083D24C0
	.incbin "assets/sprites/bank7/palettes/87.gbapal"
dSpriteBank7GameBoyPlayerPalette87: @ 083D24E0
	.incbin "assets/sprites/bank7/palettes/87_gbp.gbapal"
dSpriteBank7Palette88: @ 083D2500
	.incbin "assets/sprites/bank7/palettes/88.gbapal"
dSpriteBank7GameBoyPlayerPalette88: @ 083D2520
	.incbin "assets/sprites/bank7/palettes/88_gbp.gbapal"
dSpriteBank7Palette89: @ 083D2540
	.incbin "assets/sprites/bank7/palettes/89.gbapal"
dSpriteBank7GameBoyPlayerPalette89: @ 083D2560
	.incbin "assets/sprites/bank7/palettes/89_gbp.gbapal"
dSpriteBank7Palette90: @ 083D2580
	.incbin "assets/sprites/bank7/palettes/90.gbapal"
dSpriteBank7GameBoyPlayerPalette90: @ 083D25A0
	.incbin "assets/sprites/bank7/palettes/90_gbp.gbapal"
dSpriteBank7Palette91: @ 083D25C0
	.incbin "assets/sprites/bank7/palettes/91.gbapal"
dSpriteBank7GameBoyPlayerPalette91: @ 083D25E0
	.incbin "assets/sprites/bank7/palettes/91_gbp.gbapal"
dSpriteBank7Palette92: @ 083D2600
	.incbin "assets/sprites/bank7/palettes/92.gbapal"
dSpriteBank7GameBoyPlayerPalette92: @ 083D2620
	.incbin "assets/sprites/bank7/palettes/92_gbp.gbapal"
dSpriteBank7Palette93: @ 083D2640
	.incbin "assets/sprites/bank7/palettes/93.gbapal"
dSpriteBank7GameBoyPlayerPalette93: @ 083D2660
	.incbin "assets/sprites/bank7/palettes/93_gbp.gbapal"
dSpriteBank7Palette94: @ 083D2680
	.incbin "assets/sprites/bank7/palettes/94.gbapal"
dSpriteBank7GameBoyPlayerPalette94: @ 083D26A0
	.incbin "assets/sprites/bank7/palettes/94_gbp.gbapal"
dSpriteBank7Palette95: @ 083D26C0
	.incbin "assets/sprites/bank7/palettes/95.gbapal"
dSpriteBank7GameBoyPlayerPalette95: @ 083D26E0
	.incbin "assets/sprites/bank7/palettes/95_gbp.gbapal"
dSpriteBank7Palette96: @ 083D2700
	.incbin "assets/sprites/bank7/palettes/96.gbapal"
dSpriteBank7GameBoyPlayerPalette96: @ 083D2720
	.incbin "assets/sprites/bank7/palettes/96_gbp.gbapal"
dSpriteBank7Palette97: @ 083D2740
	.incbin "assets/sprites/bank7/palettes/97.gbapal"
dSpriteBank7GameBoyPlayerPalette97: @ 083D2760
	.incbin "assets/sprites/bank7/palettes/97_gbp.gbapal"
dSpriteBank7Palette98: @ 083D2780
	.incbin "assets/sprites/bank7/palettes/98.gbapal"
dSpriteBank7GameBoyPlayerPalette98: @ 083D27A0
	.incbin "assets/sprites/bank7/palettes/98_gbp.gbapal"
dSpriteBank7Palette99: @ 083D27C0
	.incbin "assets/sprites/bank7/palettes/99.gbapal"
dSpriteBank7GameBoyPlayerPalette99: @ 083D2820
	.incbin "assets/sprites/bank7/palettes/99_gbp.gbapal"
dSpriteBank7Palette100: @ 083D2880
	.incbin "assets/sprites/bank7/palettes/100.gbapal"
dSpriteBank7GameBoyPlayerPalette100: @ 083D28E0
	.incbin "assets/sprites/bank7/palettes/100_gbp.gbapal"
dSpriteBank7Palette101: @ 083D2940
	.incbin "assets/sprites/bank7/palettes/101.gbapal"
dSpriteBank7GameBoyPlayerPalette101: @ 083D29A0
	.incbin "assets/sprites/bank7/palettes/101_gbp.gbapal"
dSpriteBank7Palette102: @ 083D2A00
	.incbin "assets/sprites/bank7/palettes/102.gbapal"
dSpriteBank7GameBoyPlayerPalette102: @ 083D2A20
	.incbin "assets/sprites/bank7/palettes/102_gbp.gbapal"
dSpriteBank7Palette103: @ 083D2A40
	.incbin "assets/sprites/bank7/palettes/103.gbapal"
dSpriteBank7GameBoyPlayerPalette103: @ 083D2A60
	.incbin "assets/sprites/bank7/palettes/103_gbp.gbapal"
dSpriteBank7Palette104: @ 083D2A80
	.incbin "assets/sprites/bank7/palettes/104.gbapal"
dSpriteBank7GameBoyPlayerPalette104: @ 083D2AA0
	.incbin "assets/sprites/bank7/palettes/104_gbp.gbapal"
dSpriteBank7Palette105: @ 083D2AC0
	.incbin "assets/sprites/bank7/palettes/105.gbapal"
dSpriteBank7GameBoyPlayerPalette105: @ 083D2AE0
	.incbin "assets/sprites/bank7/palettes/105_gbp.gbapal"
dSpriteBank7Palette106: @ 083D2B00
	.incbin "assets/sprites/bank7/palettes/106.gbapal"
dSpriteBank7GameBoyPlayerPalette106: @ 083D2B20
	.incbin "assets/sprites/bank7/palettes/106_gbp.gbapal"
dSpriteBank7Palette107: @ 083D2B40
	.incbin "assets/sprites/bank7/palettes/107.gbapal"
dSpriteBank7GameBoyPlayerPalette107: @ 083D2B60
	.incbin "assets/sprites/bank7/palettes/107_gbp.gbapal"
dSpriteBank7Palette108: @ 083D2B80
	.incbin "assets/sprites/bank7/palettes/108.gbapal"
dSpriteBank7GameBoyPlayerPalette108: @ 083D2C00
	.incbin "assets/sprites/bank7/palettes/108_gbp.gbapal"
dSpriteBank7Palette109: @ 083D2C80
	.incbin "assets/sprites/bank7/palettes/109.gbapal"
dSpriteBank7GameBoyPlayerPalette109: @ 083D2CA0
	.incbin "assets/sprites/bank7/palettes/109_gbp.gbapal"
dSpriteBank7Palette110: @ 083D2CC0
	.incbin "assets/sprites/bank7/palettes/110.gbapal"
dSpriteBank7GameBoyPlayerPalette110: @ 083D2CE0
	.incbin "assets/sprites/bank7/palettes/110_gbp.gbapal"
dSpriteBank7Palette111: @ 083D2D00
	.incbin "assets/sprites/bank7/palettes/111.gbapal"
dSpriteBank7GameBoyPlayerPalette111: @ 083D2D20
	.incbin "assets/sprites/bank7/palettes/111_gbp.gbapal"
dSpriteBank7Palette112: @ 083D2D40
	.incbin "assets/sprites/bank7/palettes/112.gbapal"
dSpriteBank7GameBoyPlayerPalette112: @ 083D2D60
	.incbin "assets/sprites/bank7/palettes/112_gbp.gbapal"
dSpriteBank7Palette113: @ 083D2D80
	.incbin "assets/sprites/bank7/palettes/113.gbapal"
dSpriteBank7GameBoyPlayerPalette113: @ 083D2DA0
	.incbin "assets/sprites/bank7/palettes/113_gbp.gbapal"
dSpriteBank7Palette114: @ 083D2DC0
	.incbin "assets/sprites/bank7/palettes/114.gbapal"
dSpriteBank7GameBoyPlayerPalette114: @ 083D2DE0
	.incbin "assets/sprites/bank7/palettes/114_gbp.gbapal"
dSpriteBank7Palette115: @ 083D2E00
	.incbin "assets/sprites/bank7/palettes/115.gbapal"
dSpriteBank7GameBoyPlayerPalette115: @ 083D2E20
	.incbin "assets/sprites/bank7/palettes/115_gbp.gbapal"
dSpriteBank7Palette116: @ 083D2E40
	.incbin "assets/sprites/bank7/palettes/116.gbapal"
dSpriteBank7GameBoyPlayerPalette116: @ 083D2E60
	.incbin "assets/sprites/bank7/palettes/116_gbp.gbapal"
dSpriteBank7Palette117: @ 083D2E80
	.incbin "assets/sprites/bank7/palettes/117.gbapal"
dSpriteBank7GameBoyPlayerPalette117: @ 083D2EA0
	.incbin "assets/sprites/bank7/palettes/117_gbp.gbapal"
dSpriteBank7Palette118: @ 083D2EC0
	.incbin "assets/sprites/bank7/palettes/118.gbapal"
dSpriteBank7GameBoyPlayerPalette118: @ 083D2EE0
	.incbin "assets/sprites/bank7/palettes/118_gbp.gbapal"
dSpriteBank7Palette119: @ 083D2F00
	.incbin "assets/sprites/bank7/palettes/119.gbapal"
dSpriteBank7GameBoyPlayerPalette119: @ 083D2F20
	.incbin "assets/sprites/bank7/palettes/119_gbp.gbapal"
dSpriteBank7Palette120: @ 083D2F40
	.incbin "assets/sprites/bank7/palettes/120.gbapal"
dSpriteBank7GameBoyPlayerPalette120: @ 083D2F60
	.incbin "assets/sprites/bank7/palettes/120_gbp.gbapal"
dSpriteBank7Palette121: @ 083D2F80
	.incbin "assets/sprites/bank7/palettes/121.gbapal"
dSpriteBank7GameBoyPlayerPalette121: @ 083D2FA0
	.incbin "assets/sprites/bank7/palettes/121_gbp.gbapal"
dSpriteBank7Palette122: @ 083D2FC0
	.incbin "assets/sprites/bank7/palettes/122.gbapal"
dSpriteBank7GameBoyPlayerPalette122: @ 083D2FE0
	.incbin "assets/sprites/bank7/palettes/122_gbp.gbapal"
dSpriteBank7Palette123: @ 083D3000
	.incbin "assets/sprites/bank7/palettes/123.gbapal"
dSpriteBank7GameBoyPlayerPalette123: @ 083D3020
	.incbin "assets/sprites/bank7/palettes/123_gbp.gbapal"
dSpriteBank7Palette124: @ 083D3040
	.incbin "assets/sprites/bank7/palettes/124.gbapal"
dSpriteBank7GameBoyPlayerPalette124: @ 083D3060
	.incbin "assets/sprites/bank7/palettes/124_gbp.gbapal"
dSpriteBank7Palette125: @ 083D3080
	.incbin "assets/sprites/bank7/palettes/125.gbapal"
dSpriteBank7GameBoyPlayerPalette125: @ 083D30A0
	.incbin "assets/sprites/bank7/palettes/125_gbp.gbapal"
dSpriteBank7Palette126: @ 083D30C0
	.incbin "assets/sprites/bank7/palettes/126.gbapal"
dSpriteBank7GameBoyPlayerPalette126: @ 083D30E0
	.incbin "assets/sprites/bank7/palettes/126_gbp.gbapal"
dSpriteBank7Palette127: @ 083D3100
	.incbin "assets/sprites/bank7/palettes/127.gbapal"
dSpriteBank7GameBoyPlayerPalette127: @ 083D3120
	.incbin "assets/sprites/bank7/palettes/127_gbp.gbapal"
dSpriteBank7Palette128: @ 083D3140
	.incbin "assets/sprites/bank7/palettes/128.gbapal"
dSpriteBank7GameBoyPlayerPalette128: @ 083D3160
	.incbin "assets/sprites/bank7/palettes/128_gbp.gbapal"
dSpriteBank7Palette129: @ 083D3180
	.incbin "assets/sprites/bank7/palettes/129.gbapal"
dSpriteBank7GameBoyPlayerPalette129: @ 083D31A0
	.incbin "assets/sprites/bank7/palettes/129_gbp.gbapal"
dSpriteBank7Palette130: @ 083D31C0
	.incbin "assets/sprites/bank7/palettes/130.gbapal"
dSpriteBank7GameBoyPlayerPalette130: @ 083D31E0
	.incbin "assets/sprites/bank7/palettes/130_gbp.gbapal"
dSpriteBank7Palette131: @ 083D3200
	.incbin "assets/sprites/bank7/palettes/131.gbapal"
dSpriteBank7GameBoyPlayerPalette131: @ 083D3220
	.incbin "assets/sprites/bank7/palettes/131_gbp.gbapal"
dSpriteBank7Palette132: @ 083D3240
	.incbin "assets/sprites/bank7/palettes/132.gbapal"
dSpriteBank7GameBoyPlayerPalette132: @ 083D3260
	.incbin "assets/sprites/bank7/palettes/132_gbp.gbapal"
dSpriteBank7Palette133: @ 083D3280
	.incbin "assets/sprites/bank7/palettes/133.gbapal"
dSpriteBank7GameBoyPlayerPalette133: @ 083D32A0
	.incbin "assets/sprites/bank7/palettes/133_gbp.gbapal"
dSpriteBank7Palette134: @ 083D32C0
	.incbin "assets/sprites/bank7/palettes/134.gbapal"
dSpriteBank7GameBoyPlayerPalette134: @ 083D32E0
	.incbin "assets/sprites/bank7/palettes/134_gbp.gbapal"
dSpriteBank7Palette135: @ 083D3300
	.incbin "assets/sprites/bank7/palettes/135.gbapal"
dSpriteBank7GameBoyPlayerPalette135: @ 083D3320
	.incbin "assets/sprites/bank7/palettes/135_gbp.gbapal"
dSpriteBank7Palette136: @ 083D3340
	.incbin "assets/sprites/bank7/palettes/136.gbapal"
dSpriteBank7GameBoyPlayerPalette136: @ 083D3360
	.incbin "assets/sprites/bank7/palettes/136_gbp.gbapal"
dSpriteBank7Palette137: @ 083D3380
	.incbin "assets/sprites/bank7/palettes/137.gbapal"
dSpriteBank7GameBoyPlayerPalette137: @ 083D33A0
	.incbin "assets/sprites/bank7/palettes/137_gbp.gbapal"
dSpriteBank7Palette138: @ 083D33C0
	.incbin "assets/sprites/bank7/palettes/138.gbapal"
dSpriteBank7GameBoyPlayerPalette138: @ 083D33E0
	.incbin "assets/sprites/bank7/palettes/138_gbp.gbapal"
dSpriteBank7Palette139: @ 083D3400
	.incbin "assets/sprites/bank7/palettes/139.gbapal"
dSpriteBank7GameBoyPlayerPalette139: @ 083D3420
	.incbin "assets/sprites/bank7/palettes/139_gbp.gbapal"
dSpriteBank7Palette140: @ 083D3440
	.incbin "assets/sprites/bank7/palettes/140.gbapal"
dSpriteBank7GameBoyPlayerPalette140: @ 083D3460
	.incbin "assets/sprites/bank7/palettes/140_gbp.gbapal"
dSpriteBank7Palette141: @ 083D3480
	.incbin "assets/sprites/bank7/palettes/141.gbapal"
dSpriteBank7GameBoyPlayerPalette141: @ 083D34A0
	.incbin "assets/sprites/bank7/palettes/141_gbp.gbapal"
dSpriteBank7Palette142: @ 083D34C0
	.incbin "assets/sprites/bank7/palettes/142.gbapal"
dSpriteBank7GameBoyPlayerPalette142: @ 083D34E0
	.incbin "assets/sprites/bank7/palettes/142_gbp.gbapal"
dSpriteBank7Palette143: @ 083D3500
	.incbin "assets/sprites/bank7/palettes/143.gbapal"
dSpriteBank7GameBoyPlayerPalette143: @ 083D3520
	.incbin "assets/sprites/bank7/palettes/143_gbp.gbapal"
dSpriteBank7Palette144: @ 083D3540
	.incbin "assets/sprites/bank7/palettes/144.gbapal"
dSpriteBank7GameBoyPlayerPalette144: @ 083D3560
	.incbin "assets/sprites/bank7/palettes/144_gbp.gbapal"
dSpriteBank7Palette145: @ 083D3580
	.incbin "assets/sprites/bank7/palettes/145.gbapal"
dSpriteBank7GameBoyPlayerPalette145: @ 083D35A0
	.incbin "assets/sprites/bank7/palettes/145_gbp.gbapal"
dSpriteBank7Palette146: @ 083D35C0
	.incbin "assets/sprites/bank7/palettes/146.gbapal"
dSpriteBank7GameBoyPlayerPalette146: @ 083D35E0
	.incbin "assets/sprites/bank7/palettes/146_gbp.gbapal"
dSpriteBank7Palette147: @ 083D3600
	.incbin "assets/sprites/bank7/palettes/147.gbapal"
dSpriteBank7GameBoyPlayerPalette147: @ 083D3620
	.incbin "assets/sprites/bank7/palettes/147_gbp.gbapal"
dSpriteBank7Palette148: @ 083D3640
	.incbin "assets/sprites/bank7/palettes/148.gbapal"
dSpriteBank7GameBoyPlayerPalette148: @ 083D3660
	.incbin "assets/sprites/bank7/palettes/148_gbp.gbapal"
dSpriteBank7Palette149: @ 083D3680
	.incbin "assets/sprites/bank7/palettes/149.gbapal"
dSpriteBank7GameBoyPlayerPalette149: @ 083D36A0
	.incbin "assets/sprites/bank7/palettes/149_gbp.gbapal"
dSpriteBank7Palette150: @ 083D36C0
	.incbin "assets/sprites/bank7/palettes/150.gbapal"
dSpriteBank7GameBoyPlayerPalette150: @ 083D36E0
	.incbin "assets/sprites/bank7/palettes/150_gbp.gbapal"
dSpriteBank7Palette151: @ 083D3700
	.incbin "assets/sprites/bank7/palettes/151.gbapal"
dSpriteBank7GameBoyPlayerPalette151: @ 083D3720
	.incbin "assets/sprites/bank7/palettes/151_gbp.gbapal"
dSpriteBank7Palette152: @ 083D3740
	.incbin "assets/sprites/bank7/palettes/152.gbapal"
dSpriteBank7GameBoyPlayerPalette152: @ 083D3760
	.incbin "assets/sprites/bank7/palettes/152_gbp.gbapal"
dSpriteBank7Palette153: @ 083D3780
	.incbin "assets/sprites/bank7/palettes/153.gbapal"
dSpriteBank7GameBoyPlayerPalette153: @ 083D37A0
	.incbin "assets/sprites/bank7/palettes/153_gbp.gbapal"
dSpriteBank7Palette154: @ 083D37C0
	.incbin "assets/sprites/bank7/palettes/154.gbapal"
dSpriteBank7GameBoyPlayerPalette154: @ 083D37E0
	.incbin "assets/sprites/bank7/palettes/154_gbp.gbapal"
dSpriteBank7Palette155: @ 083D3800
	.incbin "assets/sprites/bank7/palettes/155.gbapal"
dSpriteBank7GameBoyPlayerPalette155: @ 083D3820
	.incbin "assets/sprites/bank7/palettes/155_gbp.gbapal"
dSpriteBank7Palette156: @ 083D3840
	.incbin "assets/sprites/bank7/palettes/156.gbapal"
dSpriteBank7GameBoyPlayerPalette156: @ 083D3860
	.incbin "assets/sprites/bank7/palettes/156_gbp.gbapal"
dSpriteBank7Palette157: @ 083D3880
	.incbin "assets/sprites/bank7/palettes/157.gbapal"
dSpriteBank7GameBoyPlayerPalette157: @ 083D38A0
	.incbin "assets/sprites/bank7/palettes/157_gbp.gbapal"
dSpriteBank7Palette158: @ 083D38C0
	.incbin "assets/sprites/bank7/palettes/158.gbapal"
dSpriteBank7GameBoyPlayerPalette158: @ 083D38E0
	.incbin "assets/sprites/bank7/palettes/158_gbp.gbapal"
dSpriteBank7Palette159: @ 083D3900
	.incbin "assets/sprites/bank7/palettes/159.gbapal"
dSpriteBank7GameBoyPlayerPalette159: @ 083D3920
	.incbin "assets/sprites/bank7/palettes/159_gbp.gbapal"
dSpriteBank7Palette160: @ 083D3940
	.incbin "assets/sprites/bank7/palettes/160.gbapal"
dSpriteBank7GameBoyPlayerPalette160: @ 083D3960
	.incbin "assets/sprites/bank7/palettes/160_gbp.gbapal"
dSpriteBank7Palette161: @ 083D3980
	.incbin "assets/sprites/bank7/palettes/161.gbapal"
dSpriteBank7GameBoyPlayerPalette161: @ 083D39A0
	.incbin "assets/sprites/bank7/palettes/161_gbp.gbapal"
dSpriteBank7Palette162: @ 083D39C0
	.incbin "assets/sprites/bank7/palettes/162.gbapal"
dSpriteBank7GameBoyPlayerPalette162: @ 083D39E0
	.incbin "assets/sprites/bank7/palettes/162_gbp.gbapal"
dSpriteBank7Palette163: @ 083D3A00
	.incbin "assets/sprites/bank7/palettes/163.gbapal"
dSpriteBank7GameBoyPlayerPalette163: @ 083D3A20
	.incbin "assets/sprites/bank7/palettes/163_gbp.gbapal"
dSpriteBank7Palette164: @ 083D3A40
	.incbin "assets/sprites/bank7/palettes/164.gbapal"
dSpriteBank7GameBoyPlayerPalette164: @ 083D3A60
	.incbin "assets/sprites/bank7/palettes/164_gbp.gbapal"
dSpriteBank7Palette165: @ 083D3A80
	.incbin "assets/sprites/bank7/palettes/165.gbapal"
dSpriteBank7GameBoyPlayerPalette165: @ 083D3AA0
	.incbin "assets/sprites/bank7/palettes/165_gbp.gbapal"
dSpriteBank7Palette166: @ 083D3AC0
	.incbin "assets/sprites/bank7/palettes/166.gbapal"
dSpriteBank7GameBoyPlayerPalette166: @ 083D3AE0
	.incbin "assets/sprites/bank7/palettes/166_gbp.gbapal"
dSpriteBank7Palette167: @ 083D3B00
	.incbin "assets/sprites/bank7/palettes/167.gbapal"
dSpriteBank7GameBoyPlayerPalette167: @ 083D3B20
	.incbin "assets/sprites/bank7/palettes/167_gbp.gbapal"
dSpriteBank7Palette168: @ 083D3B40
	.incbin "assets/sprites/bank7/palettes/168.gbapal"
dSpriteBank7GameBoyPlayerPalette168: @ 083D3B60
	.incbin "assets/sprites/bank7/palettes/168_gbp.gbapal"
dSpriteBank7Palette169: @ 083D3B80
	.incbin "assets/sprites/bank7/palettes/169.gbapal"
dSpriteBank7GameBoyPlayerPalette169: @ 083D3BA0
	.incbin "assets/sprites/bank7/palettes/169_gbp.gbapal"
dSpriteBank7Palette170: @ 083D3BC0
	.incbin "assets/sprites/bank7/palettes/170.gbapal"
dSpriteBank7GameBoyPlayerPalette170: @ 083D3BE0
	.incbin "assets/sprites/bank7/palettes/170_gbp.gbapal"
dSpriteBank7Palette171: @ 083D3C00
	.incbin "assets/sprites/bank7/palettes/171.gbapal"
dSpriteBank7GameBoyPlayerPalette171: @ 083D3C20
	.incbin "assets/sprites/bank7/palettes/171_gbp.gbapal"
dSpriteBank7Palette172: @ 083D3C40
	.incbin "assets/sprites/bank7/palettes/172.gbapal"
dSpriteBank7GameBoyPlayerPalette172: @ 083D3C60
	.incbin "assets/sprites/bank7/palettes/172_gbp.gbapal"
dSpriteBank7Palette173: @ 083D3C80
	.incbin "assets/sprites/bank7/palettes/173.gbapal"
dSpriteBank7GameBoyPlayerPalette173: @ 083D3CA0
	.incbin "assets/sprites/bank7/palettes/173_gbp.gbapal"
dSpriteBank7Palette174: @ 083D3CC0
	.incbin "assets/sprites/bank7/palettes/174.gbapal"
dSpriteBank7GameBoyPlayerPalette174: @ 083D3CE0
	.incbin "assets/sprites/bank7/palettes/174_gbp.gbapal"
dSpriteBank7Palette175: @ 083D3D00
	.incbin "assets/sprites/bank7/palettes/175.gbapal"
dSpriteBank7GameBoyPlayerPalette175: @ 083D3D20
	.incbin "assets/sprites/bank7/palettes/175_gbp.gbapal"
dSpriteBank7Palette176: @ 083D3D40
	.incbin "assets/sprites/bank7/palettes/176.gbapal"
dSpriteBank7GameBoyPlayerPalette176: @ 083D3D60
	.incbin "assets/sprites/bank7/palettes/176_gbp.gbapal"
dSpriteBank7Palette177: @ 083D3D80
	.incbin "assets/sprites/bank7/palettes/177.gbapal"
dSpriteBank7GameBoyPlayerPalette177: @ 083D3DC0
	.incbin "assets/sprites/bank7/palettes/177_gbp.gbapal"
dSpriteBank7Palette178: @ 083D3E00
	.incbin "assets/sprites/bank7/palettes/178.gbapal"
dSpriteBank7GameBoyPlayerPalette178: @ 083D3E20
	.incbin "assets/sprites/bank7/palettes/178_gbp.gbapal"
dSpriteBank7Palette179: @ 083D3E40
	.incbin "assets/sprites/bank7/palettes/179.gbapal"
dSpriteBank7GameBoyPlayerPalette179: @ 083D3E60
	.incbin "assets/sprites/bank7/palettes/179_gbp.gbapal"
dSpriteBank7Palette180: @ 083D3E80
	.incbin "assets/sprites/bank7/palettes/180.gbapal"
dSpriteBank7GameBoyPlayerPalette180: @ 083D3EA0
	.incbin "assets/sprites/bank7/palettes/180_gbp.gbapal"
dSpriteBank7Palette181: @ 083D3EC0
	.incbin "assets/sprites/bank7/palettes/181.gbapal"
dSpriteBank7GameBoyPlayerPalette181: @ 083D3EE0
	.incbin "assets/sprites/bank7/palettes/181_gbp.gbapal"
dSpriteBank7Palette182: @ 083D3F00
	.incbin "assets/sprites/bank7/palettes/182.gbapal"
dSpriteBank7GameBoyPlayerPalette182: @ 083D3F20
	.incbin "assets/sprites/bank7/palettes/182_gbp.gbapal"
dSpriteBank7Palette183: @ 083D3F40
	.incbin "assets/sprites/bank7/palettes/183.gbapal"
dSpriteBank7GameBoyPlayerPalette183: @ 083D3F60
	.incbin "assets/sprites/bank7/palettes/183_gbp.gbapal"
dSpriteBank7Palette184: @ 083D3F80
	.incbin "assets/sprites/bank7/palettes/184.gbapal"
dSpriteBank7GameBoyPlayerPalette184: @ 083D3FA0
	.incbin "assets/sprites/bank7/palettes/184_gbp.gbapal"
dSpriteBank7Palette185: @ 083D3FC0
	.incbin "assets/sprites/bank7/palettes/185.gbapal"
dSpriteBank7GameBoyPlayerPalette185: @ 083D3FE0
	.incbin "assets/sprites/bank7/palettes/185_gbp.gbapal"
dSpriteBank7Palette186: @ 083D4000
	.incbin "assets/sprites/bank7/palettes/186.gbapal"
dSpriteBank7GameBoyPlayerPalette186: @ 083D4020
	.incbin "assets/sprites/bank7/palettes/186_gbp.gbapal"
dSpriteBank7Palette187: @ 083D4040
	.incbin "assets/sprites/bank7/palettes/187.gbapal"
dSpriteBank7GameBoyPlayerPalette187: @ 083D4080
	.incbin "assets/sprites/bank7/palettes/187_gbp.gbapal"
dSpriteBank7Palette188: @ 083D40C0
	.incbin "assets/sprites/bank7/palettes/188.gbapal"
dSpriteBank7GameBoyPlayerPalette188: @ 083D40E0
	.incbin "assets/sprites/bank7/palettes/188_gbp.gbapal"
dSpriteBank7Palette189: @ 083D4100
	.incbin "assets/sprites/bank7/palettes/189.gbapal"
dSpriteBank7GameBoyPlayerPalette189: @ 083D4120
	.incbin "assets/sprites/bank7/palettes/189_gbp.gbapal"
dSpriteBank7Palette190: @ 083D4140
	.incbin "assets/sprites/bank7/palettes/190.gbapal"
dSpriteBank7GameBoyPlayerPalette190: @ 083D4160
	.incbin "assets/sprites/bank7/palettes/190_gbp.gbapal"
dSpriteBank7Palette191: @ 083D4180
	.incbin "assets/sprites/bank7/palettes/191.gbapal"
dSpriteBank7GameBoyPlayerPalette191: @ 083D41A0
	.incbin "assets/sprites/bank7/palettes/191_gbp.gbapal"
dSpriteBank7Palette192: @ 083D41C0
	.incbin "assets/sprites/bank7/palettes/192.gbapal"
dSpriteBank7GameBoyPlayerPalette192: @ 083D41E0
	.incbin "assets/sprites/bank7/palettes/192_gbp.gbapal"
dSpriteBank7Palette193: @ 083D4200
	.incbin "assets/sprites/bank7/palettes/193.gbapal"
dSpriteBank7GameBoyPlayerPalette193: @ 083D4220
	.incbin "assets/sprites/bank7/palettes/193_gbp.gbapal"
dSpriteBank7Palette194: @ 083D4240
	.incbin "assets/sprites/bank7/palettes/194.gbapal"
dSpriteBank7GameBoyPlayerPalette194: @ 083D4260
	.incbin "assets/sprites/bank7/palettes/194_gbp.gbapal"
dSpriteBank7Palette195: @ 083D4280
	.incbin "assets/sprites/bank7/palettes/195.gbapal"
dSpriteBank7GameBoyPlayerPalette195: @ 083D42A0
	.incbin "assets/sprites/bank7/palettes/195_gbp.gbapal"
dSpriteBank7Palette196: @ 083D42C0
	.incbin "assets/sprites/bank7/palettes/196.gbapal"
dSpriteBank7GameBoyPlayerPalette196: @ 083D42E0
	.incbin "assets/sprites/bank7/palettes/196_gbp.gbapal"
dSpriteBank7Palette197: @ 083D4300
	.incbin "assets/sprites/bank7/palettes/197.gbapal"
dSpriteBank7GameBoyPlayerPalette197: @ 083D4320
	.incbin "assets/sprites/bank7/palettes/197_gbp.gbapal"
dSpriteBank7Palette198: @ 083D4340
	.incbin "assets/sprites/bank7/palettes/198.gbapal"
dSpriteBank7GameBoyPlayerPalette198: @ 083D4360
	.incbin "assets/sprites/bank7/palettes/198_gbp.gbapal"
dSpriteBank7Palette199: @ 083D4380
	.incbin "assets/sprites/bank7/palettes/199.gbapal"
dSpriteBank7GameBoyPlayerPalette199: @ 083D43A0
	.incbin "assets/sprites/bank7/palettes/199_gbp.gbapal"
dSpriteBank7Palette200: @ 083D43C0
	.incbin "assets/sprites/bank7/palettes/200.gbapal"
dSpriteBank7GameBoyPlayerPalette200: @ 083D43E0
	.incbin "assets/sprites/bank7/palettes/200_gbp.gbapal"
dSpriteBank7Palette201: @ 083D4400
	.incbin "assets/sprites/bank7/palettes/201.gbapal"
dSpriteBank7GameBoyPlayerPalette201: @ 083D4440
	.incbin "assets/sprites/bank7/palettes/201_gbp.gbapal"
dSpriteBank7Palette202: @ 083D4480
	.incbin "assets/sprites/bank7/palettes/202.gbapal"
dSpriteBank7GameBoyPlayerPalette202: @ 083D44A0
	.incbin "assets/sprites/bank7/palettes/202_gbp.gbapal"
dSpriteBank7Palette203: @ 083D44C0
	.incbin "assets/sprites/bank7/palettes/203.gbapal"
dSpriteBank7GameBoyPlayerPalette203: @ 083D44E0
	.incbin "assets/sprites/bank7/palettes/203_gbp.gbapal"
dSpriteBank7Palette204: @ 083D4500
	.incbin "assets/sprites/bank7/palettes/204.gbapal"
dSpriteBank7GameBoyPlayerPalette204: @ 083D4520
	.incbin "assets/sprites/bank7/palettes/204_gbp.gbapal"
dSpriteBank7Palette205: @ 083D4540
	.incbin "assets/sprites/bank7/palettes/205.gbapal"
dSpriteBank7GameBoyPlayerPalette205: @ 083D4560
	.incbin "assets/sprites/bank7/palettes/205_gbp.gbapal"
dSpriteBank7Palette206: @ 083D4580
	.incbin "assets/sprites/bank7/palettes/206.gbapal"
dSpriteBank7GameBoyPlayerPalette206: @ 083D45A0
	.incbin "assets/sprites/bank7/palettes/206_gbp.gbapal"
dSpriteBank7Palette207: @ 083D45C0
	.incbin "assets/sprites/bank7/palettes/207.gbapal"
dSpriteBank7GameBoyPlayerPalette207: @ 083D4640
	.incbin "assets/sprites/bank7/palettes/207_gbp.gbapal"
dSpriteBank7Palette208: @ 083D46C0
	.incbin "assets/sprites/bank7/palettes/208.gbapal"
dSpriteBank7GameBoyPlayerPalette208: @ 083D46E0
	.incbin "assets/sprites/bank7/palettes/208_gbp.gbapal"
dSpriteBank7Palette209: @ 083D4700
	.incbin "assets/sprites/bank7/palettes/209.gbapal"
dSpriteBank7GameBoyPlayerPalette209: @ 083D4720
	.incbin "assets/sprites/bank7/palettes/209_gbp.gbapal"
dSpriteBank7Palette210: @ 083D4740
	.incbin "assets/sprites/bank7/palettes/210.gbapal"
dSpriteBank7GameBoyPlayerPalette210: @ 083D4760
	.incbin "assets/sprites/bank7/palettes/210_gbp.gbapal"
dSpriteBank7Palette211: @ 083D4780
	.incbin "assets/sprites/bank7/palettes/211.gbapal"
dSpriteBank7GameBoyPlayerPalette211: @ 083D47A0
	.incbin "assets/sprites/bank7/palettes/211_gbp.gbapal"
dSpriteBank7Palette212: @ 083D47C0
	.incbin "assets/sprites/bank7/palettes/212.gbapal"
dSpriteBank7GameBoyPlayerPalette212: @ 083D47E0
	.incbin "assets/sprites/bank7/palettes/212_gbp.gbapal"
dSpriteBank7Palette213: @ 083D4800
	.incbin "assets/sprites/bank7/palettes/213.gbapal"
dSpriteBank7GameBoyPlayerPalette213: @ 083D4820
	.incbin "assets/sprites/bank7/palettes/213_gbp.gbapal"
dSpriteBank7Palette214: @ 083D4840
	.incbin "assets/sprites/bank7/palettes/214.gbapal"
dSpriteBank7GameBoyPlayerPalette214: @ 083D4860
	.incbin "assets/sprites/bank7/palettes/214_gbp.gbapal"
dSpriteBank7Palette215: @ 083D4880
	.incbin "assets/sprites/bank7/palettes/215.gbapal"
dSpriteBank7GameBoyPlayerPalette215: @ 083D48A0
	.incbin "assets/sprites/bank7/palettes/215_gbp.gbapal"
dSpriteBank7Palette216: @ 083D48C0
	.incbin "assets/sprites/bank7/palettes/216.gbapal"
dSpriteBank7GameBoyPlayerPalette216: @ 083D48E0
	.incbin "assets/sprites/bank7/palettes/216_gbp.gbapal"
dSpriteBank7Palette217: @ 083D4900
	.incbin "assets/sprites/bank7/palettes/217.gbapal"
dSpriteBank7GameBoyPlayerPalette217: @ 083D4920
	.incbin "assets/sprites/bank7/palettes/217_gbp.gbapal"
dSpriteBank7Palette218: @ 083D4940
	.incbin "assets/sprites/bank7/palettes/218.gbapal"
dSpriteBank7GameBoyPlayerPalette218: @ 083D4960
	.incbin "assets/sprites/bank7/palettes/218_gbp.gbapal"
dSpriteBank7Palette219: @ 083D4980
	.incbin "assets/sprites/bank7/palettes/219.gbapal"
dSpriteBank7GameBoyPlayerPalette219: @ 083D49A0
	.incbin "assets/sprites/bank7/palettes/219_gbp.gbapal"
dSpriteBank7Palette220: @ 083D49C0
	.incbin "assets/sprites/bank7/palettes/220.gbapal"
dSpriteBank7GameBoyPlayerPalette220: @ 083D49E0
	.incbin "assets/sprites/bank7/palettes/220_gbp.gbapal"
dSpriteBank7Palette221: @ 083D4A00
	.incbin "assets/sprites/bank7/palettes/221.gbapal"
dSpriteBank7GameBoyPlayerPalette221: @ 083D4A20
	.incbin "assets/sprites/bank7/palettes/221_gbp.gbapal"
dSpriteBank7Palette222: @ 083D4A40
	.incbin "assets/sprites/bank7/palettes/222.gbapal"
dSpriteBank7GameBoyPlayerPalette222: @ 083D4A60
	.incbin "assets/sprites/bank7/palettes/222_gbp.gbapal"
dSpriteBank7Palette223: @ 083D4A80
	.incbin "assets/sprites/bank7/palettes/223.gbapal"
dSpriteBank7GameBoyPlayerPalette223: @ 083D4AA0
	.incbin "assets/sprites/bank7/palettes/223_gbp.gbapal"
dSpriteBank7Palette224: @ 083D4AC0
	.incbin "assets/sprites/bank7/palettes/224.gbapal"
dSpriteBank7GameBoyPlayerPalette224: @ 083D4AE0
	.incbin "assets/sprites/bank7/palettes/224_gbp.gbapal"
dSpriteBank7Palette225: @ 083D4B00
	.incbin "assets/sprites/bank7/palettes/225.gbapal"
dSpriteBank7GameBoyPlayerPalette225: @ 083D4B20
	.incbin "assets/sprites/bank7/palettes/225_gbp.gbapal"
dSpriteBank7Palette226: @ 083D4B40
	.incbin "assets/sprites/bank7/palettes/226.gbapal"
dSpriteBank7GameBoyPlayerPalette226: @ 083D4B80
	.incbin "assets/sprites/bank7/palettes/226_gbp.gbapal"
dSpriteBank7Palette227: @ 083D4BC0
	.incbin "assets/sprites/bank7/palettes/227.gbapal"
dSpriteBank7GameBoyPlayerPalette227: @ 083D4BE0
	.incbin "assets/sprites/bank7/palettes/227_gbp.gbapal"
dSpriteBank7Palette228: @ 083D4C00
	.incbin "assets/sprites/bank7/palettes/228.gbapal"
dSpriteBank7GameBoyPlayerPalette228: @ 083D4C20
	.incbin "assets/sprites/bank7/palettes/228_gbp.gbapal"
dSpriteBank7Palette229: @ 083D4C40
	.incbin "assets/sprites/bank7/palettes/229.gbapal"
dSpriteBank7GameBoyPlayerPalette229: @ 083D4C60
	.incbin "assets/sprites/bank7/palettes/229_gbp.gbapal"
dSpriteBank7Palette230: @ 083D4C80
	.incbin "assets/sprites/bank7/palettes/230.gbapal"
dSpriteBank7GameBoyPlayerPalette230: @ 083D4CA0
	.incbin "assets/sprites/bank7/palettes/230_gbp.gbapal"
dSpriteBank7Palette231: @ 083D4CC0
	.incbin "assets/sprites/bank7/palettes/231.gbapal"
dSpriteBank7GameBoyPlayerPalette231: @ 083D4CE0
	.incbin "assets/sprites/bank7/palettes/231_gbp.gbapal"
dSpriteBank7Palette232: @ 083D4D00
	.incbin "assets/sprites/bank7/palettes/232.gbapal"
dSpriteBank7GameBoyPlayerPalette232: @ 083D4D20
	.incbin "assets/sprites/bank7/palettes/232_gbp.gbapal"
dSpriteBank7Palette233: @ 083D4D40
	.incbin "assets/sprites/bank7/palettes/233.gbapal"
dSpriteBank7GameBoyPlayerPalette233: @ 083D4D60
	.incbin "assets/sprites/bank7/palettes/233_gbp.gbapal"
dSpriteBank7Palette234: @ 083D4D80
	.incbin "assets/sprites/bank7/palettes/234.gbapal"
dSpriteBank7GameBoyPlayerPalette234: @ 083D4DA0
	.incbin "assets/sprites/bank7/palettes/234_gbp.gbapal"
dSpriteBank7Palette235: @ 083D4DC0
	.incbin "assets/sprites/bank7/palettes/235.gbapal"
dSpriteBank7GameBoyPlayerPalette235: @ 083D4DE0
	.incbin "assets/sprites/bank7/palettes/235_gbp.gbapal"
dSpriteBank7Palette236: @ 083D4E00
	.incbin "assets/sprites/bank7/palettes/236.gbapal"
dSpriteBank7GameBoyPlayerPalette236: @ 083D4E20
	.incbin "assets/sprites/bank7/palettes/236_gbp.gbapal"
dSpriteBank7Palette237: @ 083D4E40
	.incbin "assets/sprites/bank7/palettes/237.gbapal"
dSpriteBank7GameBoyPlayerPalette237: @ 083D4E60
	.incbin "assets/sprites/bank7/palettes/237_gbp.gbapal"
dSpriteBank7Palette238: @ 083D4E80
	.incbin "assets/sprites/bank7/palettes/238.gbapal"
dSpriteBank7GameBoyPlayerPalette238: @ 083D4EA0
	.incbin "assets/sprites/bank7/palettes/238_gbp.gbapal"
dSpriteBank7Palette239: @ 083D4EC0
	.incbin "assets/sprites/bank7/palettes/239.gbapal"
dSpriteBank7GameBoyPlayerPalette239: @ 083D4EE0
	.incbin "assets/sprites/bank7/palettes/239_gbp.gbapal"
dSpriteBank7Palette240: @ 083D4F00
	.incbin "assets/sprites/bank7/palettes/240.gbapal"
dSpriteBank7GameBoyPlayerPalette240: @ 083D4F20
	.incbin "assets/sprites/bank7/palettes/240_gbp.gbapal"
dSpriteBank7Palette241: @ 083D4F40
	.incbin "assets/sprites/bank7/palettes/241.gbapal"
dSpriteBank7GameBoyPlayerPalette241: @ 083D4F60
	.incbin "assets/sprites/bank7/palettes/241_gbp.gbapal"
dSpriteBank7Palette242: @ 083D4F80
	.incbin "assets/sprites/bank7/palettes/242.gbapal"
dSpriteBank7GameBoyPlayerPalette242: @ 083D4FA0
	.incbin "assets/sprites/bank7/palettes/242_gbp.gbapal"
dSpriteBank7Palette243: @ 083D4FC0
	.incbin "assets/sprites/bank7/palettes/243.gbapal"
dSpriteBank7GameBoyPlayerPalette243: @ 083D4FE0
	.incbin "assets/sprites/bank7/palettes/243_gbp.gbapal"
dSpriteBank7Palette244: @ 083D5000
	.incbin "assets/sprites/bank7/palettes/244.gbapal"
dSpriteBank7GameBoyPlayerPalette244: @ 083D5020
	.incbin "assets/sprites/bank7/palettes/244_gbp.gbapal"
dSpriteBank7Palette245: @ 083D5040
	.incbin "assets/sprites/bank7/palettes/245.gbapal"
dSpriteBank7GameBoyPlayerPalette245: @ 083D5060
	.incbin "assets/sprites/bank7/palettes/245_gbp.gbapal"
dSpriteBank7Palette246: @ 083D5080
	.incbin "assets/sprites/bank7/palettes/246.gbapal"
dSpriteBank7GameBoyPlayerPalette246: @ 083D50A0
	.incbin "assets/sprites/bank7/palettes/246_gbp.gbapal"
dSpriteBank7Palette247: @ 083D50C0
	.incbin "assets/sprites/bank7/palettes/247.gbapal"
dSpriteBank7GameBoyPlayerPalette247: @ 083D50E0
	.incbin "assets/sprites/bank7/palettes/247_gbp.gbapal"
dSpriteBank7Palette248: @ 083D5100
	.incbin "assets/sprites/bank7/palettes/248.gbapal"
dSpriteBank7GameBoyPlayerPalette248: @ 083D5120
	.incbin "assets/sprites/bank7/palettes/248_gbp.gbapal"
dSpriteBank7Palette249: @ 083D5140
	.incbin "assets/sprites/bank7/palettes/249.gbapal"
dSpriteBank7GameBoyPlayerPalette249: @ 083D5160
	.incbin "assets/sprites/bank7/palettes/249_gbp.gbapal"
dSpriteBank7Palette250: @ 083D5180
	.incbin "assets/sprites/bank7/palettes/250.gbapal"
dSpriteBank7GameBoyPlayerPalette250: @ 083D51A0
	.incbin "assets/sprites/bank7/palettes/250_gbp.gbapal"
dSpriteBank7Palette251: @ 083D51C0
	.incbin "assets/sprites/bank7/palettes/251.gbapal"
dSpriteBank7GameBoyPlayerPalette251: @ 083D51E0
	.incbin "assets/sprites/bank7/palettes/251_gbp.gbapal"
dSpriteBank7Palette252: @ 083D5200
	.incbin "assets/sprites/bank7/palettes/252.gbapal"
dSpriteBank7GameBoyPlayerPalette252: @ 083D5220
	.incbin "assets/sprites/bank7/palettes/252_gbp.gbapal"
dSpriteBank7Palette253: @ 083D5240
	.incbin "assets/sprites/bank7/palettes/253.gbapal"
dSpriteBank7GameBoyPlayerPalette253: @ 083D5260
	.incbin "assets/sprites/bank7/palettes/253_gbp.gbapal"
dSpriteBank7Palette254: @ 083D5280
	.incbin "assets/sprites/bank7/palettes/254.gbapal"
dSpriteBank7GameBoyPlayerPalette254: @ 083D52A0
	.incbin "assets/sprites/bank7/palettes/254_gbp.gbapal"
dSpriteBank7Palette255: @ 083D52C0
	.incbin "assets/sprites/bank7/palettes/255.gbapal"
dSpriteBank7GameBoyPlayerPalette255: @ 083D52E0
	.incbin "assets/sprites/bank7/palettes/255_gbp.gbapal"
dSpriteBank7Palette256: @ 083D5300
	.incbin "assets/sprites/bank7/palettes/256.gbapal"
dSpriteBank7GameBoyPlayerPalette256: @ 083D5320
	.incbin "assets/sprites/bank7/palettes/256_gbp.gbapal"
dSpriteBank7Palette257: @ 083D5340
	.incbin "assets/sprites/bank7/palettes/257.gbapal"
dSpriteBank7GameBoyPlayerPalette257: @ 083D5360
	.incbin "assets/sprites/bank7/palettes/257_gbp.gbapal"
dSpriteBank7Palette258: @ 083D5380
	.incbin "assets/sprites/bank7/palettes/258.gbapal"
dSpriteBank7GameBoyPlayerPalette258: @ 083D53A0
	.incbin "assets/sprites/bank7/palettes/258_gbp.gbapal"
dSpriteBank7Palette259: @ 083D53C0
	.incbin "assets/sprites/bank7/palettes/259.gbapal"
dSpriteBank7GameBoyPlayerPalette259: @ 083D53E0
	.incbin "assets/sprites/bank7/palettes/259_gbp.gbapal"
dSpriteBank7Palette260: @ 083D5400
	.incbin "assets/sprites/bank7/palettes/260.gbapal"
dSpriteBank7GameBoyPlayerPalette260: @ 083D5420
	.incbin "assets/sprites/bank7/palettes/260_gbp.gbapal"
dSpriteBank7Palette261: @ 083D5440
	.incbin "assets/sprites/bank7/palettes/261.gbapal"
dSpriteBank7GameBoyPlayerPalette261: @ 083D5460
	.incbin "assets/sprites/bank7/palettes/261_gbp.gbapal"
dSpriteBank7Palette262: @ 083D5480
	.incbin "assets/sprites/bank7/palettes/262.gbapal"
dSpriteBank7GameBoyPlayerPalette262: @ 083D5580
	.incbin "assets/sprites/bank7/palettes/262_gbp.gbapal"
dSpriteBank7Palette263: @ 083D5680
	.incbin "assets/sprites/bank7/palettes/263.gbapal"
dSpriteBank7GameBoyPlayerPalette263: @ 083D56A0
	.incbin "assets/sprites/bank7/palettes/263_gbp.gbapal"

	.global dSpriteBank7Palettes
dSpriteBank7Palettes: @ 083D56C0
	.4byte dSpriteBank7Palette0
	.4byte dSpriteBank7Palette1
	.4byte dSpriteBank7Palette2
	.4byte dSpriteBank7Palette3
	.4byte dSpriteBank7Palette4
	.4byte dSpriteBank7Palette5
	.4byte dSpriteBank7Palette6
	.4byte dSpriteBank7Palette7
	.4byte dSpriteBank7Palette8
	.4byte dSpriteBank7Palette9
	.4byte dSpriteBank7Palette10
	.4byte dSpriteBank7Palette11
	.4byte dSpriteBank7Palette12
	.4byte dSpriteBank7Palette13
	.4byte dSpriteBank7Palette14
	.4byte dSpriteBank7Palette15
	.4byte dSpriteBank7Palette16
	.4byte dSpriteBank7Palette17
	.4byte dSpriteBank7Palette18
	.4byte dSpriteBank7Palette19
	.4byte dSpriteBank7Palette20
	.4byte dSpriteBank7Palette21
	.4byte dSpriteBank7Palette22
	.4byte dSpriteBank7Palette23
	.4byte dSpriteBank7Palette24
	.4byte dSpriteBank7Palette25
	.4byte dSpriteBank7Palette26
	.4byte dSpriteBank7Palette27
	.4byte dSpriteBank7Palette28
	.4byte dSpriteBank7Palette29
	.4byte dSpriteBank7Palette30
	.4byte dSpriteBank7Palette31
	.4byte dSpriteBank7Palette32
	.4byte dSpriteBank7Palette33
	.4byte dSpriteBank7Palette34
	.4byte dSpriteBank7Palette35
	.4byte dSpriteBank7Palette36
	.4byte dSpriteBank7Palette37
	.4byte dSpriteBank7Palette38
	.4byte dSpriteBank7Palette39
	.4byte dSpriteBank7Palette40
	.4byte dSpriteBank7Palette41
	.4byte dSpriteBank7Palette42
	.4byte dSpriteBank7Palette43
	.4byte dSpriteBank7Palette44
	.4byte dSpriteBank7Palette45
	.4byte dSpriteBank7Palette46
	.4byte dSpriteBank7Palette47
	.4byte dSpriteBank7Palette48
	.4byte dSpriteBank7Palette49
	.4byte dSpriteBank7Palette50
	.4byte dSpriteBank7Palette51
	.4byte dSpriteBank7Palette52
	.4byte dSpriteBank7Palette53
	.4byte dSpriteBank7Palette54
	.4byte dSpriteBank7Palette55
	.4byte dSpriteBank7Palette56
	.4byte dSpriteBank7Palette57
	.4byte dSpriteBank7Palette58
	.4byte dSpriteBank7Palette59
	.4byte dSpriteBank7Palette60
	.4byte dSpriteBank7Palette61
	.4byte dSpriteBank7Palette62
	.4byte dSpriteBank7Palette63
	.4byte dSpriteBank7Palette64
	.4byte dSpriteBank7Palette65
	.4byte dSpriteBank7Palette66
	.4byte dSpriteBank7Palette67
	.4byte dSpriteBank7Palette68
	.4byte dSpriteBank7Palette69
	.4byte dSpriteBank7Palette70
	.4byte dSpriteBank7Palette71
	.4byte dSpriteBank7Palette72
	.4byte dSpriteBank7Palette73
	.4byte dSpriteBank7Palette74
	.4byte dSpriteBank7Palette75
	.4byte dSpriteBank7Palette76
	.4byte dSpriteBank7Palette77
	.4byte dSpriteBank7Palette78
	.4byte dSpriteBank7Palette79
	.4byte dSpriteBank7Palette80
	.4byte dSpriteBank7Palette81
	.4byte dSpriteBank7Palette82
	.4byte dSpriteBank7Palette83
	.4byte dSpriteBank7Palette84
	.4byte dSpriteBank7Palette85
	.4byte dSpriteBank7Palette86
	.4byte dSpriteBank7Palette87
	.4byte dSpriteBank7Palette88
	.4byte dSpriteBank7Palette89
	.4byte dSpriteBank7Palette90
	.4byte dSpriteBank7Palette91
	.4byte dSpriteBank7Palette92
	.4byte dSpriteBank7Palette93
	.4byte dSpriteBank7Palette94
	.4byte dSpriteBank7Palette95
	.4byte dSpriteBank7Palette96
	.4byte dSpriteBank7Palette97
	.4byte dSpriteBank7Palette98
	.4byte dSpriteBank7Palette99
	.4byte dSpriteBank7Palette100
	.4byte dSpriteBank7Palette101
	.4byte dSpriteBank7Palette102
	.4byte dSpriteBank7Palette103
	.4byte dSpriteBank7Palette104
	.4byte dSpriteBank7Palette105
	.4byte dSpriteBank7Palette106
	.4byte dSpriteBank7Palette107
	.4byte dSpriteBank7Palette108
	.4byte dSpriteBank7Palette109
	.4byte dSpriteBank7Palette110
	.4byte dSpriteBank7Palette111
	.4byte dSpriteBank7Palette112
	.4byte dSpriteBank7Palette113
	.4byte dSpriteBank7Palette114
	.4byte dSpriteBank7Palette115
	.4byte dSpriteBank7Palette116
	.4byte dSpriteBank7Palette117
	.4byte dSpriteBank7Palette118
	.4byte dSpriteBank7Palette119
	.4byte dSpriteBank7Palette120
	.4byte dSpriteBank7Palette121
	.4byte dSpriteBank7Palette122
	.4byte dSpriteBank7Palette123
	.4byte dSpriteBank7Palette124
	.4byte dSpriteBank7Palette125
	.4byte dSpriteBank7Palette126
	.4byte dSpriteBank7Palette127
	.4byte dSpriteBank7Palette128
	.4byte dSpriteBank7Palette129
	.4byte dSpriteBank7Palette130
	.4byte dSpriteBank7Palette131
	.4byte dSpriteBank7Palette132
	.4byte dSpriteBank7Palette133
	.4byte dSpriteBank7Palette134
	.4byte dSpriteBank7Palette135
	.4byte dSpriteBank7Palette136
	.4byte dSpriteBank7Palette137
	.4byte dSpriteBank7Palette138
	.4byte dSpriteBank7Palette139
	.4byte dSpriteBank7Palette140
	.4byte dSpriteBank7Palette141
	.4byte dSpriteBank7Palette142
	.4byte dSpriteBank7Palette143
	.4byte dSpriteBank7Palette144
	.4byte dSpriteBank7Palette145
	.4byte dSpriteBank7Palette146
	.4byte dSpriteBank7Palette147
	.4byte dSpriteBank7Palette148
	.4byte dSpriteBank7Palette149
	.4byte dSpriteBank7Palette150
	.4byte dSpriteBank7Palette151
	.4byte dSpriteBank7Palette152
	.4byte dSpriteBank7Palette153
	.4byte dSpriteBank7Palette154
	.4byte dSpriteBank7Palette155
	.4byte dSpriteBank7Palette156
	.4byte dSpriteBank7Palette157
	.4byte dSpriteBank7Palette158
	.4byte dSpriteBank7Palette159
	.4byte dSpriteBank7Palette160
	.4byte dSpriteBank7Palette161
	.4byte dSpriteBank7Palette162
	.4byte dSpriteBank7Palette163
	.4byte dSpriteBank7Palette164
	.4byte dSpriteBank7Palette165
	.4byte dSpriteBank7Palette166
	.4byte dSpriteBank7Palette167
	.4byte dSpriteBank7Palette168
	.4byte dSpriteBank7Palette169
	.4byte dSpriteBank7Palette170
	.4byte dSpriteBank7Palette171
	.4byte dSpriteBank7Palette172
	.4byte dSpriteBank7Palette173
	.4byte dSpriteBank7Palette174
	.4byte dSpriteBank7Palette175
	.4byte dSpriteBank7Palette176
	.4byte dSpriteBank7Palette177
	.4byte dSpriteBank7Palette178
	.4byte dSpriteBank7Palette179
	.4byte dSpriteBank7Palette180
	.4byte dSpriteBank7Palette181
	.4byte dSpriteBank7Palette182
	.4byte dSpriteBank7Palette183
	.4byte dSpriteBank7Palette184
	.4byte dSpriteBank7Palette185
	.4byte dSpriteBank7Palette186
	.4byte dSpriteBank7Palette187
	.4byte dSpriteBank7Palette188
	.4byte dSpriteBank7Palette189
	.4byte dSpriteBank7Palette190
	.4byte dSpriteBank7Palette191
	.4byte dSpriteBank7Palette192
	.4byte dSpriteBank7Palette193
	.4byte dSpriteBank7Palette194
	.4byte dSpriteBank7Palette195
	.4byte dSpriteBank7Palette196
	.4byte dSpriteBank7Palette197
	.4byte dSpriteBank7Palette198
	.4byte dSpriteBank7Palette199
	.4byte dSpriteBank7Palette200
	.4byte dSpriteBank7Palette201
	.4byte dSpriteBank7Palette202
	.4byte dSpriteBank7Palette203
	.4byte dSpriteBank7Palette204
	.4byte dSpriteBank7Palette205
	.4byte dSpriteBank7Palette206
	.4byte dSpriteBank7Palette207
	.4byte dSpriteBank7Palette208
	.4byte dSpriteBank7Palette209
	.4byte dSpriteBank7Palette210
	.4byte dSpriteBank7Palette211
	.4byte dSpriteBank7Palette212
	.4byte dSpriteBank7Palette213
	.4byte dSpriteBank7Palette214
	.4byte dSpriteBank7Palette215
	.4byte dSpriteBank7Palette216
	.4byte dSpriteBank7Palette217
	.4byte dSpriteBank7Palette218
	.4byte dSpriteBank7Palette219
	.4byte dSpriteBank7Palette220
	.4byte dSpriteBank7Palette221
	.4byte dSpriteBank7Palette222
	.4byte dSpriteBank7Palette223
	.4byte dSpriteBank7Palette224
	.4byte dSpriteBank7Palette225
	.4byte dSpriteBank7Palette226
	.4byte dSpriteBank7Palette227
	.4byte dSpriteBank7Palette228
	.4byte dSpriteBank7Palette229
	.4byte dSpriteBank7Palette230
	.4byte dSpriteBank7Palette231
	.4byte dSpriteBank7Palette232
	.4byte dSpriteBank7Palette233
	.4byte dSpriteBank7Palette234
	.4byte dSpriteBank7Palette235
	.4byte dSpriteBank7Palette236
	.4byte dSpriteBank7Palette237
	.4byte dSpriteBank7Palette238
	.4byte dSpriteBank7Palette239
	.4byte dSpriteBank7Palette240
	.4byte dSpriteBank7Palette241
	.4byte dSpriteBank7Palette242
	.4byte dSpriteBank7Palette243
	.4byte dSpriteBank7Palette244
	.4byte dSpriteBank7Palette245
	.4byte dSpriteBank7Palette246
	.4byte dSpriteBank7Palette247
	.4byte dSpriteBank7Palette248
	.4byte dSpriteBank7Palette249
	.4byte dSpriteBank7Palette250
	.4byte dSpriteBank7Palette251
	.4byte dSpriteBank7Palette252
	.4byte dSpriteBank7Palette253
	.4byte dSpriteBank7Palette254
	.4byte dSpriteBank7Palette255
	.4byte dSpriteBank7Palette256
	.4byte dSpriteBank7Palette257
	.4byte dSpriteBank7Palette258
	.4byte dSpriteBank7Palette259
	.4byte dSpriteBank7Palette260
	.4byte dSpriteBank7Palette261
	.4byte dSpriteBank7Palette262
	.4byte dSpriteBank7Palette263

	.global dSpriteBank7GameBoyPlayerPalettes
dSpriteBank7GameBoyPlayerPalettes: @ 083D5AE0
	.4byte dSpriteBank7GameBoyPlayerPalette0
	.4byte dSpriteBank7GameBoyPlayerPalette1
	.4byte dSpriteBank7GameBoyPlayerPalette2
	.4byte dSpriteBank7GameBoyPlayerPalette3
	.4byte dSpriteBank7GameBoyPlayerPalette4
	.4byte dSpriteBank7GameBoyPlayerPalette5
	.4byte dSpriteBank7GameBoyPlayerPalette6
	.4byte dSpriteBank7GameBoyPlayerPalette7
	.4byte dSpriteBank7GameBoyPlayerPalette8
	.4byte dSpriteBank7GameBoyPlayerPalette9
	.4byte dSpriteBank7GameBoyPlayerPalette10
	.4byte dSpriteBank7GameBoyPlayerPalette11
	.4byte dSpriteBank7GameBoyPlayerPalette12
	.4byte dSpriteBank7GameBoyPlayerPalette13
	.4byte dSpriteBank7GameBoyPlayerPalette14
	.4byte dSpriteBank7GameBoyPlayerPalette15
	.4byte dSpriteBank7GameBoyPlayerPalette16
	.4byte dSpriteBank7GameBoyPlayerPalette17
	.4byte dSpriteBank7GameBoyPlayerPalette18
	.4byte dSpriteBank7GameBoyPlayerPalette19
	.4byte dSpriteBank7GameBoyPlayerPalette20
	.4byte dSpriteBank7GameBoyPlayerPalette21
	.4byte dSpriteBank7GameBoyPlayerPalette22
	.4byte dSpriteBank7GameBoyPlayerPalette23
	.4byte dSpriteBank7GameBoyPlayerPalette24
	.4byte dSpriteBank7GameBoyPlayerPalette25
	.4byte dSpriteBank7GameBoyPlayerPalette26
	.4byte dSpriteBank7GameBoyPlayerPalette27
	.4byte dSpriteBank7GameBoyPlayerPalette28
	.4byte dSpriteBank7GameBoyPlayerPalette29
	.4byte dSpriteBank7GameBoyPlayerPalette30
	.4byte dSpriteBank7GameBoyPlayerPalette31
	.4byte dSpriteBank7GameBoyPlayerPalette32
	.4byte dSpriteBank7GameBoyPlayerPalette33
	.4byte dSpriteBank7GameBoyPlayerPalette34
	.4byte dSpriteBank7GameBoyPlayerPalette35
	.4byte dSpriteBank7GameBoyPlayerPalette36
	.4byte dSpriteBank7GameBoyPlayerPalette37
	.4byte dSpriteBank7GameBoyPlayerPalette38
	.4byte dSpriteBank7GameBoyPlayerPalette39
	.4byte dSpriteBank7GameBoyPlayerPalette40
	.4byte dSpriteBank7GameBoyPlayerPalette41
	.4byte dSpriteBank7GameBoyPlayerPalette42
	.4byte dSpriteBank7GameBoyPlayerPalette43
	.4byte dSpriteBank7GameBoyPlayerPalette44
	.4byte dSpriteBank7GameBoyPlayerPalette45
	.4byte dSpriteBank7GameBoyPlayerPalette46
	.4byte dSpriteBank7GameBoyPlayerPalette47
	.4byte dSpriteBank7GameBoyPlayerPalette48
	.4byte dSpriteBank7GameBoyPlayerPalette49
	.4byte dSpriteBank7GameBoyPlayerPalette50
	.4byte dSpriteBank7GameBoyPlayerPalette51
	.4byte dSpriteBank7GameBoyPlayerPalette52
	.4byte dSpriteBank7GameBoyPlayerPalette53
	.4byte dSpriteBank7GameBoyPlayerPalette54
	.4byte dSpriteBank7GameBoyPlayerPalette55
	.4byte dSpriteBank7GameBoyPlayerPalette56
	.4byte dSpriteBank7GameBoyPlayerPalette57
	.4byte dSpriteBank7GameBoyPlayerPalette58
	.4byte dSpriteBank7GameBoyPlayerPalette59
	.4byte dSpriteBank7GameBoyPlayerPalette60
	.4byte dSpriteBank7GameBoyPlayerPalette61
	.4byte dSpriteBank7GameBoyPlayerPalette62
	.4byte dSpriteBank7GameBoyPlayerPalette63
	.4byte dSpriteBank7GameBoyPlayerPalette64
	.4byte dSpriteBank7GameBoyPlayerPalette65
	.4byte dSpriteBank7GameBoyPlayerPalette66
	.4byte dSpriteBank7GameBoyPlayerPalette67
	.4byte dSpriteBank7GameBoyPlayerPalette68
	.4byte dSpriteBank7GameBoyPlayerPalette69
	.4byte dSpriteBank7GameBoyPlayerPalette70
	.4byte dSpriteBank7GameBoyPlayerPalette71
	.4byte dSpriteBank7GameBoyPlayerPalette72
	.4byte dSpriteBank7GameBoyPlayerPalette73
	.4byte dSpriteBank7GameBoyPlayerPalette74
	.4byte dSpriteBank7GameBoyPlayerPalette75
	.4byte dSpriteBank7GameBoyPlayerPalette76
	.4byte dSpriteBank7GameBoyPlayerPalette77
	.4byte dSpriteBank7GameBoyPlayerPalette78
	.4byte dSpriteBank7GameBoyPlayerPalette79
	.4byte dSpriteBank7GameBoyPlayerPalette80
	.4byte dSpriteBank7GameBoyPlayerPalette81
	.4byte dSpriteBank7GameBoyPlayerPalette82
	.4byte dSpriteBank7GameBoyPlayerPalette83
	.4byte dSpriteBank7GameBoyPlayerPalette84
	.4byte dSpriteBank7GameBoyPlayerPalette85
	.4byte dSpriteBank7GameBoyPlayerPalette86
	.4byte dSpriteBank7GameBoyPlayerPalette87
	.4byte dSpriteBank7GameBoyPlayerPalette88
	.4byte dSpriteBank7GameBoyPlayerPalette89
	.4byte dSpriteBank7GameBoyPlayerPalette90
	.4byte dSpriteBank7GameBoyPlayerPalette91
	.4byte dSpriteBank7GameBoyPlayerPalette92
	.4byte dSpriteBank7GameBoyPlayerPalette93
	.4byte dSpriteBank7GameBoyPlayerPalette94
	.4byte dSpriteBank7GameBoyPlayerPalette95
	.4byte dSpriteBank7GameBoyPlayerPalette96
	.4byte dSpriteBank7GameBoyPlayerPalette97
	.4byte dSpriteBank7GameBoyPlayerPalette98
	.4byte dSpriteBank7GameBoyPlayerPalette99
	.4byte dSpriteBank7GameBoyPlayerPalette100
	.4byte dSpriteBank7GameBoyPlayerPalette101
	.4byte dSpriteBank7GameBoyPlayerPalette102
	.4byte dSpriteBank7GameBoyPlayerPalette103
	.4byte dSpriteBank7GameBoyPlayerPalette104
	.4byte dSpriteBank7GameBoyPlayerPalette105
	.4byte dSpriteBank7GameBoyPlayerPalette106
	.4byte dSpriteBank7GameBoyPlayerPalette107
	.4byte dSpriteBank7GameBoyPlayerPalette108
	.4byte dSpriteBank7GameBoyPlayerPalette109
	.4byte dSpriteBank7GameBoyPlayerPalette110
	.4byte dSpriteBank7GameBoyPlayerPalette111
	.4byte dSpriteBank7GameBoyPlayerPalette112
	.4byte dSpriteBank7GameBoyPlayerPalette113
	.4byte dSpriteBank7GameBoyPlayerPalette114
	.4byte dSpriteBank7GameBoyPlayerPalette115
	.4byte dSpriteBank7GameBoyPlayerPalette116
	.4byte dSpriteBank7GameBoyPlayerPalette117
	.4byte dSpriteBank7GameBoyPlayerPalette118
	.4byte dSpriteBank7GameBoyPlayerPalette119
	.4byte dSpriteBank7GameBoyPlayerPalette120
	.4byte dSpriteBank7GameBoyPlayerPalette121
	.4byte dSpriteBank7GameBoyPlayerPalette122
	.4byte dSpriteBank7GameBoyPlayerPalette123
	.4byte dSpriteBank7GameBoyPlayerPalette124
	.4byte dSpriteBank7GameBoyPlayerPalette125
	.4byte dSpriteBank7GameBoyPlayerPalette126
	.4byte dSpriteBank7GameBoyPlayerPalette127
	.4byte dSpriteBank7GameBoyPlayerPalette128
	.4byte dSpriteBank7GameBoyPlayerPalette129
	.4byte dSpriteBank7GameBoyPlayerPalette130
	.4byte dSpriteBank7GameBoyPlayerPalette131
	.4byte dSpriteBank7GameBoyPlayerPalette132
	.4byte dSpriteBank7GameBoyPlayerPalette133
	.4byte dSpriteBank7GameBoyPlayerPalette134
	.4byte dSpriteBank7GameBoyPlayerPalette135
	.4byte dSpriteBank7GameBoyPlayerPalette136
	.4byte dSpriteBank7GameBoyPlayerPalette137
	.4byte dSpriteBank7GameBoyPlayerPalette138
	.4byte dSpriteBank7GameBoyPlayerPalette139
	.4byte dSpriteBank7GameBoyPlayerPalette140
	.4byte dSpriteBank7GameBoyPlayerPalette141
	.4byte dSpriteBank7GameBoyPlayerPalette142
	.4byte dSpriteBank7GameBoyPlayerPalette143
	.4byte dSpriteBank7GameBoyPlayerPalette144
	.4byte dSpriteBank7GameBoyPlayerPalette145
	.4byte dSpriteBank7GameBoyPlayerPalette146
	.4byte dSpriteBank7GameBoyPlayerPalette147
	.4byte dSpriteBank7GameBoyPlayerPalette148
	.4byte dSpriteBank7GameBoyPlayerPalette149
	.4byte dSpriteBank7GameBoyPlayerPalette150
	.4byte dSpriteBank7GameBoyPlayerPalette151
	.4byte dSpriteBank7GameBoyPlayerPalette152
	.4byte dSpriteBank7GameBoyPlayerPalette153
	.4byte dSpriteBank7GameBoyPlayerPalette154
	.4byte dSpriteBank7GameBoyPlayerPalette155
	.4byte dSpriteBank7GameBoyPlayerPalette156
	.4byte dSpriteBank7GameBoyPlayerPalette157
	.4byte dSpriteBank7GameBoyPlayerPalette158
	.4byte dSpriteBank7GameBoyPlayerPalette159
	.4byte dSpriteBank7GameBoyPlayerPalette160
	.4byte dSpriteBank7GameBoyPlayerPalette161
	.4byte dSpriteBank7GameBoyPlayerPalette162
	.4byte dSpriteBank7GameBoyPlayerPalette163
	.4byte dSpriteBank7GameBoyPlayerPalette164
	.4byte dSpriteBank7GameBoyPlayerPalette165
	.4byte dSpriteBank7GameBoyPlayerPalette166
	.4byte dSpriteBank7GameBoyPlayerPalette167
	.4byte dSpriteBank7GameBoyPlayerPalette168
	.4byte dSpriteBank7GameBoyPlayerPalette169
	.4byte dSpriteBank7GameBoyPlayerPalette170
	.4byte dSpriteBank7GameBoyPlayerPalette171
	.4byte dSpriteBank7GameBoyPlayerPalette172
	.4byte dSpriteBank7GameBoyPlayerPalette173
	.4byte dSpriteBank7GameBoyPlayerPalette174
	.4byte dSpriteBank7GameBoyPlayerPalette175
	.4byte dSpriteBank7GameBoyPlayerPalette176
	.4byte dSpriteBank7GameBoyPlayerPalette177
	.4byte dSpriteBank7GameBoyPlayerPalette178
	.4byte dSpriteBank7GameBoyPlayerPalette179
	.4byte dSpriteBank7GameBoyPlayerPalette180
	.4byte dSpriteBank7GameBoyPlayerPalette181
	.4byte dSpriteBank7GameBoyPlayerPalette182
	.4byte dSpriteBank7GameBoyPlayerPalette183
	.4byte dSpriteBank7GameBoyPlayerPalette184
	.4byte dSpriteBank7GameBoyPlayerPalette185
	.4byte dSpriteBank7GameBoyPlayerPalette186
	.4byte dSpriteBank7GameBoyPlayerPalette187
	.4byte dSpriteBank7GameBoyPlayerPalette188
	.4byte dSpriteBank7GameBoyPlayerPalette189
	.4byte dSpriteBank7GameBoyPlayerPalette190
	.4byte dSpriteBank7GameBoyPlayerPalette191
	.4byte dSpriteBank7GameBoyPlayerPalette192
	.4byte dSpriteBank7GameBoyPlayerPalette193
	.4byte dSpriteBank7GameBoyPlayerPalette194
	.4byte dSpriteBank7GameBoyPlayerPalette195
	.4byte dSpriteBank7GameBoyPlayerPalette196
	.4byte dSpriteBank7GameBoyPlayerPalette197
	.4byte dSpriteBank7GameBoyPlayerPalette198
	.4byte dSpriteBank7GameBoyPlayerPalette199
	.4byte dSpriteBank7GameBoyPlayerPalette200
	.4byte dSpriteBank7GameBoyPlayerPalette201
	.4byte dSpriteBank7GameBoyPlayerPalette202
	.4byte dSpriteBank7GameBoyPlayerPalette203
	.4byte dSpriteBank7GameBoyPlayerPalette204
	.4byte dSpriteBank7GameBoyPlayerPalette205
	.4byte dSpriteBank7GameBoyPlayerPalette206
	.4byte dSpriteBank7GameBoyPlayerPalette207
	.4byte dSpriteBank7GameBoyPlayerPalette208
	.4byte dSpriteBank7GameBoyPlayerPalette209
	.4byte dSpriteBank7GameBoyPlayerPalette210
	.4byte dSpriteBank7GameBoyPlayerPalette211
	.4byte dSpriteBank7GameBoyPlayerPalette212
	.4byte dSpriteBank7GameBoyPlayerPalette213
	.4byte dSpriteBank7GameBoyPlayerPalette214
	.4byte dSpriteBank7GameBoyPlayerPalette215
	.4byte dSpriteBank7GameBoyPlayerPalette216
	.4byte dSpriteBank7GameBoyPlayerPalette217
	.4byte dSpriteBank7GameBoyPlayerPalette218
	.4byte dSpriteBank7GameBoyPlayerPalette219
	.4byte dSpriteBank7GameBoyPlayerPalette220
	.4byte dSpriteBank7GameBoyPlayerPalette221
	.4byte dSpriteBank7GameBoyPlayerPalette222
	.4byte dSpriteBank7GameBoyPlayerPalette223
	.4byte dSpriteBank7GameBoyPlayerPalette224
	.4byte dSpriteBank7GameBoyPlayerPalette225
	.4byte dSpriteBank7GameBoyPlayerPalette226
	.4byte dSpriteBank7GameBoyPlayerPalette227
	.4byte dSpriteBank7GameBoyPlayerPalette228
	.4byte dSpriteBank7GameBoyPlayerPalette229
	.4byte dSpriteBank7GameBoyPlayerPalette230
	.4byte dSpriteBank7GameBoyPlayerPalette231
	.4byte dSpriteBank7GameBoyPlayerPalette232
	.4byte dSpriteBank7GameBoyPlayerPalette233
	.4byte dSpriteBank7GameBoyPlayerPalette234
	.4byte dSpriteBank7GameBoyPlayerPalette235
	.4byte dSpriteBank7GameBoyPlayerPalette236
	.4byte dSpriteBank7GameBoyPlayerPalette237
	.4byte dSpriteBank7GameBoyPlayerPalette238
	.4byte dSpriteBank7GameBoyPlayerPalette239
	.4byte dSpriteBank7GameBoyPlayerPalette240
	.4byte dSpriteBank7GameBoyPlayerPalette241
	.4byte dSpriteBank7GameBoyPlayerPalette242
	.4byte dSpriteBank7GameBoyPlayerPalette243
	.4byte dSpriteBank7GameBoyPlayerPalette244
	.4byte dSpriteBank7GameBoyPlayerPalette245
	.4byte dSpriteBank7GameBoyPlayerPalette246
	.4byte dSpriteBank7GameBoyPlayerPalette247
	.4byte dSpriteBank7GameBoyPlayerPalette248
	.4byte dSpriteBank7GameBoyPlayerPalette249
	.4byte dSpriteBank7GameBoyPlayerPalette250
	.4byte dSpriteBank7GameBoyPlayerPalette251
	.4byte dSpriteBank7GameBoyPlayerPalette252
	.4byte dSpriteBank7GameBoyPlayerPalette253
	.4byte dSpriteBank7GameBoyPlayerPalette254
	.4byte dSpriteBank7GameBoyPlayerPalette255
	.4byte dSpriteBank7GameBoyPlayerPalette256
	.4byte dSpriteBank7GameBoyPlayerPalette257
	.4byte dSpriteBank7GameBoyPlayerPalette258
	.4byte dSpriteBank7GameBoyPlayerPalette259
	.4byte dSpriteBank7GameBoyPlayerPalette260
	.4byte dSpriteBank7GameBoyPlayerPalette261
	.4byte dSpriteBank7GameBoyPlayerPalette262
	.4byte dSpriteBank7GameBoyPlayerPalette263

	.global dSpriteBank7PaletteCounts
dSpriteBank7PaletteCounts: @ 083D5F00
	.byte 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 3, 3, 3, 1, 1, 1, 1, 1, 1, 4, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 4
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 8, 1
	.align 2, 0
