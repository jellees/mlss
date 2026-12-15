	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dObjectsSpriteInfo
dObjectsSpriteInfo: @ 083D03D0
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

	.global dObjectsSpriteAnimations
dObjectsSpriteAnimations: @ 083D0938
	.4byte dObjectsSpriteAnimation0 + 0x2d
	.4byte dObjectsSpriteAnimation1 + 0x83
	.4byte dObjectsSpriteAnimation2 + 0xd2
	.4byte dObjectsSpriteAnimation3 + 0x90
	.4byte dObjectsSpriteAnimation4 + 0x111
	.4byte dObjectsSpriteAnimation5 + 0x59
	.4byte dObjectsSpriteAnimation6 + 0xc
	.4byte dObjectsSpriteAnimation7 + 0x15
	.4byte dObjectsSpriteAnimation8 + 0x2b
	.4byte dObjectsSpriteAnimation9 + 0xe10
	.4byte dObjectsSpriteAnimation10 + 0x3c
	.4byte dObjectsSpriteAnimation11 + 0x41a
	.4byte dObjectsSpriteAnimation12 + 0x22
	.4byte dObjectsSpriteAnimation13 + 0x2e
	.4byte dObjectsSpriteAnimation14 + 0x11
	.4byte dObjectsSpriteAnimation15 + 0x2d
	.4byte dObjectsSpriteAnimation16 + 0xf
	.4byte dObjectsSpriteAnimation17 + 0xc
	.4byte dObjectsSpriteAnimation18 + 0xc
	.4byte dObjectsSpriteAnimation19 + 0x81f
	.4byte dObjectsSpriteAnimation20 + 0x131
	.4byte dObjectsSpriteAnimation21 + 0xc
	.4byte dObjectsSpriteAnimation22 + 0x22
	.4byte dObjectsSpriteAnimation23 + 0xf
	.4byte dObjectsSpriteAnimation24 + 0x77
	.4byte dObjectsSpriteAnimation25 + 0x730
	.4byte dObjectsSpriteAnimation26 + 0x3d
	.4byte dObjectsSpriteAnimation27 + 0x2d
	.4byte dObjectsSpriteAnimation28 + 0x107
	.4byte dObjectsSpriteAnimation29 + 0x18d
	.4byte dObjectsSpriteAnimation30 + 0xc8
	.4byte dObjectsSpriteAnimation31 + 0xc
	.4byte dObjectsSpriteAnimation32 + 0x88
	.4byte dObjectsSpriteAnimation33 + 0x56d
	.4byte dObjectsSpriteAnimation34 + 0x43
	.4byte dObjectsSpriteAnimation35 + 0x22
	.4byte dObjectsSpriteAnimation36 + 0xc
	.4byte dObjectsSpriteAnimation37 + 0x145
	.4byte dObjectsSpriteAnimation38 + 0x218
	.4byte dObjectsSpriteAnimation39 + 0x1b3
	.4byte dObjectsSpriteAnimation40 + 0xb6
	.4byte dObjectsSpriteAnimation41 + 0x22
	.4byte dObjectsSpriteAnimation42 + 0x3c
	.4byte dObjectsSpriteAnimation43 + 0xf
	.4byte dObjectsSpriteAnimation44 + 0x75
	.4byte dObjectsSpriteAnimation45 + 0xf
	.4byte dObjectsSpriteAnimation46 + 0x61b
	.4byte dObjectsSpriteAnimation47 + 0x9d
	.4byte dObjectsSpriteAnimation48 + 0x2b
	.4byte dObjectsSpriteAnimation49 + 0x17
	.4byte dObjectsSpriteAnimation50 + 0x50
	.4byte dObjectsSpriteAnimation51 + 0x1a
	.4byte dObjectsSpriteAnimation52 + 0x17e
	.4byte dObjectsSpriteAnimation53 + 0x5f
	.4byte dObjectsSpriteAnimation54 + 0x22
	.4byte dObjectsSpriteAnimation55 + 0x7d
	.4byte dObjectsSpriteAnimation56 + 0x17
	.4byte dObjectsSpriteAnimation57 + 0xd2
	.4byte dObjectsSpriteAnimation58 + 0x2f4
	.4byte dObjectsSpriteAnimation59 + 0xd1
	.4byte dObjectsSpriteAnimation60 + 0xdc
	.4byte dObjectsSpriteAnimation61 + 0x85
	.4byte dObjectsSpriteAnimation62 + 0x8f
	.4byte dObjectsSpriteAnimation63 + 0x15
	.4byte dObjectsSpriteAnimation64 + 0x15
	.4byte dObjectsSpriteAnimation65 + 0x1a
	.4byte dObjectsSpriteAnimation66 + 0xbb
	.4byte dObjectsSpriteAnimation67 + 0xd6
	.4byte dObjectsSpriteAnimation68 + 0xc1
	.4byte dObjectsSpriteAnimation69 + 0xd6
	.4byte dObjectsSpriteAnimation70 + 0xdc
	.4byte dObjectsSpriteAnimation71 + 0xa1
	.4byte dObjectsSpriteAnimation72 + 0xc
	.4byte dObjectsSpriteAnimation73 + 0x41
	.4byte dObjectsSpriteAnimation74 + 0xd5
	.4byte dObjectsSpriteAnimation75 + 0xc
	.4byte dObjectsSpriteAnimation76 + 0xed
	.4byte dObjectsSpriteAnimation77 + 0x339
	.4byte dObjectsSpriteAnimation78 + 0x54
	.4byte dObjectsSpriteAnimation79 + 0x17
	.4byte dObjectsSpriteAnimation80 + 0x44
	.4byte dObjectsSpriteAnimation81 + 0x3c
	.4byte dObjectsSpriteAnimation82 + 0x17
	.4byte dObjectsSpriteAnimation83 + 0x11
	.4byte dObjectsSpriteAnimation84 + 0x9a
	.4byte dObjectsSpriteAnimation85 + 0x8d
	.4byte dObjectsSpriteAnimation86 + 0x2c3
	.4byte dObjectsSpriteAnimation87 + 0x122
	.4byte dObjectsSpriteAnimation88 + 0xd0
	.4byte dObjectsSpriteAnimation89 + 0xde
	.4byte dObjectsSpriteAnimation90 + 0x31
	.4byte dObjectsSpriteAnimation91 + 0x79
	.4byte dObjectsSpriteAnimation92 + 0x274
	.4byte dObjectsSpriteAnimation93 + 0x61
	.4byte dObjectsSpriteAnimation94 + 0x10a
	.4byte dObjectsSpriteAnimation95 + 0x1a8
	.4byte dObjectsSpriteAnimation96 + 0x59e
	.4byte dObjectsSpriteAnimation97 + 0x119
	.4byte dObjectsSpriteAnimation98 + 0xec
	.4byte dObjectsSpriteAnimation99 + 0xd4
	.4byte dObjectsSpriteAnimation100 + 0x11
	.4byte dObjectsSpriteAnimation101 + 0x22
	.4byte dObjectsSpriteAnimation102 + 0x11d
	.4byte dObjectsSpriteAnimation103 + 0xc
	.4byte dObjectsSpriteAnimation104 + 0xc
	.4byte dObjectsSpriteAnimation105 + 0x9b
	.4byte dObjectsSpriteAnimation106 + 0xc
	.4byte dObjectsSpriteAnimation107 + 0x129
	.4byte dObjectsSpriteAnimation108 + 0x10d
	.4byte dObjectsSpriteAnimation109 + 0x67
	.4byte dObjectsSpriteAnimation110 + 0x19
	.4byte dObjectsSpriteAnimation111 + 0xc
	.4byte dObjectsSpriteAnimation112 + 0x31
	.4byte dObjectsSpriteAnimation113 + 0xf1
	.4byte dObjectsSpriteAnimation114 + 0xa7
	.4byte dObjectsSpriteAnimation115 + 0xf
	.4byte dObjectsSpriteAnimation116 + 0x43
	.4byte dObjectsSpriteAnimation117 + 0x39
	.4byte dObjectsSpriteAnimation118 + 0x166
	.4byte dObjectsSpriteAnimation119 + 0x124
	.4byte dObjectsSpriteAnimation120 + 0x1c3
	.4byte dObjectsSpriteAnimation121 + 0x11
	.4byte dObjectsSpriteAnimation122 + 0xc
	.4byte dObjectsSpriteAnimation123 + 0xf
	.4byte dObjectsSpriteAnimation124 + 0x2d
	.4byte dObjectsSpriteAnimation125 + 0xc3
	.4byte dObjectsSpriteAnimation126 + 0xc
	.4byte dObjectsSpriteAnimation127 + 0x343
	.4byte dObjectsSpriteAnimation128 + 0x1d
	.4byte dObjectsSpriteAnimation129 + 0x2e
	.4byte dObjectsSpriteAnimation130 + 0xf7
	.4byte dObjectsSpriteAnimation131 + 0x19
	.4byte dObjectsSpriteAnimation132 + 0x181
	.4byte dObjectsSpriteAnimation133 + 0x180
	.4byte dObjectsSpriteAnimation134 + 0x98
	.4byte dObjectsSpriteAnimation135 + 0x2b
	.4byte dObjectsSpriteAnimation136 + 0x15
	.4byte dObjectsSpriteAnimation137 + 0x51
	.4byte dObjectsSpriteAnimation138 + 0xf
	.4byte dObjectsSpriteAnimation139 + 0x2b
	.4byte dObjectsSpriteAnimation140 + 0x72
	.4byte dObjectsSpriteAnimation141 + 0xf
	.4byte dObjectsSpriteAnimation142 + 0xc
	.4byte dObjectsSpriteAnimation143 + 0xd
	.4byte dObjectsSpriteAnimation144 + 0x109
	.4byte dObjectsSpriteAnimation145 + 0x77
	.4byte dObjectsSpriteAnimation146 + 0x85
	.4byte dObjectsSpriteAnimation147 + 0x21f
	.4byte dObjectsSpriteAnimation148 + 0x75
	.4byte dObjectsSpriteAnimation149 + 0x7f
	.4byte dObjectsSpriteAnimation150 + 0x114
	.4byte dObjectsSpriteAnimation151 + 0x471
	.4byte dObjectsSpriteAnimation152 + 0x60
	.4byte dObjectsSpriteAnimation153 + 0xce
	.4byte dObjectsSpriteAnimation154 + 0x64
	.4byte dObjectsSpriteAnimation155 + 0x11
	.4byte dObjectsSpriteAnimation156 + 0x31
	.4byte dObjectsSpriteAnimation157 + 0xc
	.4byte dObjectsSpriteAnimation158 + 0x22
	.4byte dObjectsSpriteAnimation159 + 0x183
	.4byte dObjectsSpriteAnimation160 + 0x18f
	.4byte dObjectsSpriteAnimation161 + 0x20
	.4byte dObjectsSpriteAnimation162 + 0xf
	.4byte dObjectsSpriteAnimation163 + 0x36
	.4byte dObjectsSpriteAnimation164 + 0x64
	.4byte dObjectsSpriteAnimation165 + 0x2d
	.4byte dObjectsSpriteAnimation166 + 0x1ea
	.4byte dObjectsSpriteAnimation167 + 0x16f
	.4byte dObjectsSpriteAnimation168 + 0x14c
	.4byte dObjectsSpriteAnimation169 + 0x70
	.4byte dObjectsSpriteAnimation170 + 0x6b
	.4byte dObjectsSpriteAnimation171 + 0x2d
	.4byte dObjectsSpriteAnimation172 + 0xe7
	.4byte dObjectsSpriteAnimation173 + 0x2b4
	.4byte dObjectsSpriteAnimation174 + 0x284
	.4byte dObjectsSpriteAnimation175 + 0x17
	.4byte dObjectsSpriteAnimation176 + 0x57
	.4byte dObjectsSpriteAnimation177 + 0xc
	.4byte dObjectsSpriteAnimation178 + 0x323
	.4byte dObjectsSpriteAnimation179 + 0x36
	.4byte dObjectsSpriteAnimation180 + 0x135
	.4byte dObjectsSpriteAnimation181 + 0x21
	.4byte dObjectsSpriteAnimation182 + 0x6d
	.4byte dObjectsSpriteAnimation183 + 0xc3
	.4byte dObjectsSpriteAnimation184 + 0xc
	.4byte dObjectsSpriteAnimation185 + 0xc
	.4byte dObjectsSpriteAnimation186 + 0x36
	.4byte dObjectsSpriteAnimation187 + 0xc
	.4byte dObjectsSpriteAnimation188 + 0x1d
	.4byte dObjectsSpriteAnimation189 + 0x208
	.4byte dObjectsSpriteAnimation190 + 0x2d
	.4byte dObjectsSpriteAnimation191 + 0xdf
	.4byte dObjectsSpriteAnimation192 + 0x6e
	.4byte dObjectsSpriteAnimation193 + 0x402
	.4byte dObjectsSpriteAnimation194 + 0x43
	.4byte dObjectsSpriteAnimation195 + 0x9b
	.4byte dObjectsSpriteAnimation196 + 0x59
	.4byte dObjectsSpriteAnimation197 + 0x2d
	.4byte dObjectsSpriteAnimation198 + 0x58
	.4byte dObjectsSpriteAnimation199 + 0x1d6
	.4byte dObjectsSpriteAnimation200 + 0x61
	.4byte dObjectsSpriteAnimation201 + 0xbe
	.4byte dObjectsSpriteAnimation202 + 0x178
	.4byte dObjectsSpriteAnimation203 + 0xc
	.4byte dObjectsSpriteAnimation204 + 0x949
	.4byte dObjectsSpriteAnimation205 + 0x8ad
	.4byte dObjectsSpriteAnimation206 + 0x67
	.4byte dObjectsSpriteAnimation207 + 0xd
	.4byte dObjectsSpriteAnimation208 + 0x15f
	.4byte dObjectsSpriteAnimation209 + 0x5ec
	.4byte dObjectsSpriteAnimation210 + 0x22
	.4byte dObjectsSpriteAnimation211 + 0x46
	.4byte dObjectsSpriteAnimation212 + 0xc
	.4byte dObjectsSpriteAnimation213 + 0x15
	.4byte dObjectsSpriteAnimation214 + 0x17
	.4byte dObjectsSpriteAnimation215 + 0x177
	.4byte dObjectsSpriteAnimation216 + 0x22
	.4byte dObjectsSpriteAnimation217 + 0x15
	.4byte dObjectsSpriteAnimation218 + 0x29
	.4byte dObjectsSpriteAnimation219 + 0x8e
	.4byte dObjectsSpriteAnimation220 + 0x24
	.4byte dObjectsSpriteAnimation221 + 0x57
	.4byte dObjectsSpriteAnimation222 + 0xa93
	.4byte dObjectsSpriteAnimation223 + 0xf
	.4byte dObjectsSpriteAnimation224 + 0x61
	.4byte dObjectsSpriteAnimation225 + 0x7d
	.4byte dObjectsSpriteAnimation226 + 0x43
	.4byte dObjectsSpriteAnimation227 + 0x64
	.4byte dObjectsSpriteAnimation228 + 0x3f6
	.4byte dObjectsSpriteAnimation229 + 0x3f6
	.4byte dObjectsSpriteAnimation230 + 0xc
	.4byte dObjectsSpriteAnimation231 + 0x22
	.4byte dObjectsSpriteAnimation232 + 0x8b
	.4byte dObjectsSpriteAnimation233 + 0xc
	.4byte dObjectsSpriteAnimation234 + 0x1d
	.4byte dObjectsSpriteAnimation235 + 0x27
	.4byte dObjectsSpriteAnimation236 + 0x32
	.4byte dObjectsSpriteAnimation237 + 0xf
	.4byte dObjectsSpriteAnimation238 + 0xc
	.4byte dObjectsSpriteAnimation239 + 0x61b
	.4byte dObjectsSpriteAnimation240 + 0x61b
	.4byte dObjectsSpriteAnimation241 + 0xc
	.4byte dObjectsSpriteAnimation242 + 0x967
	.4byte dObjectsSpriteAnimation243 + 0x74
	.4byte dObjectsSpriteAnimation244 + 0x109
	.4byte dObjectsSpriteAnimation245 + 0x15
	.4byte dObjectsSpriteAnimation246 + 0xc
	.4byte dObjectsSpriteAnimation247 + 0xc
	.4byte dObjectsSpriteAnimation248 + 0xf
	.4byte dObjectsSpriteAnimation249 + 0x22
	.4byte dObjectsSpriteAnimation250 + 0x22
	.4byte dObjectsSpriteAnimation251 + 0x67
	.4byte dObjectsSpriteAnimation252 + 0xbf
	.4byte dObjectsSpriteAnimation253 + 0x21
	.4byte dObjectsSpriteAnimation254 + 0xd8
	.4byte dObjectsSpriteAnimation255 + 0x1d
	.4byte dObjectsSpriteAnimation256 + 0x28
	.4byte dObjectsSpriteAnimation257 + 0x28
	.4byte dObjectsSpriteAnimation258 + 0x2ed
	.4byte dObjectsSpriteAnimation259 + 0x2ed
	.4byte dObjectsSpriteAnimation260 + 0x2ed
	.4byte dObjectsSpriteAnimation261 + 0x2ed
	.4byte dObjectsSpriteAnimation262 + 0x3f6
	.4byte dObjectsSpriteAnimation263 + 0x3f6
	.4byte dObjectsSpriteAnimation264 + 0x3f6
	.4byte dObjectsSpriteAnimation265 + 0x3f6
	.4byte dObjectsSpriteAnimation266 + 0x74d
	.4byte dObjectsSpriteAnimation267 + 0xc
	.4byte dObjectsSpriteAnimation268 + 0x9f
	.4byte dObjectsSpriteAnimation269 + 0x243
	.4byte dObjectsSpriteAnimation270 + 0x171
	.4byte dObjectsSpriteAnimation271 + 0x392
	.4byte dObjectsSpriteAnimation272 + 0x3c
	.4byte dObjectsSpriteAnimation273 + 0xc8
	.4byte dObjectsSpriteAnimation274 + 0x17
	.4byte dObjectsSpriteAnimation275 + 0x22
	.4byte dObjectsSpriteAnimation276 + 0x6f
	.4byte dObjectsSpriteAnimation277 + 0x57
	.4byte dObjectsSpriteAnimation278 + 0x57
	.4byte dObjectsSpriteAnimation279 + 0x6f
	.4byte dObjectsSpriteAnimation280 + 0x216
	.4byte dObjectsSpriteAnimation281 + 0xc
	.4byte dObjectsSpriteAnimation282 + 0x8f
	.4byte dObjectsSpriteAnimation283 + 0xd6
	.4byte dObjectsSpriteAnimation284 + 0x166
	.4byte dObjectsSpriteAnimation285 + 0x90
	.4byte dObjectsSpriteAnimation286 + 0xba
	.4byte dObjectsSpriteAnimation287 + 0x3d
	.4byte dObjectsSpriteAnimation288 + 0x87
	.4byte dObjectsSpriteAnimation289 + 0x151
	.4byte dObjectsSpriteAnimation290 + 0x21
	.4byte dObjectsSpriteAnimation291 + 0xf
	.4byte dObjectsSpriteAnimation292 + 0xcc
	.4byte dObjectsSpriteAnimation293 + 0x232
	.4byte dObjectsSpriteAnimation294 + 0x68
	.4byte dObjectsSpriteAnimation295 + 0x33
	.4byte dObjectsSpriteAnimation296 + 0x2d
	.4byte dObjectsSpriteAnimation297 + 0x498
	.4byte dObjectsSpriteAnimation298 + 0x63
	.4byte dObjectsSpriteAnimation299 + 0xd33
	.4byte dObjectsSpriteAnimation300 + 0x426
	.4byte dObjectsSpriteAnimation301 + 0xc
	.4byte dObjectsSpriteAnimation302 + 0xc
	.4byte dObjectsSpriteAnimation303 + 0xc
	.4byte dObjectsSpriteAnimation304 + 0xc
	.4byte dObjectsSpriteAnimation305 + 0xc

dObjectsSpritePalette0: @ 083D0E00
	.incbin "assets/sprites/objects/palettes/0.gbapal"
dObjectsSpriteGameBoyPlayerPalette0: @ 083D0E20
	.incbin "assets/sprites/objects/palettes/0_gbp.gbapal"
dObjectsSpritePalette1: @ 083D0E40
	.incbin "assets/sprites/objects/palettes/1.gbapal"
dObjectsSpriteGameBoyPlayerPalette1: @ 083D0E60
	.incbin "assets/sprites/objects/palettes/1_gbp.gbapal"
dObjectsSpritePalette2: @ 083D0E80
	.incbin "assets/sprites/objects/palettes/2.gbapal"
dObjectsSpriteGameBoyPlayerPalette2: @ 083D0EA0
	.incbin "assets/sprites/objects/palettes/2_gbp.gbapal"
dObjectsSpritePalette3: @ 083D0EC0
	.incbin "assets/sprites/objects/palettes/3.gbapal"
dObjectsSpriteGameBoyPlayerPalette3: @ 083D0EE0
	.incbin "assets/sprites/objects/palettes/3_gbp.gbapal"
dObjectsSpritePalette4: @ 083D0F00
	.incbin "assets/sprites/objects/palettes/4.gbapal"
dObjectsSpriteGameBoyPlayerPalette4: @ 083D0F20
	.incbin "assets/sprites/objects/palettes/4_gbp.gbapal"
dObjectsSpritePalette5: @ 083D0F40
	.incbin "assets/sprites/objects/palettes/5.gbapal"
dObjectsSpriteGameBoyPlayerPalette5: @ 083D0F60
	.incbin "assets/sprites/objects/palettes/5_gbp.gbapal"
dObjectsSpritePalette6: @ 083D0F80
	.incbin "assets/sprites/objects/palettes/6.gbapal"
dObjectsSpriteGameBoyPlayerPalette6: @ 083D0FC0
	.incbin "assets/sprites/objects/palettes/6_gbp.gbapal"
dObjectsSpritePalette7: @ 083D1000
	.incbin "assets/sprites/objects/palettes/7.gbapal"
dObjectsSpriteGameBoyPlayerPalette7: @ 083D1020
	.incbin "assets/sprites/objects/palettes/7_gbp.gbapal"
dObjectsSpritePalette8: @ 083D1040
	.incbin "assets/sprites/objects/palettes/8.gbapal"
dObjectsSpriteGameBoyPlayerPalette8: @ 083D1060
	.incbin "assets/sprites/objects/palettes/8_gbp.gbapal"
dObjectsSpritePalette9: @ 083D1080
	.incbin "assets/sprites/objects/palettes/9.gbapal"
dObjectsSpriteGameBoyPlayerPalette9: @ 083D10A0
	.incbin "assets/sprites/objects/palettes/9_gbp.gbapal"
dObjectsSpritePalette10: @ 083D10C0
	.incbin "assets/sprites/objects/palettes/10.gbapal"
dObjectsSpriteGameBoyPlayerPalette10: @ 083D10E0
	.incbin "assets/sprites/objects/palettes/10_gbp.gbapal"
dObjectsSpritePalette11: @ 083D1100
	.incbin "assets/sprites/objects/palettes/11.gbapal"
dObjectsSpriteGameBoyPlayerPalette11: @ 083D1120
	.incbin "assets/sprites/objects/palettes/11_gbp.gbapal"
dObjectsSpritePalette12: @ 083D1140
	.incbin "assets/sprites/objects/palettes/12.gbapal"
dObjectsSpriteGameBoyPlayerPalette12: @ 083D1160
	.incbin "assets/sprites/objects/palettes/12_gbp.gbapal"
dObjectsSpritePalette13: @ 083D1180
	.incbin "assets/sprites/objects/palettes/13.gbapal"
dObjectsSpriteGameBoyPlayerPalette13: @ 083D11A0
	.incbin "assets/sprites/objects/palettes/13_gbp.gbapal"
dObjectsSpritePalette14: @ 083D11C0
	.incbin "assets/sprites/objects/palettes/14.gbapal"
dObjectsSpriteGameBoyPlayerPalette14: @ 083D11E0
	.incbin "assets/sprites/objects/palettes/14_gbp.gbapal"
dObjectsSpritePalette15: @ 083D1200
	.incbin "assets/sprites/objects/palettes/15.gbapal"
dObjectsSpriteGameBoyPlayerPalette15: @ 083D1220
	.incbin "assets/sprites/objects/palettes/15_gbp.gbapal"
dObjectsSpritePalette16: @ 083D1240
	.incbin "assets/sprites/objects/palettes/16.gbapal"
dObjectsSpriteGameBoyPlayerPalette16: @ 083D1260
	.incbin "assets/sprites/objects/palettes/16_gbp.gbapal"
dObjectsSpritePalette17: @ 083D1280
	.incbin "assets/sprites/objects/palettes/17.gbapal"
dObjectsSpriteGameBoyPlayerPalette17: @ 083D12A0
	.incbin "assets/sprites/objects/palettes/17_gbp.gbapal"
dObjectsSpritePalette18: @ 083D12C0
	.incbin "assets/sprites/objects/palettes/18.gbapal"
dObjectsSpriteGameBoyPlayerPalette18: @ 083D12E0
	.incbin "assets/sprites/objects/palettes/18_gbp.gbapal"
dObjectsSpritePalette19: @ 083D1300
	.incbin "assets/sprites/objects/palettes/19.gbapal"
dObjectsSpriteGameBoyPlayerPalette19: @ 083D1320
	.incbin "assets/sprites/objects/palettes/19_gbp.gbapal"
dObjectsSpritePalette20: @ 083D1340
	.incbin "assets/sprites/objects/palettes/20.gbapal"
dObjectsSpriteGameBoyPlayerPalette20: @ 083D1360
	.incbin "assets/sprites/objects/palettes/20_gbp.gbapal"
dObjectsSpritePalette21: @ 083D1380
	.incbin "assets/sprites/objects/palettes/21.gbapal"
dObjectsSpriteGameBoyPlayerPalette21: @ 083D13A0
	.incbin "assets/sprites/objects/palettes/21_gbp.gbapal"
dObjectsSpritePalette22: @ 083D13C0
	.incbin "assets/sprites/objects/palettes/22.gbapal"
dObjectsSpriteGameBoyPlayerPalette22: @ 083D13E0
	.incbin "assets/sprites/objects/palettes/22_gbp.gbapal"
dObjectsSpritePalette23: @ 083D1400
	.incbin "assets/sprites/objects/palettes/23.gbapal"
dObjectsSpriteGameBoyPlayerPalette23: @ 083D1420
	.incbin "assets/sprites/objects/palettes/23_gbp.gbapal"
dObjectsSpritePalette24: @ 083D1440
	.incbin "assets/sprites/objects/palettes/24.gbapal"
dObjectsSpriteGameBoyPlayerPalette24: @ 083D1460
	.incbin "assets/sprites/objects/palettes/24_gbp.gbapal"
dObjectsSpritePalette25: @ 083D1480
	.incbin "assets/sprites/objects/palettes/25.gbapal"
dObjectsSpriteGameBoyPlayerPalette25: @ 083D14A0
	.incbin "assets/sprites/objects/palettes/25_gbp.gbapal"
dObjectsSpritePalette26: @ 083D14C0
	.incbin "assets/sprites/objects/palettes/26.gbapal"
dObjectsSpriteGameBoyPlayerPalette26: @ 083D14E0
	.incbin "assets/sprites/objects/palettes/26_gbp.gbapal"
dObjectsSpritePalette27: @ 083D1500
	.incbin "assets/sprites/objects/palettes/27.gbapal"
dObjectsSpriteGameBoyPlayerPalette27: @ 083D1520
	.incbin "assets/sprites/objects/palettes/27_gbp.gbapal"
dObjectsSpritePalette28: @ 083D1540
	.incbin "assets/sprites/objects/palettes/28.gbapal"
dObjectsSpriteGameBoyPlayerPalette28: @ 083D1560
	.incbin "assets/sprites/objects/palettes/28_gbp.gbapal"
dObjectsSpritePalette29: @ 083D1580
	.incbin "assets/sprites/objects/palettes/29.gbapal"
dObjectsSpriteGameBoyPlayerPalette29: @ 083D15A0
	.incbin "assets/sprites/objects/palettes/29_gbp.gbapal"
dObjectsSpritePalette30: @ 083D15C0
	.incbin "assets/sprites/objects/palettes/30.gbapal"
dObjectsSpriteGameBoyPlayerPalette30: @ 083D15E0
	.incbin "assets/sprites/objects/palettes/30_gbp.gbapal"
dObjectsSpritePalette31: @ 083D1600
	.incbin "assets/sprites/objects/palettes/31.gbapal"
dObjectsSpriteGameBoyPlayerPalette31: @ 083D1620
	.incbin "assets/sprites/objects/palettes/31_gbp.gbapal"
dObjectsSpritePalette32: @ 083D1640
	.incbin "assets/sprites/objects/palettes/32.gbapal"
dObjectsSpriteGameBoyPlayerPalette32: @ 083D1660
	.incbin "assets/sprites/objects/palettes/32_gbp.gbapal"
dObjectsSpritePalette33: @ 083D1680
	.incbin "assets/sprites/objects/palettes/33.gbapal"
dObjectsSpriteGameBoyPlayerPalette33: @ 083D16A0
	.incbin "assets/sprites/objects/palettes/33_gbp.gbapal"
dObjectsSpritePalette34: @ 083D16C0
	.incbin "assets/sprites/objects/palettes/34.gbapal"
dObjectsSpriteGameBoyPlayerPalette34: @ 083D16E0
	.incbin "assets/sprites/objects/palettes/34_gbp.gbapal"
dObjectsSpritePalette35: @ 083D1700
	.incbin "assets/sprites/objects/palettes/35.gbapal"
dObjectsSpriteGameBoyPlayerPalette35: @ 083D1720
	.incbin "assets/sprites/objects/palettes/35_gbp.gbapal"
dObjectsSpritePalette36: @ 083D1740
	.incbin "assets/sprites/objects/palettes/36.gbapal"
dObjectsSpriteGameBoyPlayerPalette36: @ 083D1760
	.incbin "assets/sprites/objects/palettes/36_gbp.gbapal"
dObjectsSpritePalette37: @ 083D1780
	.incbin "assets/sprites/objects/palettes/37.gbapal"
dObjectsSpriteGameBoyPlayerPalette37: @ 083D17A0
	.incbin "assets/sprites/objects/palettes/37_gbp.gbapal"
dObjectsSpritePalette38: @ 083D17C0
	.incbin "assets/sprites/objects/palettes/38.gbapal"
dObjectsSpriteGameBoyPlayerPalette38: @ 083D17E0
	.incbin "assets/sprites/objects/palettes/38_gbp.gbapal"
dObjectsSpritePalette39: @ 083D1800
	.incbin "assets/sprites/objects/palettes/39.gbapal"
dObjectsSpriteGameBoyPlayerPalette39: @ 083D1820
	.incbin "assets/sprites/objects/palettes/39_gbp.gbapal"
dObjectsSpritePalette40: @ 083D1840
	.incbin "assets/sprites/objects/palettes/40.gbapal"
dObjectsSpriteGameBoyPlayerPalette40: @ 083D1860
	.incbin "assets/sprites/objects/palettes/40_gbp.gbapal"
dObjectsSpritePalette41: @ 083D1880
	.incbin "assets/sprites/objects/palettes/41.gbapal"
dObjectsSpriteGameBoyPlayerPalette41: @ 083D18A0
	.incbin "assets/sprites/objects/palettes/41_gbp.gbapal"
dObjectsSpritePalette42: @ 083D18C0
	.incbin "assets/sprites/objects/palettes/42.gbapal"
dObjectsSpriteGameBoyPlayerPalette42: @ 083D18E0
	.incbin "assets/sprites/objects/palettes/42_gbp.gbapal"
dObjectsSpritePalette43: @ 083D1900
	.incbin "assets/sprites/objects/palettes/43.gbapal"
dObjectsSpriteGameBoyPlayerPalette43: @ 083D1920
	.incbin "assets/sprites/objects/palettes/43_gbp.gbapal"
dObjectsSpritePalette44: @ 083D1940
	.incbin "assets/sprites/objects/palettes/44.gbapal"
dObjectsSpriteGameBoyPlayerPalette44: @ 083D1960
	.incbin "assets/sprites/objects/palettes/44_gbp.gbapal"
dObjectsSpritePalette45: @ 083D1980
	.incbin "assets/sprites/objects/palettes/45.gbapal"
dObjectsSpriteGameBoyPlayerPalette45: @ 083D19A0
	.incbin "assets/sprites/objects/palettes/45_gbp.gbapal"
dObjectsSpritePalette46: @ 083D19C0
	.incbin "assets/sprites/objects/palettes/46.gbapal"
dObjectsSpriteGameBoyPlayerPalette46: @ 083D19E0
	.incbin "assets/sprites/objects/palettes/46_gbp.gbapal"
dObjectsSpritePalette47: @ 083D1A00
	.incbin "assets/sprites/objects/palettes/47.gbapal"
dObjectsSpriteGameBoyPlayerPalette47: @ 083D1A20
	.incbin "assets/sprites/objects/palettes/47_gbp.gbapal"
dObjectsSpritePalette48: @ 083D1A40
	.incbin "assets/sprites/objects/palettes/48.gbapal"
dObjectsSpriteGameBoyPlayerPalette48: @ 083D1A60
	.incbin "assets/sprites/objects/palettes/48_gbp.gbapal"
dObjectsSpritePalette49: @ 083D1A80
	.incbin "assets/sprites/objects/palettes/49.gbapal"
dObjectsSpriteGameBoyPlayerPalette49: @ 083D1AA0
	.incbin "assets/sprites/objects/palettes/49_gbp.gbapal"
dObjectsSpritePalette50: @ 083D1AC0
	.incbin "assets/sprites/objects/palettes/50.gbapal"
dObjectsSpriteGameBoyPlayerPalette50: @ 083D1AE0
	.incbin "assets/sprites/objects/palettes/50_gbp.gbapal"
dObjectsSpritePalette51: @ 083D1B00
	.incbin "assets/sprites/objects/palettes/51.gbapal"
dObjectsSpriteGameBoyPlayerPalette51: @ 083D1B20
	.incbin "assets/sprites/objects/palettes/51_gbp.gbapal"
dObjectsSpritePalette52: @ 083D1B40
	.incbin "assets/sprites/objects/palettes/52.gbapal"
dObjectsSpriteGameBoyPlayerPalette52: @ 083D1B60
	.incbin "assets/sprites/objects/palettes/52_gbp.gbapal"
dObjectsSpritePalette53: @ 083D1B80
	.incbin "assets/sprites/objects/palettes/53.gbapal"
dObjectsSpriteGameBoyPlayerPalette53: @ 083D1BA0
	.incbin "assets/sprites/objects/palettes/53_gbp.gbapal"
dObjectsSpritePalette54: @ 083D1BC0
	.incbin "assets/sprites/objects/palettes/54.gbapal"
dObjectsSpriteGameBoyPlayerPalette54: @ 083D1BE0
	.incbin "assets/sprites/objects/palettes/54_gbp.gbapal"
dObjectsSpritePalette55: @ 083D1C00
	.incbin "assets/sprites/objects/palettes/55.gbapal"
dObjectsSpriteGameBoyPlayerPalette55: @ 083D1C20
	.incbin "assets/sprites/objects/palettes/55_gbp.gbapal"
dObjectsSpritePalette56: @ 083D1C40
	.incbin "assets/sprites/objects/palettes/56.gbapal"
dObjectsSpriteGameBoyPlayerPalette56: @ 083D1CC0
	.incbin "assets/sprites/objects/palettes/56_gbp.gbapal"
dObjectsSpritePalette57: @ 083D1D40
	.incbin "assets/sprites/objects/palettes/57.gbapal"
dObjectsSpriteGameBoyPlayerPalette57: @ 083D1D60
	.incbin "assets/sprites/objects/palettes/57_gbp.gbapal"
dObjectsSpritePalette58: @ 083D1D80
	.incbin "assets/sprites/objects/palettes/58.gbapal"
dObjectsSpriteGameBoyPlayerPalette58: @ 083D1DA0
	.incbin "assets/sprites/objects/palettes/58_gbp.gbapal"
dObjectsSpritePalette59: @ 083D1DC0
	.incbin "assets/sprites/objects/palettes/59.gbapal"
dObjectsSpriteGameBoyPlayerPalette59: @ 083D1DE0
	.incbin "assets/sprites/objects/palettes/59_gbp.gbapal"
dObjectsSpritePalette60: @ 083D1E00
	.incbin "assets/sprites/objects/palettes/60.gbapal"
dObjectsSpriteGameBoyPlayerPalette60: @ 083D1E20
	.incbin "assets/sprites/objects/palettes/60_gbp.gbapal"
dObjectsSpritePalette61: @ 083D1E40
	.incbin "assets/sprites/objects/palettes/61.gbapal"
dObjectsSpriteGameBoyPlayerPalette61: @ 083D1E60
	.incbin "assets/sprites/objects/palettes/61_gbp.gbapal"
dObjectsSpritePalette62: @ 083D1E80
	.incbin "assets/sprites/objects/palettes/62.gbapal"
dObjectsSpriteGameBoyPlayerPalette62: @ 083D1EA0
	.incbin "assets/sprites/objects/palettes/62_gbp.gbapal"
dObjectsSpritePalette63: @ 083D1EC0
	.incbin "assets/sprites/objects/palettes/63.gbapal"
dObjectsSpriteGameBoyPlayerPalette63: @ 083D1EE0
	.incbin "assets/sprites/objects/palettes/63_gbp.gbapal"
dObjectsSpritePalette64: @ 083D1F00
	.incbin "assets/sprites/objects/palettes/64.gbapal"
dObjectsSpriteGameBoyPlayerPalette64: @ 083D1F20
	.incbin "assets/sprites/objects/palettes/64_gbp.gbapal"
dObjectsSpritePalette65: @ 083D1F40
	.incbin "assets/sprites/objects/palettes/65.gbapal"
dObjectsSpriteGameBoyPlayerPalette65: @ 083D1F60
	.incbin "assets/sprites/objects/palettes/65_gbp.gbapal"
dObjectsSpritePalette66: @ 083D1F80
	.incbin "assets/sprites/objects/palettes/66.gbapal"
dObjectsSpriteGameBoyPlayerPalette66: @ 083D1FA0
	.incbin "assets/sprites/objects/palettes/66_gbp.gbapal"
dObjectsSpritePalette67: @ 083D1FC0
	.incbin "assets/sprites/objects/palettes/67.gbapal"
dObjectsSpriteGameBoyPlayerPalette67: @ 083D1FE0
	.incbin "assets/sprites/objects/palettes/67_gbp.gbapal"
dObjectsSpritePalette68: @ 083D2000
	.incbin "assets/sprites/objects/palettes/68.gbapal"
dObjectsSpriteGameBoyPlayerPalette68: @ 083D2020
	.incbin "assets/sprites/objects/palettes/68_gbp.gbapal"
dObjectsSpritePalette69: @ 083D2040
	.incbin "assets/sprites/objects/palettes/69.gbapal"
dObjectsSpriteGameBoyPlayerPalette69: @ 083D2060
	.incbin "assets/sprites/objects/palettes/69_gbp.gbapal"
dObjectsSpritePalette70: @ 083D2080
	.incbin "assets/sprites/objects/palettes/70.gbapal"
dObjectsSpriteGameBoyPlayerPalette70: @ 083D20A0
	.incbin "assets/sprites/objects/palettes/70_gbp.gbapal"
dObjectsSpritePalette71: @ 083D20C0
	.incbin "assets/sprites/objects/palettes/71.gbapal"
dObjectsSpriteGameBoyPlayerPalette71: @ 083D20E0
	.incbin "assets/sprites/objects/palettes/71_gbp.gbapal"
dObjectsSpritePalette72: @ 083D2100
	.incbin "assets/sprites/objects/palettes/72.gbapal"
dObjectsSpriteGameBoyPlayerPalette72: @ 083D2120
	.incbin "assets/sprites/objects/palettes/72_gbp.gbapal"
dObjectsSpritePalette73: @ 083D2140
	.incbin "assets/sprites/objects/palettes/73.gbapal"
dObjectsSpriteGameBoyPlayerPalette73: @ 083D2160
	.incbin "assets/sprites/objects/palettes/73_gbp.gbapal"
dObjectsSpritePalette74: @ 083D2180
	.incbin "assets/sprites/objects/palettes/74.gbapal"
dObjectsSpriteGameBoyPlayerPalette74: @ 083D21A0
	.incbin "assets/sprites/objects/palettes/74_gbp.gbapal"
dObjectsSpritePalette75: @ 083D21C0
	.incbin "assets/sprites/objects/palettes/75.gbapal"
dObjectsSpriteGameBoyPlayerPalette75: @ 083D21E0
	.incbin "assets/sprites/objects/palettes/75_gbp.gbapal"
dObjectsSpritePalette76: @ 083D2200
	.incbin "assets/sprites/objects/palettes/76.gbapal"
dObjectsSpriteGameBoyPlayerPalette76: @ 083D2220
	.incbin "assets/sprites/objects/palettes/76_gbp.gbapal"
dObjectsSpritePalette77: @ 083D2240
	.incbin "assets/sprites/objects/palettes/77.gbapal"
dObjectsSpriteGameBoyPlayerPalette77: @ 083D2260
	.incbin "assets/sprites/objects/palettes/77_gbp.gbapal"
dObjectsSpritePalette78: @ 083D2280
	.incbin "assets/sprites/objects/palettes/78.gbapal"
dObjectsSpriteGameBoyPlayerPalette78: @ 083D22A0
	.incbin "assets/sprites/objects/palettes/78_gbp.gbapal"
dObjectsSpritePalette79: @ 083D22C0
	.incbin "assets/sprites/objects/palettes/79.gbapal"
dObjectsSpriteGameBoyPlayerPalette79: @ 083D22E0
	.incbin "assets/sprites/objects/palettes/79_gbp.gbapal"
dObjectsSpritePalette80: @ 083D2300
	.incbin "assets/sprites/objects/palettes/80.gbapal"
dObjectsSpriteGameBoyPlayerPalette80: @ 083D2320
	.incbin "assets/sprites/objects/palettes/80_gbp.gbapal"
dObjectsSpritePalette81: @ 083D2340
	.incbin "assets/sprites/objects/palettes/81.gbapal"
dObjectsSpriteGameBoyPlayerPalette81: @ 083D2360
	.incbin "assets/sprites/objects/palettes/81_gbp.gbapal"
dObjectsSpritePalette82: @ 083D2380
	.incbin "assets/sprites/objects/palettes/82.gbapal"
dObjectsSpriteGameBoyPlayerPalette82: @ 083D23A0
	.incbin "assets/sprites/objects/palettes/82_gbp.gbapal"
dObjectsSpritePalette83: @ 083D23C0
	.incbin "assets/sprites/objects/palettes/83.gbapal"
dObjectsSpriteGameBoyPlayerPalette83: @ 083D23E0
	.incbin "assets/sprites/objects/palettes/83_gbp.gbapal"
dObjectsSpritePalette84: @ 083D2400
	.incbin "assets/sprites/objects/palettes/84.gbapal"
dObjectsSpriteGameBoyPlayerPalette84: @ 083D2420
	.incbin "assets/sprites/objects/palettes/84_gbp.gbapal"
dObjectsSpritePalette85: @ 083D2440
	.incbin "assets/sprites/objects/palettes/85.gbapal"
dObjectsSpriteGameBoyPlayerPalette85: @ 083D2460
	.incbin "assets/sprites/objects/palettes/85_gbp.gbapal"
dObjectsSpritePalette86: @ 083D2480
	.incbin "assets/sprites/objects/palettes/86.gbapal"
dObjectsSpriteGameBoyPlayerPalette86: @ 083D24A0
	.incbin "assets/sprites/objects/palettes/86_gbp.gbapal"
dObjectsSpritePalette87: @ 083D24C0
	.incbin "assets/sprites/objects/palettes/87.gbapal"
dObjectsSpriteGameBoyPlayerPalette87: @ 083D24E0
	.incbin "assets/sprites/objects/palettes/87_gbp.gbapal"
dObjectsSpritePalette88: @ 083D2500
	.incbin "assets/sprites/objects/palettes/88.gbapal"
dObjectsSpriteGameBoyPlayerPalette88: @ 083D2520
	.incbin "assets/sprites/objects/palettes/88_gbp.gbapal"
dObjectsSpritePalette89: @ 083D2540
	.incbin "assets/sprites/objects/palettes/89.gbapal"
dObjectsSpriteGameBoyPlayerPalette89: @ 083D2560
	.incbin "assets/sprites/objects/palettes/89_gbp.gbapal"
dObjectsSpritePalette90: @ 083D2580
	.incbin "assets/sprites/objects/palettes/90.gbapal"
dObjectsSpriteGameBoyPlayerPalette90: @ 083D25A0
	.incbin "assets/sprites/objects/palettes/90_gbp.gbapal"
dObjectsSpritePalette91: @ 083D25C0
	.incbin "assets/sprites/objects/palettes/91.gbapal"
dObjectsSpriteGameBoyPlayerPalette91: @ 083D25E0
	.incbin "assets/sprites/objects/palettes/91_gbp.gbapal"
dObjectsSpritePalette92: @ 083D2600
	.incbin "assets/sprites/objects/palettes/92.gbapal"
dObjectsSpriteGameBoyPlayerPalette92: @ 083D2620
	.incbin "assets/sprites/objects/palettes/92_gbp.gbapal"
dObjectsSpritePalette93: @ 083D2640
	.incbin "assets/sprites/objects/palettes/93.gbapal"
dObjectsSpriteGameBoyPlayerPalette93: @ 083D2660
	.incbin "assets/sprites/objects/palettes/93_gbp.gbapal"
dObjectsSpritePalette94: @ 083D2680
	.incbin "assets/sprites/objects/palettes/94.gbapal"
dObjectsSpriteGameBoyPlayerPalette94: @ 083D26A0
	.incbin "assets/sprites/objects/palettes/94_gbp.gbapal"
dObjectsSpritePalette95: @ 083D26C0
	.incbin "assets/sprites/objects/palettes/95.gbapal"
dObjectsSpriteGameBoyPlayerPalette95: @ 083D26E0
	.incbin "assets/sprites/objects/palettes/95_gbp.gbapal"
dObjectsSpritePalette96: @ 083D2700
	.incbin "assets/sprites/objects/palettes/96.gbapal"
dObjectsSpriteGameBoyPlayerPalette96: @ 083D2720
	.incbin "assets/sprites/objects/palettes/96_gbp.gbapal"
dObjectsSpritePalette97: @ 083D2740
	.incbin "assets/sprites/objects/palettes/97.gbapal"
dObjectsSpriteGameBoyPlayerPalette97: @ 083D2760
	.incbin "assets/sprites/objects/palettes/97_gbp.gbapal"
dObjectsSpritePalette98: @ 083D2780
	.incbin "assets/sprites/objects/palettes/98.gbapal"
dObjectsSpriteGameBoyPlayerPalette98: @ 083D27A0
	.incbin "assets/sprites/objects/palettes/98_gbp.gbapal"
dObjectsSpritePalette99: @ 083D27C0
	.incbin "assets/sprites/objects/palettes/99.gbapal"
dObjectsSpriteGameBoyPlayerPalette99: @ 083D2820
	.incbin "assets/sprites/objects/palettes/99_gbp.gbapal"
dObjectsSpritePalette100: @ 083D2880
	.incbin "assets/sprites/objects/palettes/100.gbapal"
dObjectsSpriteGameBoyPlayerPalette100: @ 083D28E0
	.incbin "assets/sprites/objects/palettes/100_gbp.gbapal"
dObjectsSpritePalette101: @ 083D2940
	.incbin "assets/sprites/objects/palettes/101.gbapal"
dObjectsSpriteGameBoyPlayerPalette101: @ 083D29A0
	.incbin "assets/sprites/objects/palettes/101_gbp.gbapal"
dObjectsSpritePalette102: @ 083D2A00
	.incbin "assets/sprites/objects/palettes/102.gbapal"
dObjectsSpriteGameBoyPlayerPalette102: @ 083D2A20
	.incbin "assets/sprites/objects/palettes/102_gbp.gbapal"
dObjectsSpritePalette103: @ 083D2A40
	.incbin "assets/sprites/objects/palettes/103.gbapal"
dObjectsSpriteGameBoyPlayerPalette103: @ 083D2A60
	.incbin "assets/sprites/objects/palettes/103_gbp.gbapal"
dObjectsSpritePalette104: @ 083D2A80
	.incbin "assets/sprites/objects/palettes/104.gbapal"
dObjectsSpriteGameBoyPlayerPalette104: @ 083D2AA0
	.incbin "assets/sprites/objects/palettes/104_gbp.gbapal"
dObjectsSpritePalette105: @ 083D2AC0
	.incbin "assets/sprites/objects/palettes/105.gbapal"
dObjectsSpriteGameBoyPlayerPalette105: @ 083D2AE0
	.incbin "assets/sprites/objects/palettes/105_gbp.gbapal"
dObjectsSpritePalette106: @ 083D2B00
	.incbin "assets/sprites/objects/palettes/106.gbapal"
dObjectsSpriteGameBoyPlayerPalette106: @ 083D2B20
	.incbin "assets/sprites/objects/palettes/106_gbp.gbapal"
dObjectsSpritePalette107: @ 083D2B40
	.incbin "assets/sprites/objects/palettes/107.gbapal"
dObjectsSpriteGameBoyPlayerPalette107: @ 083D2B60
	.incbin "assets/sprites/objects/palettes/107_gbp.gbapal"
dObjectsSpritePalette108: @ 083D2B80
	.incbin "assets/sprites/objects/palettes/108.gbapal"
dObjectsSpriteGameBoyPlayerPalette108: @ 083D2C00
	.incbin "assets/sprites/objects/palettes/108_gbp.gbapal"
dObjectsSpritePalette109: @ 083D2C80
	.incbin "assets/sprites/objects/palettes/109.gbapal"
dObjectsSpriteGameBoyPlayerPalette109: @ 083D2CA0
	.incbin "assets/sprites/objects/palettes/109_gbp.gbapal"
dObjectsSpritePalette110: @ 083D2CC0
	.incbin "assets/sprites/objects/palettes/110.gbapal"
dObjectsSpriteGameBoyPlayerPalette110: @ 083D2CE0
	.incbin "assets/sprites/objects/palettes/110_gbp.gbapal"
dObjectsSpritePalette111: @ 083D2D00
	.incbin "assets/sprites/objects/palettes/111.gbapal"
dObjectsSpriteGameBoyPlayerPalette111: @ 083D2D20
	.incbin "assets/sprites/objects/palettes/111_gbp.gbapal"
dObjectsSpritePalette112: @ 083D2D40
	.incbin "assets/sprites/objects/palettes/112.gbapal"
dObjectsSpriteGameBoyPlayerPalette112: @ 083D2D60
	.incbin "assets/sprites/objects/palettes/112_gbp.gbapal"
dObjectsSpritePalette113: @ 083D2D80
	.incbin "assets/sprites/objects/palettes/113.gbapal"
dObjectsSpriteGameBoyPlayerPalette113: @ 083D2DA0
	.incbin "assets/sprites/objects/palettes/113_gbp.gbapal"
dObjectsSpritePalette114: @ 083D2DC0
	.incbin "assets/sprites/objects/palettes/114.gbapal"
dObjectsSpriteGameBoyPlayerPalette114: @ 083D2DE0
	.incbin "assets/sprites/objects/palettes/114_gbp.gbapal"
dObjectsSpritePalette115: @ 083D2E00
	.incbin "assets/sprites/objects/palettes/115.gbapal"
dObjectsSpriteGameBoyPlayerPalette115: @ 083D2E20
	.incbin "assets/sprites/objects/palettes/115_gbp.gbapal"
dObjectsSpritePalette116: @ 083D2E40
	.incbin "assets/sprites/objects/palettes/116.gbapal"
dObjectsSpriteGameBoyPlayerPalette116: @ 083D2E60
	.incbin "assets/sprites/objects/palettes/116_gbp.gbapal"
dObjectsSpritePalette117: @ 083D2E80
	.incbin "assets/sprites/objects/palettes/117.gbapal"
dObjectsSpriteGameBoyPlayerPalette117: @ 083D2EA0
	.incbin "assets/sprites/objects/palettes/117_gbp.gbapal"
dObjectsSpritePalette118: @ 083D2EC0
	.incbin "assets/sprites/objects/palettes/118.gbapal"
dObjectsSpriteGameBoyPlayerPalette118: @ 083D2EE0
	.incbin "assets/sprites/objects/palettes/118_gbp.gbapal"
dObjectsSpritePalette119: @ 083D2F00
	.incbin "assets/sprites/objects/palettes/119.gbapal"
dObjectsSpriteGameBoyPlayerPalette119: @ 083D2F20
	.incbin "assets/sprites/objects/palettes/119_gbp.gbapal"
dObjectsSpritePalette120: @ 083D2F40
	.incbin "assets/sprites/objects/palettes/120.gbapal"
dObjectsSpriteGameBoyPlayerPalette120: @ 083D2F60
	.incbin "assets/sprites/objects/palettes/120_gbp.gbapal"
dObjectsSpritePalette121: @ 083D2F80
	.incbin "assets/sprites/objects/palettes/121.gbapal"
dObjectsSpriteGameBoyPlayerPalette121: @ 083D2FA0
	.incbin "assets/sprites/objects/palettes/121_gbp.gbapal"
dObjectsSpritePalette122: @ 083D2FC0
	.incbin "assets/sprites/objects/palettes/122.gbapal"
dObjectsSpriteGameBoyPlayerPalette122: @ 083D2FE0
	.incbin "assets/sprites/objects/palettes/122_gbp.gbapal"
dObjectsSpritePalette123: @ 083D3000
	.incbin "assets/sprites/objects/palettes/123.gbapal"
dObjectsSpriteGameBoyPlayerPalette123: @ 083D3020
	.incbin "assets/sprites/objects/palettes/123_gbp.gbapal"
dObjectsSpritePalette124: @ 083D3040
	.incbin "assets/sprites/objects/palettes/124.gbapal"
dObjectsSpriteGameBoyPlayerPalette124: @ 083D3060
	.incbin "assets/sprites/objects/palettes/124_gbp.gbapal"
dObjectsSpritePalette125: @ 083D3080
	.incbin "assets/sprites/objects/palettes/125.gbapal"
dObjectsSpriteGameBoyPlayerPalette125: @ 083D30A0
	.incbin "assets/sprites/objects/palettes/125_gbp.gbapal"
dObjectsSpritePalette126: @ 083D30C0
	.incbin "assets/sprites/objects/palettes/126.gbapal"
dObjectsSpriteGameBoyPlayerPalette126: @ 083D30E0
	.incbin "assets/sprites/objects/palettes/126_gbp.gbapal"
dObjectsSpritePalette127: @ 083D3100
	.incbin "assets/sprites/objects/palettes/127.gbapal"
dObjectsSpriteGameBoyPlayerPalette127: @ 083D3120
	.incbin "assets/sprites/objects/palettes/127_gbp.gbapal"
dObjectsSpritePalette128: @ 083D3140
	.incbin "assets/sprites/objects/palettes/128.gbapal"
dObjectsSpriteGameBoyPlayerPalette128: @ 083D3160
	.incbin "assets/sprites/objects/palettes/128_gbp.gbapal"
dObjectsSpritePalette129: @ 083D3180
	.incbin "assets/sprites/objects/palettes/129.gbapal"
dObjectsSpriteGameBoyPlayerPalette129: @ 083D31A0
	.incbin "assets/sprites/objects/palettes/129_gbp.gbapal"
dObjectsSpritePalette130: @ 083D31C0
	.incbin "assets/sprites/objects/palettes/130.gbapal"
dObjectsSpriteGameBoyPlayerPalette130: @ 083D31E0
	.incbin "assets/sprites/objects/palettes/130_gbp.gbapal"
dObjectsSpritePalette131: @ 083D3200
	.incbin "assets/sprites/objects/palettes/131.gbapal"
dObjectsSpriteGameBoyPlayerPalette131: @ 083D3220
	.incbin "assets/sprites/objects/palettes/131_gbp.gbapal"
dObjectsSpritePalette132: @ 083D3240
	.incbin "assets/sprites/objects/palettes/132.gbapal"
dObjectsSpriteGameBoyPlayerPalette132: @ 083D3260
	.incbin "assets/sprites/objects/palettes/132_gbp.gbapal"
dObjectsSpritePalette133: @ 083D3280
	.incbin "assets/sprites/objects/palettes/133.gbapal"
dObjectsSpriteGameBoyPlayerPalette133: @ 083D32A0
	.incbin "assets/sprites/objects/palettes/133_gbp.gbapal"
dObjectsSpritePalette134: @ 083D32C0
	.incbin "assets/sprites/objects/palettes/134.gbapal"
dObjectsSpriteGameBoyPlayerPalette134: @ 083D32E0
	.incbin "assets/sprites/objects/palettes/134_gbp.gbapal"
dObjectsSpritePalette135: @ 083D3300
	.incbin "assets/sprites/objects/palettes/135.gbapal"
dObjectsSpriteGameBoyPlayerPalette135: @ 083D3320
	.incbin "assets/sprites/objects/palettes/135_gbp.gbapal"
dObjectsSpritePalette136: @ 083D3340
	.incbin "assets/sprites/objects/palettes/136.gbapal"
dObjectsSpriteGameBoyPlayerPalette136: @ 083D3360
	.incbin "assets/sprites/objects/palettes/136_gbp.gbapal"
dObjectsSpritePalette137: @ 083D3380
	.incbin "assets/sprites/objects/palettes/137.gbapal"
dObjectsSpriteGameBoyPlayerPalette137: @ 083D33A0
	.incbin "assets/sprites/objects/palettes/137_gbp.gbapal"
dObjectsSpritePalette138: @ 083D33C0
	.incbin "assets/sprites/objects/palettes/138.gbapal"
dObjectsSpriteGameBoyPlayerPalette138: @ 083D33E0
	.incbin "assets/sprites/objects/palettes/138_gbp.gbapal"
dObjectsSpritePalette139: @ 083D3400
	.incbin "assets/sprites/objects/palettes/139.gbapal"
dObjectsSpriteGameBoyPlayerPalette139: @ 083D3420
	.incbin "assets/sprites/objects/palettes/139_gbp.gbapal"
dObjectsSpritePalette140: @ 083D3440
	.incbin "assets/sprites/objects/palettes/140.gbapal"
dObjectsSpriteGameBoyPlayerPalette140: @ 083D3460
	.incbin "assets/sprites/objects/palettes/140_gbp.gbapal"
dObjectsSpritePalette141: @ 083D3480
	.incbin "assets/sprites/objects/palettes/141.gbapal"
dObjectsSpriteGameBoyPlayerPalette141: @ 083D34A0
	.incbin "assets/sprites/objects/palettes/141_gbp.gbapal"
dObjectsSpritePalette142: @ 083D34C0
	.incbin "assets/sprites/objects/palettes/142.gbapal"
dObjectsSpriteGameBoyPlayerPalette142: @ 083D34E0
	.incbin "assets/sprites/objects/palettes/142_gbp.gbapal"
dObjectsSpritePalette143: @ 083D3500
	.incbin "assets/sprites/objects/palettes/143.gbapal"
dObjectsSpriteGameBoyPlayerPalette143: @ 083D3520
	.incbin "assets/sprites/objects/palettes/143_gbp.gbapal"
dObjectsSpritePalette144: @ 083D3540
	.incbin "assets/sprites/objects/palettes/144.gbapal"
dObjectsSpriteGameBoyPlayerPalette144: @ 083D3560
	.incbin "assets/sprites/objects/palettes/144_gbp.gbapal"
dObjectsSpritePalette145: @ 083D3580
	.incbin "assets/sprites/objects/palettes/145.gbapal"
dObjectsSpriteGameBoyPlayerPalette145: @ 083D35A0
	.incbin "assets/sprites/objects/palettes/145_gbp.gbapal"
dObjectsSpritePalette146: @ 083D35C0
	.incbin "assets/sprites/objects/palettes/146.gbapal"
dObjectsSpriteGameBoyPlayerPalette146: @ 083D35E0
	.incbin "assets/sprites/objects/palettes/146_gbp.gbapal"
dObjectsSpritePalette147: @ 083D3600
	.incbin "assets/sprites/objects/palettes/147.gbapal"
dObjectsSpriteGameBoyPlayerPalette147: @ 083D3620
	.incbin "assets/sprites/objects/palettes/147_gbp.gbapal"
dObjectsSpritePalette148: @ 083D3640
	.incbin "assets/sprites/objects/palettes/148.gbapal"
dObjectsSpriteGameBoyPlayerPalette148: @ 083D3660
	.incbin "assets/sprites/objects/palettes/148_gbp.gbapal"
dObjectsSpritePalette149: @ 083D3680
	.incbin "assets/sprites/objects/palettes/149.gbapal"
dObjectsSpriteGameBoyPlayerPalette149: @ 083D36A0
	.incbin "assets/sprites/objects/palettes/149_gbp.gbapal"
dObjectsSpritePalette150: @ 083D36C0
	.incbin "assets/sprites/objects/palettes/150.gbapal"
dObjectsSpriteGameBoyPlayerPalette150: @ 083D36E0
	.incbin "assets/sprites/objects/palettes/150_gbp.gbapal"
dObjectsSpritePalette151: @ 083D3700
	.incbin "assets/sprites/objects/palettes/151.gbapal"
dObjectsSpriteGameBoyPlayerPalette151: @ 083D3720
	.incbin "assets/sprites/objects/palettes/151_gbp.gbapal"
dObjectsSpritePalette152: @ 083D3740
	.incbin "assets/sprites/objects/palettes/152.gbapal"
dObjectsSpriteGameBoyPlayerPalette152: @ 083D3760
	.incbin "assets/sprites/objects/palettes/152_gbp.gbapal"
dObjectsSpritePalette153: @ 083D3780
	.incbin "assets/sprites/objects/palettes/153.gbapal"
dObjectsSpriteGameBoyPlayerPalette153: @ 083D37A0
	.incbin "assets/sprites/objects/palettes/153_gbp.gbapal"
dObjectsSpritePalette154: @ 083D37C0
	.incbin "assets/sprites/objects/palettes/154.gbapal"
dObjectsSpriteGameBoyPlayerPalette154: @ 083D37E0
	.incbin "assets/sprites/objects/palettes/154_gbp.gbapal"
dObjectsSpritePalette155: @ 083D3800
	.incbin "assets/sprites/objects/palettes/155.gbapal"
dObjectsSpriteGameBoyPlayerPalette155: @ 083D3820
	.incbin "assets/sprites/objects/palettes/155_gbp.gbapal"
dObjectsSpritePalette156: @ 083D3840
	.incbin "assets/sprites/objects/palettes/156.gbapal"
dObjectsSpriteGameBoyPlayerPalette156: @ 083D3860
	.incbin "assets/sprites/objects/palettes/156_gbp.gbapal"
dObjectsSpritePalette157: @ 083D3880
	.incbin "assets/sprites/objects/palettes/157.gbapal"
dObjectsSpriteGameBoyPlayerPalette157: @ 083D38A0
	.incbin "assets/sprites/objects/palettes/157_gbp.gbapal"
dObjectsSpritePalette158: @ 083D38C0
	.incbin "assets/sprites/objects/palettes/158.gbapal"
dObjectsSpriteGameBoyPlayerPalette158: @ 083D38E0
	.incbin "assets/sprites/objects/palettes/158_gbp.gbapal"
dObjectsSpritePalette159: @ 083D3900
	.incbin "assets/sprites/objects/palettes/159.gbapal"
dObjectsSpriteGameBoyPlayerPalette159: @ 083D3920
	.incbin "assets/sprites/objects/palettes/159_gbp.gbapal"
dObjectsSpritePalette160: @ 083D3940
	.incbin "assets/sprites/objects/palettes/160.gbapal"
dObjectsSpriteGameBoyPlayerPalette160: @ 083D3960
	.incbin "assets/sprites/objects/palettes/160_gbp.gbapal"
dObjectsSpritePalette161: @ 083D3980
	.incbin "assets/sprites/objects/palettes/161.gbapal"
dObjectsSpriteGameBoyPlayerPalette161: @ 083D39A0
	.incbin "assets/sprites/objects/palettes/161_gbp.gbapal"
dObjectsSpritePalette162: @ 083D39C0
	.incbin "assets/sprites/objects/palettes/162.gbapal"
dObjectsSpriteGameBoyPlayerPalette162: @ 083D39E0
	.incbin "assets/sprites/objects/palettes/162_gbp.gbapal"
dObjectsSpritePalette163: @ 083D3A00
	.incbin "assets/sprites/objects/palettes/163.gbapal"
dObjectsSpriteGameBoyPlayerPalette163: @ 083D3A20
	.incbin "assets/sprites/objects/palettes/163_gbp.gbapal"
dObjectsSpritePalette164: @ 083D3A40
	.incbin "assets/sprites/objects/palettes/164.gbapal"
dObjectsSpriteGameBoyPlayerPalette164: @ 083D3A60
	.incbin "assets/sprites/objects/palettes/164_gbp.gbapal"
dObjectsSpritePalette165: @ 083D3A80
	.incbin "assets/sprites/objects/palettes/165.gbapal"
dObjectsSpriteGameBoyPlayerPalette165: @ 083D3AA0
	.incbin "assets/sprites/objects/palettes/165_gbp.gbapal"
dObjectsSpritePalette166: @ 083D3AC0
	.incbin "assets/sprites/objects/palettes/166.gbapal"
dObjectsSpriteGameBoyPlayerPalette166: @ 083D3AE0
	.incbin "assets/sprites/objects/palettes/166_gbp.gbapal"
dObjectsSpritePalette167: @ 083D3B00
	.incbin "assets/sprites/objects/palettes/167.gbapal"
dObjectsSpriteGameBoyPlayerPalette167: @ 083D3B20
	.incbin "assets/sprites/objects/palettes/167_gbp.gbapal"
dObjectsSpritePalette168: @ 083D3B40
	.incbin "assets/sprites/objects/palettes/168.gbapal"
dObjectsSpriteGameBoyPlayerPalette168: @ 083D3B60
	.incbin "assets/sprites/objects/palettes/168_gbp.gbapal"
dObjectsSpritePalette169: @ 083D3B80
	.incbin "assets/sprites/objects/palettes/169.gbapal"
dObjectsSpriteGameBoyPlayerPalette169: @ 083D3BA0
	.incbin "assets/sprites/objects/palettes/169_gbp.gbapal"
dObjectsSpritePalette170: @ 083D3BC0
	.incbin "assets/sprites/objects/palettes/170.gbapal"
dObjectsSpriteGameBoyPlayerPalette170: @ 083D3BE0
	.incbin "assets/sprites/objects/palettes/170_gbp.gbapal"
dObjectsSpritePalette171: @ 083D3C00
	.incbin "assets/sprites/objects/palettes/171.gbapal"
dObjectsSpriteGameBoyPlayerPalette171: @ 083D3C20
	.incbin "assets/sprites/objects/palettes/171_gbp.gbapal"
dObjectsSpritePalette172: @ 083D3C40
	.incbin "assets/sprites/objects/palettes/172.gbapal"
dObjectsSpriteGameBoyPlayerPalette172: @ 083D3C60
	.incbin "assets/sprites/objects/palettes/172_gbp.gbapal"
dObjectsSpritePalette173: @ 083D3C80
	.incbin "assets/sprites/objects/palettes/173.gbapal"
dObjectsSpriteGameBoyPlayerPalette173: @ 083D3CA0
	.incbin "assets/sprites/objects/palettes/173_gbp.gbapal"
dObjectsSpritePalette174: @ 083D3CC0
	.incbin "assets/sprites/objects/palettes/174.gbapal"
dObjectsSpriteGameBoyPlayerPalette174: @ 083D3CE0
	.incbin "assets/sprites/objects/palettes/174_gbp.gbapal"
dObjectsSpritePalette175: @ 083D3D00
	.incbin "assets/sprites/objects/palettes/175.gbapal"
dObjectsSpriteGameBoyPlayerPalette175: @ 083D3D20
	.incbin "assets/sprites/objects/palettes/175_gbp.gbapal"
dObjectsSpritePalette176: @ 083D3D40
	.incbin "assets/sprites/objects/palettes/176.gbapal"
dObjectsSpriteGameBoyPlayerPalette176: @ 083D3D60
	.incbin "assets/sprites/objects/palettes/176_gbp.gbapal"
dObjectsSpritePalette177: @ 083D3D80
	.incbin "assets/sprites/objects/palettes/177.gbapal"
dObjectsSpriteGameBoyPlayerPalette177: @ 083D3DC0
	.incbin "assets/sprites/objects/palettes/177_gbp.gbapal"
dObjectsSpritePalette178: @ 083D3E00
	.incbin "assets/sprites/objects/palettes/178.gbapal"
dObjectsSpriteGameBoyPlayerPalette178: @ 083D3E20
	.incbin "assets/sprites/objects/palettes/178_gbp.gbapal"
dObjectsSpritePalette179: @ 083D3E40
	.incbin "assets/sprites/objects/palettes/179.gbapal"
dObjectsSpriteGameBoyPlayerPalette179: @ 083D3E60
	.incbin "assets/sprites/objects/palettes/179_gbp.gbapal"
dObjectsSpritePalette180: @ 083D3E80
	.incbin "assets/sprites/objects/palettes/180.gbapal"
dObjectsSpriteGameBoyPlayerPalette180: @ 083D3EA0
	.incbin "assets/sprites/objects/palettes/180_gbp.gbapal"
dObjectsSpritePalette181: @ 083D3EC0
	.incbin "assets/sprites/objects/palettes/181.gbapal"
dObjectsSpriteGameBoyPlayerPalette181: @ 083D3EE0
	.incbin "assets/sprites/objects/palettes/181_gbp.gbapal"
dObjectsSpritePalette182: @ 083D3F00
	.incbin "assets/sprites/objects/palettes/182.gbapal"
dObjectsSpriteGameBoyPlayerPalette182: @ 083D3F20
	.incbin "assets/sprites/objects/palettes/182_gbp.gbapal"
dObjectsSpritePalette183: @ 083D3F40
	.incbin "assets/sprites/objects/palettes/183.gbapal"
dObjectsSpriteGameBoyPlayerPalette183: @ 083D3F60
	.incbin "assets/sprites/objects/palettes/183_gbp.gbapal"
dObjectsSpritePalette184: @ 083D3F80
	.incbin "assets/sprites/objects/palettes/184.gbapal"
dObjectsSpriteGameBoyPlayerPalette184: @ 083D3FA0
	.incbin "assets/sprites/objects/palettes/184_gbp.gbapal"
dObjectsSpritePalette185: @ 083D3FC0
	.incbin "assets/sprites/objects/palettes/185.gbapal"
dObjectsSpriteGameBoyPlayerPalette185: @ 083D3FE0
	.incbin "assets/sprites/objects/palettes/185_gbp.gbapal"
dObjectsSpritePalette186: @ 083D4000
	.incbin "assets/sprites/objects/palettes/186.gbapal"
dObjectsSpriteGameBoyPlayerPalette186: @ 083D4020
	.incbin "assets/sprites/objects/palettes/186_gbp.gbapal"
dObjectsSpritePalette187: @ 083D4040
	.incbin "assets/sprites/objects/palettes/187.gbapal"
dObjectsSpriteGameBoyPlayerPalette187: @ 083D4080
	.incbin "assets/sprites/objects/palettes/187_gbp.gbapal"
dObjectsSpritePalette188: @ 083D40C0
	.incbin "assets/sprites/objects/palettes/188.gbapal"
dObjectsSpriteGameBoyPlayerPalette188: @ 083D40E0
	.incbin "assets/sprites/objects/palettes/188_gbp.gbapal"
dObjectsSpritePalette189: @ 083D4100
	.incbin "assets/sprites/objects/palettes/189.gbapal"
dObjectsSpriteGameBoyPlayerPalette189: @ 083D4120
	.incbin "assets/sprites/objects/palettes/189_gbp.gbapal"
dObjectsSpritePalette190: @ 083D4140
	.incbin "assets/sprites/objects/palettes/190.gbapal"
dObjectsSpriteGameBoyPlayerPalette190: @ 083D4160
	.incbin "assets/sprites/objects/palettes/190_gbp.gbapal"
dObjectsSpritePalette191: @ 083D4180
	.incbin "assets/sprites/objects/palettes/191.gbapal"
dObjectsSpriteGameBoyPlayerPalette191: @ 083D41A0
	.incbin "assets/sprites/objects/palettes/191_gbp.gbapal"
dObjectsSpritePalette192: @ 083D41C0
	.incbin "assets/sprites/objects/palettes/192.gbapal"
dObjectsSpriteGameBoyPlayerPalette192: @ 083D41E0
	.incbin "assets/sprites/objects/palettes/192_gbp.gbapal"
dObjectsSpritePalette193: @ 083D4200
	.incbin "assets/sprites/objects/palettes/193.gbapal"
dObjectsSpriteGameBoyPlayerPalette193: @ 083D4220
	.incbin "assets/sprites/objects/palettes/193_gbp.gbapal"
dObjectsSpritePalette194: @ 083D4240
	.incbin "assets/sprites/objects/palettes/194.gbapal"
dObjectsSpriteGameBoyPlayerPalette194: @ 083D4260
	.incbin "assets/sprites/objects/palettes/194_gbp.gbapal"
dObjectsSpritePalette195: @ 083D4280
	.incbin "assets/sprites/objects/palettes/195.gbapal"
dObjectsSpriteGameBoyPlayerPalette195: @ 083D42A0
	.incbin "assets/sprites/objects/palettes/195_gbp.gbapal"
dObjectsSpritePalette196: @ 083D42C0
	.incbin "assets/sprites/objects/palettes/196.gbapal"
dObjectsSpriteGameBoyPlayerPalette196: @ 083D42E0
	.incbin "assets/sprites/objects/palettes/196_gbp.gbapal"
dObjectsSpritePalette197: @ 083D4300
	.incbin "assets/sprites/objects/palettes/197.gbapal"
dObjectsSpriteGameBoyPlayerPalette197: @ 083D4320
	.incbin "assets/sprites/objects/palettes/197_gbp.gbapal"
dObjectsSpritePalette198: @ 083D4340
	.incbin "assets/sprites/objects/palettes/198.gbapal"
dObjectsSpriteGameBoyPlayerPalette198: @ 083D4360
	.incbin "assets/sprites/objects/palettes/198_gbp.gbapal"
dObjectsSpritePalette199: @ 083D4380
	.incbin "assets/sprites/objects/palettes/199.gbapal"
dObjectsSpriteGameBoyPlayerPalette199: @ 083D43A0
	.incbin "assets/sprites/objects/palettes/199_gbp.gbapal"
dObjectsSpritePalette200: @ 083D43C0
	.incbin "assets/sprites/objects/palettes/200.gbapal"
dObjectsSpriteGameBoyPlayerPalette200: @ 083D43E0
	.incbin "assets/sprites/objects/palettes/200_gbp.gbapal"
dObjectsSpritePalette201: @ 083D4400
	.incbin "assets/sprites/objects/palettes/201.gbapal"
dObjectsSpriteGameBoyPlayerPalette201: @ 083D4440
	.incbin "assets/sprites/objects/palettes/201_gbp.gbapal"
dObjectsSpritePalette202: @ 083D4480
	.incbin "assets/sprites/objects/palettes/202.gbapal"
dObjectsSpriteGameBoyPlayerPalette202: @ 083D44A0
	.incbin "assets/sprites/objects/palettes/202_gbp.gbapal"
dObjectsSpritePalette203: @ 083D44C0
	.incbin "assets/sprites/objects/palettes/203.gbapal"
dObjectsSpriteGameBoyPlayerPalette203: @ 083D44E0
	.incbin "assets/sprites/objects/palettes/203_gbp.gbapal"
dObjectsSpritePalette204: @ 083D4500
	.incbin "assets/sprites/objects/palettes/204.gbapal"
dObjectsSpriteGameBoyPlayerPalette204: @ 083D4520
	.incbin "assets/sprites/objects/palettes/204_gbp.gbapal"
dObjectsSpritePalette205: @ 083D4540
	.incbin "assets/sprites/objects/palettes/205.gbapal"
dObjectsSpriteGameBoyPlayerPalette205: @ 083D4560
	.incbin "assets/sprites/objects/palettes/205_gbp.gbapal"
dObjectsSpritePalette206: @ 083D4580
	.incbin "assets/sprites/objects/palettes/206.gbapal"
dObjectsSpriteGameBoyPlayerPalette206: @ 083D45A0
	.incbin "assets/sprites/objects/palettes/206_gbp.gbapal"
dObjectsSpritePalette207: @ 083D45C0
	.incbin "assets/sprites/objects/palettes/207.gbapal"
dObjectsSpriteGameBoyPlayerPalette207: @ 083D4640
	.incbin "assets/sprites/objects/palettes/207_gbp.gbapal"
dObjectsSpritePalette208: @ 083D46C0
	.incbin "assets/sprites/objects/palettes/208.gbapal"
dObjectsSpriteGameBoyPlayerPalette208: @ 083D46E0
	.incbin "assets/sprites/objects/palettes/208_gbp.gbapal"
dObjectsSpritePalette209: @ 083D4700
	.incbin "assets/sprites/objects/palettes/209.gbapal"
dObjectsSpriteGameBoyPlayerPalette209: @ 083D4720
	.incbin "assets/sprites/objects/palettes/209_gbp.gbapal"
dObjectsSpritePalette210: @ 083D4740
	.incbin "assets/sprites/objects/palettes/210.gbapal"
dObjectsSpriteGameBoyPlayerPalette210: @ 083D4760
	.incbin "assets/sprites/objects/palettes/210_gbp.gbapal"
dObjectsSpritePalette211: @ 083D4780
	.incbin "assets/sprites/objects/palettes/211.gbapal"
dObjectsSpriteGameBoyPlayerPalette211: @ 083D47A0
	.incbin "assets/sprites/objects/palettes/211_gbp.gbapal"
dObjectsSpritePalette212: @ 083D47C0
	.incbin "assets/sprites/objects/palettes/212.gbapal"
dObjectsSpriteGameBoyPlayerPalette212: @ 083D47E0
	.incbin "assets/sprites/objects/palettes/212_gbp.gbapal"
dObjectsSpritePalette213: @ 083D4800
	.incbin "assets/sprites/objects/palettes/213.gbapal"
dObjectsSpriteGameBoyPlayerPalette213: @ 083D4820
	.incbin "assets/sprites/objects/palettes/213_gbp.gbapal"
dObjectsSpritePalette214: @ 083D4840
	.incbin "assets/sprites/objects/palettes/214.gbapal"
dObjectsSpriteGameBoyPlayerPalette214: @ 083D4860
	.incbin "assets/sprites/objects/palettes/214_gbp.gbapal"
dObjectsSpritePalette215: @ 083D4880
	.incbin "assets/sprites/objects/palettes/215.gbapal"
dObjectsSpriteGameBoyPlayerPalette215: @ 083D48A0
	.incbin "assets/sprites/objects/palettes/215_gbp.gbapal"
dObjectsSpritePalette216: @ 083D48C0
	.incbin "assets/sprites/objects/palettes/216.gbapal"
dObjectsSpriteGameBoyPlayerPalette216: @ 083D48E0
	.incbin "assets/sprites/objects/palettes/216_gbp.gbapal"
dObjectsSpritePalette217: @ 083D4900
	.incbin "assets/sprites/objects/palettes/217.gbapal"
dObjectsSpriteGameBoyPlayerPalette217: @ 083D4920
	.incbin "assets/sprites/objects/palettes/217_gbp.gbapal"
dObjectsSpritePalette218: @ 083D4940
	.incbin "assets/sprites/objects/palettes/218.gbapal"
dObjectsSpriteGameBoyPlayerPalette218: @ 083D4960
	.incbin "assets/sprites/objects/palettes/218_gbp.gbapal"
dObjectsSpritePalette219: @ 083D4980
	.incbin "assets/sprites/objects/palettes/219.gbapal"
dObjectsSpriteGameBoyPlayerPalette219: @ 083D49A0
	.incbin "assets/sprites/objects/palettes/219_gbp.gbapal"
dObjectsSpritePalette220: @ 083D49C0
	.incbin "assets/sprites/objects/palettes/220.gbapal"
dObjectsSpriteGameBoyPlayerPalette220: @ 083D49E0
	.incbin "assets/sprites/objects/palettes/220_gbp.gbapal"
dObjectsSpritePalette221: @ 083D4A00
	.incbin "assets/sprites/objects/palettes/221.gbapal"
dObjectsSpriteGameBoyPlayerPalette221: @ 083D4A20
	.incbin "assets/sprites/objects/palettes/221_gbp.gbapal"
dObjectsSpritePalette222: @ 083D4A40
	.incbin "assets/sprites/objects/palettes/222.gbapal"
dObjectsSpriteGameBoyPlayerPalette222: @ 083D4A60
	.incbin "assets/sprites/objects/palettes/222_gbp.gbapal"
dObjectsSpritePalette223: @ 083D4A80
	.incbin "assets/sprites/objects/palettes/223.gbapal"
dObjectsSpriteGameBoyPlayerPalette223: @ 083D4AA0
	.incbin "assets/sprites/objects/palettes/223_gbp.gbapal"
dObjectsSpritePalette224: @ 083D4AC0
	.incbin "assets/sprites/objects/palettes/224.gbapal"
dObjectsSpriteGameBoyPlayerPalette224: @ 083D4AE0
	.incbin "assets/sprites/objects/palettes/224_gbp.gbapal"
dObjectsSpritePalette225: @ 083D4B00
	.incbin "assets/sprites/objects/palettes/225.gbapal"
dObjectsSpriteGameBoyPlayerPalette225: @ 083D4B20
	.incbin "assets/sprites/objects/palettes/225_gbp.gbapal"
dObjectsSpritePalette226: @ 083D4B40
	.incbin "assets/sprites/objects/palettes/226.gbapal"
dObjectsSpriteGameBoyPlayerPalette226: @ 083D4B80
	.incbin "assets/sprites/objects/palettes/226_gbp.gbapal"
dObjectsSpritePalette227: @ 083D4BC0
	.incbin "assets/sprites/objects/palettes/227.gbapal"
dObjectsSpriteGameBoyPlayerPalette227: @ 083D4BE0
	.incbin "assets/sprites/objects/palettes/227_gbp.gbapal"
dObjectsSpritePalette228: @ 083D4C00
	.incbin "assets/sprites/objects/palettes/228.gbapal"
dObjectsSpriteGameBoyPlayerPalette228: @ 083D4C20
	.incbin "assets/sprites/objects/palettes/228_gbp.gbapal"
dObjectsSpritePalette229: @ 083D4C40
	.incbin "assets/sprites/objects/palettes/229.gbapal"
dObjectsSpriteGameBoyPlayerPalette229: @ 083D4C60
	.incbin "assets/sprites/objects/palettes/229_gbp.gbapal"
dObjectsSpritePalette230: @ 083D4C80
	.incbin "assets/sprites/objects/palettes/230.gbapal"
dObjectsSpriteGameBoyPlayerPalette230: @ 083D4CA0
	.incbin "assets/sprites/objects/palettes/230_gbp.gbapal"
dObjectsSpritePalette231: @ 083D4CC0
	.incbin "assets/sprites/objects/palettes/231.gbapal"
dObjectsSpriteGameBoyPlayerPalette231: @ 083D4CE0
	.incbin "assets/sprites/objects/palettes/231_gbp.gbapal"
dObjectsSpritePalette232: @ 083D4D00
	.incbin "assets/sprites/objects/palettes/232.gbapal"
dObjectsSpriteGameBoyPlayerPalette232: @ 083D4D20
	.incbin "assets/sprites/objects/palettes/232_gbp.gbapal"
dObjectsSpritePalette233: @ 083D4D40
	.incbin "assets/sprites/objects/palettes/233.gbapal"
dObjectsSpriteGameBoyPlayerPalette233: @ 083D4D60
	.incbin "assets/sprites/objects/palettes/233_gbp.gbapal"
dObjectsSpritePalette234: @ 083D4D80
	.incbin "assets/sprites/objects/palettes/234.gbapal"
dObjectsSpriteGameBoyPlayerPalette234: @ 083D4DA0
	.incbin "assets/sprites/objects/palettes/234_gbp.gbapal"
dObjectsSpritePalette235: @ 083D4DC0
	.incbin "assets/sprites/objects/palettes/235.gbapal"
dObjectsSpriteGameBoyPlayerPalette235: @ 083D4DE0
	.incbin "assets/sprites/objects/palettes/235_gbp.gbapal"
dObjectsSpritePalette236: @ 083D4E00
	.incbin "assets/sprites/objects/palettes/236.gbapal"
dObjectsSpriteGameBoyPlayerPalette236: @ 083D4E20
	.incbin "assets/sprites/objects/palettes/236_gbp.gbapal"
dObjectsSpritePalette237: @ 083D4E40
	.incbin "assets/sprites/objects/palettes/237.gbapal"
dObjectsSpriteGameBoyPlayerPalette237: @ 083D4E60
	.incbin "assets/sprites/objects/palettes/237_gbp.gbapal"
dObjectsSpritePalette238: @ 083D4E80
	.incbin "assets/sprites/objects/palettes/238.gbapal"
dObjectsSpriteGameBoyPlayerPalette238: @ 083D4EA0
	.incbin "assets/sprites/objects/palettes/238_gbp.gbapal"
dObjectsSpritePalette239: @ 083D4EC0
	.incbin "assets/sprites/objects/palettes/239.gbapal"
dObjectsSpriteGameBoyPlayerPalette239: @ 083D4EE0
	.incbin "assets/sprites/objects/palettes/239_gbp.gbapal"
dObjectsSpritePalette240: @ 083D4F00
	.incbin "assets/sprites/objects/palettes/240.gbapal"
dObjectsSpriteGameBoyPlayerPalette240: @ 083D4F20
	.incbin "assets/sprites/objects/palettes/240_gbp.gbapal"
dObjectsSpritePalette241: @ 083D4F40
	.incbin "assets/sprites/objects/palettes/241.gbapal"
dObjectsSpriteGameBoyPlayerPalette241: @ 083D4F60
	.incbin "assets/sprites/objects/palettes/241_gbp.gbapal"
dObjectsSpritePalette242: @ 083D4F80
	.incbin "assets/sprites/objects/palettes/242.gbapal"
dObjectsSpriteGameBoyPlayerPalette242: @ 083D4FA0
	.incbin "assets/sprites/objects/palettes/242_gbp.gbapal"
dObjectsSpritePalette243: @ 083D4FC0
	.incbin "assets/sprites/objects/palettes/243.gbapal"
dObjectsSpriteGameBoyPlayerPalette243: @ 083D4FE0
	.incbin "assets/sprites/objects/palettes/243_gbp.gbapal"
dObjectsSpritePalette244: @ 083D5000
	.incbin "assets/sprites/objects/palettes/244.gbapal"
dObjectsSpriteGameBoyPlayerPalette244: @ 083D5020
	.incbin "assets/sprites/objects/palettes/244_gbp.gbapal"
dObjectsSpritePalette245: @ 083D5040
	.incbin "assets/sprites/objects/palettes/245.gbapal"
dObjectsSpriteGameBoyPlayerPalette245: @ 083D5060
	.incbin "assets/sprites/objects/palettes/245_gbp.gbapal"
dObjectsSpritePalette246: @ 083D5080
	.incbin "assets/sprites/objects/palettes/246.gbapal"
dObjectsSpriteGameBoyPlayerPalette246: @ 083D50A0
	.incbin "assets/sprites/objects/palettes/246_gbp.gbapal"
dObjectsSpritePalette247: @ 083D50C0
	.incbin "assets/sprites/objects/palettes/247.gbapal"
dObjectsSpriteGameBoyPlayerPalette247: @ 083D50E0
	.incbin "assets/sprites/objects/palettes/247_gbp.gbapal"
dObjectsSpritePalette248: @ 083D5100
	.incbin "assets/sprites/objects/palettes/248.gbapal"
dObjectsSpriteGameBoyPlayerPalette248: @ 083D5120
	.incbin "assets/sprites/objects/palettes/248_gbp.gbapal"
dObjectsSpritePalette249: @ 083D5140
	.incbin "assets/sprites/objects/palettes/249.gbapal"
dObjectsSpriteGameBoyPlayerPalette249: @ 083D5160
	.incbin "assets/sprites/objects/palettes/249_gbp.gbapal"
dObjectsSpritePalette250: @ 083D5180
	.incbin "assets/sprites/objects/palettes/250.gbapal"
dObjectsSpriteGameBoyPlayerPalette250: @ 083D51A0
	.incbin "assets/sprites/objects/palettes/250_gbp.gbapal"
dObjectsSpritePalette251: @ 083D51C0
	.incbin "assets/sprites/objects/palettes/251.gbapal"
dObjectsSpriteGameBoyPlayerPalette251: @ 083D51E0
	.incbin "assets/sprites/objects/palettes/251_gbp.gbapal"
dObjectsSpritePalette252: @ 083D5200
	.incbin "assets/sprites/objects/palettes/252.gbapal"
dObjectsSpriteGameBoyPlayerPalette252: @ 083D5220
	.incbin "assets/sprites/objects/palettes/252_gbp.gbapal"
dObjectsSpritePalette253: @ 083D5240
	.incbin "assets/sprites/objects/palettes/253.gbapal"
dObjectsSpriteGameBoyPlayerPalette253: @ 083D5260
	.incbin "assets/sprites/objects/palettes/253_gbp.gbapal"
dObjectsSpritePalette254: @ 083D5280
	.incbin "assets/sprites/objects/palettes/254.gbapal"
dObjectsSpriteGameBoyPlayerPalette254: @ 083D52A0
	.incbin "assets/sprites/objects/palettes/254_gbp.gbapal"
dObjectsSpritePalette255: @ 083D52C0
	.incbin "assets/sprites/objects/palettes/255.gbapal"
dObjectsSpriteGameBoyPlayerPalette255: @ 083D52E0
	.incbin "assets/sprites/objects/palettes/255_gbp.gbapal"
dObjectsSpritePalette256: @ 083D5300
	.incbin "assets/sprites/objects/palettes/256.gbapal"
dObjectsSpriteGameBoyPlayerPalette256: @ 083D5320
	.incbin "assets/sprites/objects/palettes/256_gbp.gbapal"
dObjectsSpritePalette257: @ 083D5340
	.incbin "assets/sprites/objects/palettes/257.gbapal"
dObjectsSpriteGameBoyPlayerPalette257: @ 083D5360
	.incbin "assets/sprites/objects/palettes/257_gbp.gbapal"
dObjectsSpritePalette258: @ 083D5380
	.incbin "assets/sprites/objects/palettes/258.gbapal"
dObjectsSpriteGameBoyPlayerPalette258: @ 083D53A0
	.incbin "assets/sprites/objects/palettes/258_gbp.gbapal"
dObjectsSpritePalette259: @ 083D53C0
	.incbin "assets/sprites/objects/palettes/259.gbapal"
dObjectsSpriteGameBoyPlayerPalette259: @ 083D53E0
	.incbin "assets/sprites/objects/palettes/259_gbp.gbapal"
dObjectsSpritePalette260: @ 083D5400
	.incbin "assets/sprites/objects/palettes/260.gbapal"
dObjectsSpriteGameBoyPlayerPalette260: @ 083D5420
	.incbin "assets/sprites/objects/palettes/260_gbp.gbapal"
dObjectsSpritePalette261: @ 083D5440
	.incbin "assets/sprites/objects/palettes/261.gbapal"
dObjectsSpriteGameBoyPlayerPalette261: @ 083D5460
	.incbin "assets/sprites/objects/palettes/261_gbp.gbapal"
dObjectsSpritePalette262: @ 083D5480
	.incbin "assets/sprites/objects/palettes/262.gbapal"
dObjectsSpriteGameBoyPlayerPalette262: @ 083D5580
	.incbin "assets/sprites/objects/palettes/262_gbp.gbapal"
dObjectsSpritePalette263: @ 083D5680
	.incbin "assets/sprites/objects/palettes/263.gbapal"
dObjectsSpriteGameBoyPlayerPalette263: @ 083D56A0
	.incbin "assets/sprites/objects/palettes/263_gbp.gbapal"

	.global dObjectsSpritePalettes
dObjectsSpritePalettes: @ 083D56C0
	.4byte dObjectsSpritePalette0
	.4byte dObjectsSpritePalette1
	.4byte dObjectsSpritePalette2
	.4byte dObjectsSpritePalette3
	.4byte dObjectsSpritePalette4
	.4byte dObjectsSpritePalette5
	.4byte dObjectsSpritePalette6
	.4byte dObjectsSpritePalette7
	.4byte dObjectsSpritePalette8
	.4byte dObjectsSpritePalette9
	.4byte dObjectsSpritePalette10
	.4byte dObjectsSpritePalette11
	.4byte dObjectsSpritePalette12
	.4byte dObjectsSpritePalette13
	.4byte dObjectsSpritePalette14
	.4byte dObjectsSpritePalette15
	.4byte dObjectsSpritePalette16
	.4byte dObjectsSpritePalette17
	.4byte dObjectsSpritePalette18
	.4byte dObjectsSpritePalette19
	.4byte dObjectsSpritePalette20
	.4byte dObjectsSpritePalette21
	.4byte dObjectsSpritePalette22
	.4byte dObjectsSpritePalette23
	.4byte dObjectsSpritePalette24
	.4byte dObjectsSpritePalette25
	.4byte dObjectsSpritePalette26
	.4byte dObjectsSpritePalette27
	.4byte dObjectsSpritePalette28
	.4byte dObjectsSpritePalette29
	.4byte dObjectsSpritePalette30
	.4byte dObjectsSpritePalette31
	.4byte dObjectsSpritePalette32
	.4byte dObjectsSpritePalette33
	.4byte dObjectsSpritePalette34
	.4byte dObjectsSpritePalette35
	.4byte dObjectsSpritePalette36
	.4byte dObjectsSpritePalette37
	.4byte dObjectsSpritePalette38
	.4byte dObjectsSpritePalette39
	.4byte dObjectsSpritePalette40
	.4byte dObjectsSpritePalette41
	.4byte dObjectsSpritePalette42
	.4byte dObjectsSpritePalette43
	.4byte dObjectsSpritePalette44
	.4byte dObjectsSpritePalette45
	.4byte dObjectsSpritePalette46
	.4byte dObjectsSpritePalette47
	.4byte dObjectsSpritePalette48
	.4byte dObjectsSpritePalette49
	.4byte dObjectsSpritePalette50
	.4byte dObjectsSpritePalette51
	.4byte dObjectsSpritePalette52
	.4byte dObjectsSpritePalette53
	.4byte dObjectsSpritePalette54
	.4byte dObjectsSpritePalette55
	.4byte dObjectsSpritePalette56
	.4byte dObjectsSpritePalette57
	.4byte dObjectsSpritePalette58
	.4byte dObjectsSpritePalette59
	.4byte dObjectsSpritePalette60
	.4byte dObjectsSpritePalette61
	.4byte dObjectsSpritePalette62
	.4byte dObjectsSpritePalette63
	.4byte dObjectsSpritePalette64
	.4byte dObjectsSpritePalette65
	.4byte dObjectsSpritePalette66
	.4byte dObjectsSpritePalette67
	.4byte dObjectsSpritePalette68
	.4byte dObjectsSpritePalette69
	.4byte dObjectsSpritePalette70
	.4byte dObjectsSpritePalette71
	.4byte dObjectsSpritePalette72
	.4byte dObjectsSpritePalette73
	.4byte dObjectsSpritePalette74
	.4byte dObjectsSpritePalette75
	.4byte dObjectsSpritePalette76
	.4byte dObjectsSpritePalette77
	.4byte dObjectsSpritePalette78
	.4byte dObjectsSpritePalette79
	.4byte dObjectsSpritePalette80
	.4byte dObjectsSpritePalette81
	.4byte dObjectsSpritePalette82
	.4byte dObjectsSpritePalette83
	.4byte dObjectsSpritePalette84
	.4byte dObjectsSpritePalette85
	.4byte dObjectsSpritePalette86
	.4byte dObjectsSpritePalette87
	.4byte dObjectsSpritePalette88
	.4byte dObjectsSpritePalette89
	.4byte dObjectsSpritePalette90
	.4byte dObjectsSpritePalette91
	.4byte dObjectsSpritePalette92
	.4byte dObjectsSpritePalette93
	.4byte dObjectsSpritePalette94
	.4byte dObjectsSpritePalette95
	.4byte dObjectsSpritePalette96
	.4byte dObjectsSpritePalette97
	.4byte dObjectsSpritePalette98
	.4byte dObjectsSpritePalette99
	.4byte dObjectsSpritePalette100
	.4byte dObjectsSpritePalette101
	.4byte dObjectsSpritePalette102
	.4byte dObjectsSpritePalette103
	.4byte dObjectsSpritePalette104
	.4byte dObjectsSpritePalette105
	.4byte dObjectsSpritePalette106
	.4byte dObjectsSpritePalette107
	.4byte dObjectsSpritePalette108
	.4byte dObjectsSpritePalette109
	.4byte dObjectsSpritePalette110
	.4byte dObjectsSpritePalette111
	.4byte dObjectsSpritePalette112
	.4byte dObjectsSpritePalette113
	.4byte dObjectsSpritePalette114
	.4byte dObjectsSpritePalette115
	.4byte dObjectsSpritePalette116
	.4byte dObjectsSpritePalette117
	.4byte dObjectsSpritePalette118
	.4byte dObjectsSpritePalette119
	.4byte dObjectsSpritePalette120
	.4byte dObjectsSpritePalette121
	.4byte dObjectsSpritePalette122
	.4byte dObjectsSpritePalette123
	.4byte dObjectsSpritePalette124
	.4byte dObjectsSpritePalette125
	.4byte dObjectsSpritePalette126
	.4byte dObjectsSpritePalette127
	.4byte dObjectsSpritePalette128
	.4byte dObjectsSpritePalette129
	.4byte dObjectsSpritePalette130
	.4byte dObjectsSpritePalette131
	.4byte dObjectsSpritePalette132
	.4byte dObjectsSpritePalette133
	.4byte dObjectsSpritePalette134
	.4byte dObjectsSpritePalette135
	.4byte dObjectsSpritePalette136
	.4byte dObjectsSpritePalette137
	.4byte dObjectsSpritePalette138
	.4byte dObjectsSpritePalette139
	.4byte dObjectsSpritePalette140
	.4byte dObjectsSpritePalette141
	.4byte dObjectsSpritePalette142
	.4byte dObjectsSpritePalette143
	.4byte dObjectsSpritePalette144
	.4byte dObjectsSpritePalette145
	.4byte dObjectsSpritePalette146
	.4byte dObjectsSpritePalette147
	.4byte dObjectsSpritePalette148
	.4byte dObjectsSpritePalette149
	.4byte dObjectsSpritePalette150
	.4byte dObjectsSpritePalette151
	.4byte dObjectsSpritePalette152
	.4byte dObjectsSpritePalette153
	.4byte dObjectsSpritePalette154
	.4byte dObjectsSpritePalette155
	.4byte dObjectsSpritePalette156
	.4byte dObjectsSpritePalette157
	.4byte dObjectsSpritePalette158
	.4byte dObjectsSpritePalette159
	.4byte dObjectsSpritePalette160
	.4byte dObjectsSpritePalette161
	.4byte dObjectsSpritePalette162
	.4byte dObjectsSpritePalette163
	.4byte dObjectsSpritePalette164
	.4byte dObjectsSpritePalette165
	.4byte dObjectsSpritePalette166
	.4byte dObjectsSpritePalette167
	.4byte dObjectsSpritePalette168
	.4byte dObjectsSpritePalette169
	.4byte dObjectsSpritePalette170
	.4byte dObjectsSpritePalette171
	.4byte dObjectsSpritePalette172
	.4byte dObjectsSpritePalette173
	.4byte dObjectsSpritePalette174
	.4byte dObjectsSpritePalette175
	.4byte dObjectsSpritePalette176
	.4byte dObjectsSpritePalette177
	.4byte dObjectsSpritePalette178
	.4byte dObjectsSpritePalette179
	.4byte dObjectsSpritePalette180
	.4byte dObjectsSpritePalette181
	.4byte dObjectsSpritePalette182
	.4byte dObjectsSpritePalette183
	.4byte dObjectsSpritePalette184
	.4byte dObjectsSpritePalette185
	.4byte dObjectsSpritePalette186
	.4byte dObjectsSpritePalette187
	.4byte dObjectsSpritePalette188
	.4byte dObjectsSpritePalette189
	.4byte dObjectsSpritePalette190
	.4byte dObjectsSpritePalette191
	.4byte dObjectsSpritePalette192
	.4byte dObjectsSpritePalette193
	.4byte dObjectsSpritePalette194
	.4byte dObjectsSpritePalette195
	.4byte dObjectsSpritePalette196
	.4byte dObjectsSpritePalette197
	.4byte dObjectsSpritePalette198
	.4byte dObjectsSpritePalette199
	.4byte dObjectsSpritePalette200
	.4byte dObjectsSpritePalette201
	.4byte dObjectsSpritePalette202
	.4byte dObjectsSpritePalette203
	.4byte dObjectsSpritePalette204
	.4byte dObjectsSpritePalette205
	.4byte dObjectsSpritePalette206
	.4byte dObjectsSpritePalette207
	.4byte dObjectsSpritePalette208
	.4byte dObjectsSpritePalette209
	.4byte dObjectsSpritePalette210
	.4byte dObjectsSpritePalette211
	.4byte dObjectsSpritePalette212
	.4byte dObjectsSpritePalette213
	.4byte dObjectsSpritePalette214
	.4byte dObjectsSpritePalette215
	.4byte dObjectsSpritePalette216
	.4byte dObjectsSpritePalette217
	.4byte dObjectsSpritePalette218
	.4byte dObjectsSpritePalette219
	.4byte dObjectsSpritePalette220
	.4byte dObjectsSpritePalette221
	.4byte dObjectsSpritePalette222
	.4byte dObjectsSpritePalette223
	.4byte dObjectsSpritePalette224
	.4byte dObjectsSpritePalette225
	.4byte dObjectsSpritePalette226
	.4byte dObjectsSpritePalette227
	.4byte dObjectsSpritePalette228
	.4byte dObjectsSpritePalette229
	.4byte dObjectsSpritePalette230
	.4byte dObjectsSpritePalette231
	.4byte dObjectsSpritePalette232
	.4byte dObjectsSpritePalette233
	.4byte dObjectsSpritePalette234
	.4byte dObjectsSpritePalette235
	.4byte dObjectsSpritePalette236
	.4byte dObjectsSpritePalette237
	.4byte dObjectsSpritePalette238
	.4byte dObjectsSpritePalette239
	.4byte dObjectsSpritePalette240
	.4byte dObjectsSpritePalette241
	.4byte dObjectsSpritePalette242
	.4byte dObjectsSpritePalette243
	.4byte dObjectsSpritePalette244
	.4byte dObjectsSpritePalette245
	.4byte dObjectsSpritePalette246
	.4byte dObjectsSpritePalette247
	.4byte dObjectsSpritePalette248
	.4byte dObjectsSpritePalette249
	.4byte dObjectsSpritePalette250
	.4byte dObjectsSpritePalette251
	.4byte dObjectsSpritePalette252
	.4byte dObjectsSpritePalette253
	.4byte dObjectsSpritePalette254
	.4byte dObjectsSpritePalette255
	.4byte dObjectsSpritePalette256
	.4byte dObjectsSpritePalette257
	.4byte dObjectsSpritePalette258
	.4byte dObjectsSpritePalette259
	.4byte dObjectsSpritePalette260
	.4byte dObjectsSpritePalette261
	.4byte dObjectsSpritePalette262
	.4byte dObjectsSpritePalette263

	.global dObjectsSpriteGameBoyPlayerPalettes
dObjectsSpriteGameBoyPlayerPalettes: @ 083D5AE0
	.4byte dObjectsSpriteGameBoyPlayerPalette0
	.4byte dObjectsSpriteGameBoyPlayerPalette1
	.4byte dObjectsSpriteGameBoyPlayerPalette2
	.4byte dObjectsSpriteGameBoyPlayerPalette3
	.4byte dObjectsSpriteGameBoyPlayerPalette4
	.4byte dObjectsSpriteGameBoyPlayerPalette5
	.4byte dObjectsSpriteGameBoyPlayerPalette6
	.4byte dObjectsSpriteGameBoyPlayerPalette7
	.4byte dObjectsSpriteGameBoyPlayerPalette8
	.4byte dObjectsSpriteGameBoyPlayerPalette9
	.4byte dObjectsSpriteGameBoyPlayerPalette10
	.4byte dObjectsSpriteGameBoyPlayerPalette11
	.4byte dObjectsSpriteGameBoyPlayerPalette12
	.4byte dObjectsSpriteGameBoyPlayerPalette13
	.4byte dObjectsSpriteGameBoyPlayerPalette14
	.4byte dObjectsSpriteGameBoyPlayerPalette15
	.4byte dObjectsSpriteGameBoyPlayerPalette16
	.4byte dObjectsSpriteGameBoyPlayerPalette17
	.4byte dObjectsSpriteGameBoyPlayerPalette18
	.4byte dObjectsSpriteGameBoyPlayerPalette19
	.4byte dObjectsSpriteGameBoyPlayerPalette20
	.4byte dObjectsSpriteGameBoyPlayerPalette21
	.4byte dObjectsSpriteGameBoyPlayerPalette22
	.4byte dObjectsSpriteGameBoyPlayerPalette23
	.4byte dObjectsSpriteGameBoyPlayerPalette24
	.4byte dObjectsSpriteGameBoyPlayerPalette25
	.4byte dObjectsSpriteGameBoyPlayerPalette26
	.4byte dObjectsSpriteGameBoyPlayerPalette27
	.4byte dObjectsSpriteGameBoyPlayerPalette28
	.4byte dObjectsSpriteGameBoyPlayerPalette29
	.4byte dObjectsSpriteGameBoyPlayerPalette30
	.4byte dObjectsSpriteGameBoyPlayerPalette31
	.4byte dObjectsSpriteGameBoyPlayerPalette32
	.4byte dObjectsSpriteGameBoyPlayerPalette33
	.4byte dObjectsSpriteGameBoyPlayerPalette34
	.4byte dObjectsSpriteGameBoyPlayerPalette35
	.4byte dObjectsSpriteGameBoyPlayerPalette36
	.4byte dObjectsSpriteGameBoyPlayerPalette37
	.4byte dObjectsSpriteGameBoyPlayerPalette38
	.4byte dObjectsSpriteGameBoyPlayerPalette39
	.4byte dObjectsSpriteGameBoyPlayerPalette40
	.4byte dObjectsSpriteGameBoyPlayerPalette41
	.4byte dObjectsSpriteGameBoyPlayerPalette42
	.4byte dObjectsSpriteGameBoyPlayerPalette43
	.4byte dObjectsSpriteGameBoyPlayerPalette44
	.4byte dObjectsSpriteGameBoyPlayerPalette45
	.4byte dObjectsSpriteGameBoyPlayerPalette46
	.4byte dObjectsSpriteGameBoyPlayerPalette47
	.4byte dObjectsSpriteGameBoyPlayerPalette48
	.4byte dObjectsSpriteGameBoyPlayerPalette49
	.4byte dObjectsSpriteGameBoyPlayerPalette50
	.4byte dObjectsSpriteGameBoyPlayerPalette51
	.4byte dObjectsSpriteGameBoyPlayerPalette52
	.4byte dObjectsSpriteGameBoyPlayerPalette53
	.4byte dObjectsSpriteGameBoyPlayerPalette54
	.4byte dObjectsSpriteGameBoyPlayerPalette55
	.4byte dObjectsSpriteGameBoyPlayerPalette56
	.4byte dObjectsSpriteGameBoyPlayerPalette57
	.4byte dObjectsSpriteGameBoyPlayerPalette58
	.4byte dObjectsSpriteGameBoyPlayerPalette59
	.4byte dObjectsSpriteGameBoyPlayerPalette60
	.4byte dObjectsSpriteGameBoyPlayerPalette61
	.4byte dObjectsSpriteGameBoyPlayerPalette62
	.4byte dObjectsSpriteGameBoyPlayerPalette63
	.4byte dObjectsSpriteGameBoyPlayerPalette64
	.4byte dObjectsSpriteGameBoyPlayerPalette65
	.4byte dObjectsSpriteGameBoyPlayerPalette66
	.4byte dObjectsSpriteGameBoyPlayerPalette67
	.4byte dObjectsSpriteGameBoyPlayerPalette68
	.4byte dObjectsSpriteGameBoyPlayerPalette69
	.4byte dObjectsSpriteGameBoyPlayerPalette70
	.4byte dObjectsSpriteGameBoyPlayerPalette71
	.4byte dObjectsSpriteGameBoyPlayerPalette72
	.4byte dObjectsSpriteGameBoyPlayerPalette73
	.4byte dObjectsSpriteGameBoyPlayerPalette74
	.4byte dObjectsSpriteGameBoyPlayerPalette75
	.4byte dObjectsSpriteGameBoyPlayerPalette76
	.4byte dObjectsSpriteGameBoyPlayerPalette77
	.4byte dObjectsSpriteGameBoyPlayerPalette78
	.4byte dObjectsSpriteGameBoyPlayerPalette79
	.4byte dObjectsSpriteGameBoyPlayerPalette80
	.4byte dObjectsSpriteGameBoyPlayerPalette81
	.4byte dObjectsSpriteGameBoyPlayerPalette82
	.4byte dObjectsSpriteGameBoyPlayerPalette83
	.4byte dObjectsSpriteGameBoyPlayerPalette84
	.4byte dObjectsSpriteGameBoyPlayerPalette85
	.4byte dObjectsSpriteGameBoyPlayerPalette86
	.4byte dObjectsSpriteGameBoyPlayerPalette87
	.4byte dObjectsSpriteGameBoyPlayerPalette88
	.4byte dObjectsSpriteGameBoyPlayerPalette89
	.4byte dObjectsSpriteGameBoyPlayerPalette90
	.4byte dObjectsSpriteGameBoyPlayerPalette91
	.4byte dObjectsSpriteGameBoyPlayerPalette92
	.4byte dObjectsSpriteGameBoyPlayerPalette93
	.4byte dObjectsSpriteGameBoyPlayerPalette94
	.4byte dObjectsSpriteGameBoyPlayerPalette95
	.4byte dObjectsSpriteGameBoyPlayerPalette96
	.4byte dObjectsSpriteGameBoyPlayerPalette97
	.4byte dObjectsSpriteGameBoyPlayerPalette98
	.4byte dObjectsSpriteGameBoyPlayerPalette99
	.4byte dObjectsSpriteGameBoyPlayerPalette100
	.4byte dObjectsSpriteGameBoyPlayerPalette101
	.4byte dObjectsSpriteGameBoyPlayerPalette102
	.4byte dObjectsSpriteGameBoyPlayerPalette103
	.4byte dObjectsSpriteGameBoyPlayerPalette104
	.4byte dObjectsSpriteGameBoyPlayerPalette105
	.4byte dObjectsSpriteGameBoyPlayerPalette106
	.4byte dObjectsSpriteGameBoyPlayerPalette107
	.4byte dObjectsSpriteGameBoyPlayerPalette108
	.4byte dObjectsSpriteGameBoyPlayerPalette109
	.4byte dObjectsSpriteGameBoyPlayerPalette110
	.4byte dObjectsSpriteGameBoyPlayerPalette111
	.4byte dObjectsSpriteGameBoyPlayerPalette112
	.4byte dObjectsSpriteGameBoyPlayerPalette113
	.4byte dObjectsSpriteGameBoyPlayerPalette114
	.4byte dObjectsSpriteGameBoyPlayerPalette115
	.4byte dObjectsSpriteGameBoyPlayerPalette116
	.4byte dObjectsSpriteGameBoyPlayerPalette117
	.4byte dObjectsSpriteGameBoyPlayerPalette118
	.4byte dObjectsSpriteGameBoyPlayerPalette119
	.4byte dObjectsSpriteGameBoyPlayerPalette120
	.4byte dObjectsSpriteGameBoyPlayerPalette121
	.4byte dObjectsSpriteGameBoyPlayerPalette122
	.4byte dObjectsSpriteGameBoyPlayerPalette123
	.4byte dObjectsSpriteGameBoyPlayerPalette124
	.4byte dObjectsSpriteGameBoyPlayerPalette125
	.4byte dObjectsSpriteGameBoyPlayerPalette126
	.4byte dObjectsSpriteGameBoyPlayerPalette127
	.4byte dObjectsSpriteGameBoyPlayerPalette128
	.4byte dObjectsSpriteGameBoyPlayerPalette129
	.4byte dObjectsSpriteGameBoyPlayerPalette130
	.4byte dObjectsSpriteGameBoyPlayerPalette131
	.4byte dObjectsSpriteGameBoyPlayerPalette132
	.4byte dObjectsSpriteGameBoyPlayerPalette133
	.4byte dObjectsSpriteGameBoyPlayerPalette134
	.4byte dObjectsSpriteGameBoyPlayerPalette135
	.4byte dObjectsSpriteGameBoyPlayerPalette136
	.4byte dObjectsSpriteGameBoyPlayerPalette137
	.4byte dObjectsSpriteGameBoyPlayerPalette138
	.4byte dObjectsSpriteGameBoyPlayerPalette139
	.4byte dObjectsSpriteGameBoyPlayerPalette140
	.4byte dObjectsSpriteGameBoyPlayerPalette141
	.4byte dObjectsSpriteGameBoyPlayerPalette142
	.4byte dObjectsSpriteGameBoyPlayerPalette143
	.4byte dObjectsSpriteGameBoyPlayerPalette144
	.4byte dObjectsSpriteGameBoyPlayerPalette145
	.4byte dObjectsSpriteGameBoyPlayerPalette146
	.4byte dObjectsSpriteGameBoyPlayerPalette147
	.4byte dObjectsSpriteGameBoyPlayerPalette148
	.4byte dObjectsSpriteGameBoyPlayerPalette149
	.4byte dObjectsSpriteGameBoyPlayerPalette150
	.4byte dObjectsSpriteGameBoyPlayerPalette151
	.4byte dObjectsSpriteGameBoyPlayerPalette152
	.4byte dObjectsSpriteGameBoyPlayerPalette153
	.4byte dObjectsSpriteGameBoyPlayerPalette154
	.4byte dObjectsSpriteGameBoyPlayerPalette155
	.4byte dObjectsSpriteGameBoyPlayerPalette156
	.4byte dObjectsSpriteGameBoyPlayerPalette157
	.4byte dObjectsSpriteGameBoyPlayerPalette158
	.4byte dObjectsSpriteGameBoyPlayerPalette159
	.4byte dObjectsSpriteGameBoyPlayerPalette160
	.4byte dObjectsSpriteGameBoyPlayerPalette161
	.4byte dObjectsSpriteGameBoyPlayerPalette162
	.4byte dObjectsSpriteGameBoyPlayerPalette163
	.4byte dObjectsSpriteGameBoyPlayerPalette164
	.4byte dObjectsSpriteGameBoyPlayerPalette165
	.4byte dObjectsSpriteGameBoyPlayerPalette166
	.4byte dObjectsSpriteGameBoyPlayerPalette167
	.4byte dObjectsSpriteGameBoyPlayerPalette168
	.4byte dObjectsSpriteGameBoyPlayerPalette169
	.4byte dObjectsSpriteGameBoyPlayerPalette170
	.4byte dObjectsSpriteGameBoyPlayerPalette171
	.4byte dObjectsSpriteGameBoyPlayerPalette172
	.4byte dObjectsSpriteGameBoyPlayerPalette173
	.4byte dObjectsSpriteGameBoyPlayerPalette174
	.4byte dObjectsSpriteGameBoyPlayerPalette175
	.4byte dObjectsSpriteGameBoyPlayerPalette176
	.4byte dObjectsSpriteGameBoyPlayerPalette177
	.4byte dObjectsSpriteGameBoyPlayerPalette178
	.4byte dObjectsSpriteGameBoyPlayerPalette179
	.4byte dObjectsSpriteGameBoyPlayerPalette180
	.4byte dObjectsSpriteGameBoyPlayerPalette181
	.4byte dObjectsSpriteGameBoyPlayerPalette182
	.4byte dObjectsSpriteGameBoyPlayerPalette183
	.4byte dObjectsSpriteGameBoyPlayerPalette184
	.4byte dObjectsSpriteGameBoyPlayerPalette185
	.4byte dObjectsSpriteGameBoyPlayerPalette186
	.4byte dObjectsSpriteGameBoyPlayerPalette187
	.4byte dObjectsSpriteGameBoyPlayerPalette188
	.4byte dObjectsSpriteGameBoyPlayerPalette189
	.4byte dObjectsSpriteGameBoyPlayerPalette190
	.4byte dObjectsSpriteGameBoyPlayerPalette191
	.4byte dObjectsSpriteGameBoyPlayerPalette192
	.4byte dObjectsSpriteGameBoyPlayerPalette193
	.4byte dObjectsSpriteGameBoyPlayerPalette194
	.4byte dObjectsSpriteGameBoyPlayerPalette195
	.4byte dObjectsSpriteGameBoyPlayerPalette196
	.4byte dObjectsSpriteGameBoyPlayerPalette197
	.4byte dObjectsSpriteGameBoyPlayerPalette198
	.4byte dObjectsSpriteGameBoyPlayerPalette199
	.4byte dObjectsSpriteGameBoyPlayerPalette200
	.4byte dObjectsSpriteGameBoyPlayerPalette201
	.4byte dObjectsSpriteGameBoyPlayerPalette202
	.4byte dObjectsSpriteGameBoyPlayerPalette203
	.4byte dObjectsSpriteGameBoyPlayerPalette204
	.4byte dObjectsSpriteGameBoyPlayerPalette205
	.4byte dObjectsSpriteGameBoyPlayerPalette206
	.4byte dObjectsSpriteGameBoyPlayerPalette207
	.4byte dObjectsSpriteGameBoyPlayerPalette208
	.4byte dObjectsSpriteGameBoyPlayerPalette209
	.4byte dObjectsSpriteGameBoyPlayerPalette210
	.4byte dObjectsSpriteGameBoyPlayerPalette211
	.4byte dObjectsSpriteGameBoyPlayerPalette212
	.4byte dObjectsSpriteGameBoyPlayerPalette213
	.4byte dObjectsSpriteGameBoyPlayerPalette214
	.4byte dObjectsSpriteGameBoyPlayerPalette215
	.4byte dObjectsSpriteGameBoyPlayerPalette216
	.4byte dObjectsSpriteGameBoyPlayerPalette217
	.4byte dObjectsSpriteGameBoyPlayerPalette218
	.4byte dObjectsSpriteGameBoyPlayerPalette219
	.4byte dObjectsSpriteGameBoyPlayerPalette220
	.4byte dObjectsSpriteGameBoyPlayerPalette221
	.4byte dObjectsSpriteGameBoyPlayerPalette222
	.4byte dObjectsSpriteGameBoyPlayerPalette223
	.4byte dObjectsSpriteGameBoyPlayerPalette224
	.4byte dObjectsSpriteGameBoyPlayerPalette225
	.4byte dObjectsSpriteGameBoyPlayerPalette226
	.4byte dObjectsSpriteGameBoyPlayerPalette227
	.4byte dObjectsSpriteGameBoyPlayerPalette228
	.4byte dObjectsSpriteGameBoyPlayerPalette229
	.4byte dObjectsSpriteGameBoyPlayerPalette230
	.4byte dObjectsSpriteGameBoyPlayerPalette231
	.4byte dObjectsSpriteGameBoyPlayerPalette232
	.4byte dObjectsSpriteGameBoyPlayerPalette233
	.4byte dObjectsSpriteGameBoyPlayerPalette234
	.4byte dObjectsSpriteGameBoyPlayerPalette235
	.4byte dObjectsSpriteGameBoyPlayerPalette236
	.4byte dObjectsSpriteGameBoyPlayerPalette237
	.4byte dObjectsSpriteGameBoyPlayerPalette238
	.4byte dObjectsSpriteGameBoyPlayerPalette239
	.4byte dObjectsSpriteGameBoyPlayerPalette240
	.4byte dObjectsSpriteGameBoyPlayerPalette241
	.4byte dObjectsSpriteGameBoyPlayerPalette242
	.4byte dObjectsSpriteGameBoyPlayerPalette243
	.4byte dObjectsSpriteGameBoyPlayerPalette244
	.4byte dObjectsSpriteGameBoyPlayerPalette245
	.4byte dObjectsSpriteGameBoyPlayerPalette246
	.4byte dObjectsSpriteGameBoyPlayerPalette247
	.4byte dObjectsSpriteGameBoyPlayerPalette248
	.4byte dObjectsSpriteGameBoyPlayerPalette249
	.4byte dObjectsSpriteGameBoyPlayerPalette250
	.4byte dObjectsSpriteGameBoyPlayerPalette251
	.4byte dObjectsSpriteGameBoyPlayerPalette252
	.4byte dObjectsSpriteGameBoyPlayerPalette253
	.4byte dObjectsSpriteGameBoyPlayerPalette254
	.4byte dObjectsSpriteGameBoyPlayerPalette255
	.4byte dObjectsSpriteGameBoyPlayerPalette256
	.4byte dObjectsSpriteGameBoyPlayerPalette257
	.4byte dObjectsSpriteGameBoyPlayerPalette258
	.4byte dObjectsSpriteGameBoyPlayerPalette259
	.4byte dObjectsSpriteGameBoyPlayerPalette260
	.4byte dObjectsSpriteGameBoyPlayerPalette261
	.4byte dObjectsSpriteGameBoyPlayerPalette262
	.4byte dObjectsSpriteGameBoyPlayerPalette263

	.global dObjectsSpritePaletteCounts
dObjectsSpritePaletteCounts: @ 083D5F00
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
