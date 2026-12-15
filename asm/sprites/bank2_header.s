	.include "asm/macros.inc"
	.include "asm/macros/sprite.inc"

	.data
	.align 2, 0

	.global dSpriteBank2Info
dSpriteBank2Info: @ 083CCC2C
	sprite_info palette=0, tiles=0, animation=0 @ 0
	sprite_info palette=1, tiles=1, animation=1, field_0_29=1 @ 1
	sprite_info palette=1, tiles=2, animation=2 @ 2
	sprite_info palette=1, tiles=3, animation=3 @ 3
	sprite_info palette=1, tiles=4, animation=4, field_0_29=1 @ 4
	sprite_info palette=1, tiles=5, animation=5 @ 5
	sprite_info palette=1, tiles=6, animation=6 @ 6
	sprite_info palette=2, tiles=7, animation=7 @ 7
	sprite_info palette=3, tiles=8, animation=8 @ 8
	sprite_info palette=4, tiles=9, animation=9, field_0_29=1 @ 9
	sprite_info palette=4, tiles=10, animation=10 @ 10
	sprite_info palette=4, tiles=11, animation=11 @ 11
	sprite_info palette=4, tiles=12, animation=12 @ 12
	sprite_info palette=4, tiles=13, animation=13 @ 13
	sprite_info palette=5, tiles=14, animation=14 @ 14
	sprite_info palette=4, tiles=15, animation=15 @ 15
	sprite_info palette=4, tiles=16, animation=16 @ 16
	sprite_info palette=6, tiles=17, animation=17, field_0_29=1 @ 17
	sprite_info palette=6, tiles=18, animation=18 @ 18
	sprite_info palette=7, tiles=19, animation=19 @ 19
	sprite_info palette=7, tiles=19, animation=20 @ 20
	sprite_info palette=7, tiles=20, animation=21 @ 21
	sprite_info palette=7, tiles=21, animation=22 @ 22
	sprite_info palette=8, tiles=22, animation=23, field_0_29=1 @ 23
	sprite_info palette=8, tiles=23, animation=24 @ 24
	sprite_info palette=8, tiles=24, animation=25 @ 25
	sprite_info palette=8, tiles=25, animation=26 @ 26
	sprite_info palette=8, tiles=26, animation=27 @ 27
	sprite_info palette=8, tiles=27, animation=28 @ 28
	sprite_info palette=9, tiles=28, animation=29, field_0_29=1 @ 29
	sprite_info palette=9, tiles=29, animation=30 @ 30
	sprite_info palette=9, tiles=30, animation=31 @ 31
	sprite_info palette=9, tiles=31, animation=32 @ 32
	sprite_info palette=8, tiles=32, animation=33 @ 33
	sprite_info palette=8, tiles=33, animation=34 @ 34
	sprite_info palette=9, tiles=34, animation=35 @ 35
	sprite_info palette=8, tiles=35, animation=36 @ 36
	sprite_info palette=9, tiles=36, animation=37 @ 37
	sprite_info palette=10, tiles=37, animation=38 @ 38
	sprite_info palette=11, tiles=38, animation=39 @ 39
	sprite_info palette=12, tiles=39, animation=40, field_0_29=1 @ 40
	sprite_info palette=12, tiles=40, animation=41 @ 41
	sprite_info palette=12, tiles=41, animation=42 @ 42
	sprite_info palette=12, tiles=42, animation=43 @ 43
	sprite_info palette=12, tiles=43, animation=44 @ 44
	sprite_info palette=12, tiles=44, animation=45 @ 45
	sprite_info palette=13, tiles=44, animation=45 @ 46
	sprite_info palette=12, tiles=45, animation=46 @ 47
	sprite_info palette=12, tiles=46, animation=47 @ 48
	sprite_info palette=12, tiles=47, animation=48 @ 49
	sprite_info palette=12, tiles=48, animation=49 @ 50
	sprite_info palette=14, tiles=49, animation=50 @ 51
	sprite_info palette=15, tiles=50, animation=51 @ 52
	sprite_info palette=12, tiles=51, animation=52 @ 53
	sprite_info palette=16, tiles=52, animation=53 @ 54
	sprite_info palette=17, tiles=52, animation=53 @ 55
	sprite_info palette=18, tiles=53, animation=54, field_0_29=1 @ 56
	sprite_info palette=18, tiles=54, animation=55 @ 57
	sprite_info palette=18, tiles=54, animation=56 @ 58
	sprite_info palette=18, tiles=55, animation=57 @ 59
	sprite_info palette=18, tiles=56, animation=58 @ 60
	sprite_info palette=18, tiles=57, animation=59 @ 61
	sprite_info palette=18, tiles=58, animation=60 @ 62
	sprite_info palette=18, tiles=59, animation=61 @ 63
	sprite_info palette=18, tiles=60, animation=62 @ 64
	sprite_info palette=19, tiles=61, animation=63, field_0_29=1 @ 65
	sprite_info palette=19, tiles=62, animation=64 @ 66
	sprite_info palette=20, tiles=63, animation=65, field_0_29=1 @ 67
	sprite_info palette=20, tiles=64, animation=66 @ 68
	sprite_info palette=21, tiles=65, animation=67 @ 69
	sprite_info palette=22, tiles=66, animation=68 @ 70
	sprite_info palette=23, tiles=67, animation=69 @ 71
	sprite_info palette=23, tiles=68, animation=70 @ 72
	sprite_info palette=24, tiles=69, animation=71, field_0_29=1 @ 73
	sprite_info palette=24, tiles=70, animation=72, field_0_29=1 @ 74
	sprite_info palette=24, tiles=71, animation=73 @ 75
	sprite_info palette=24, tiles=72, animation=74 @ 76
	sprite_info palette=24, tiles=73, animation=75 @ 77
	sprite_info palette=24, tiles=74, animation=76 @ 78
	sprite_info palette=24, tiles=75, animation=77 @ 79
	sprite_info palette=24, tiles=76, animation=78 @ 80
	sprite_info palette=24, tiles=77, animation=79 @ 81
	sprite_info palette=24, tiles=78, animation=80 @ 82
	sprite_info palette=24, tiles=79, animation=81 @ 83
	sprite_info palette=24, tiles=80, animation=82 @ 84
	sprite_info palette=24, tiles=81, animation=83 @ 85
	sprite_info palette=24, tiles=82, animation=84 @ 86
	sprite_info palette=25, tiles=83, animation=85 @ 87
	sprite_info palette=25, tiles=84, animation=86, field_0_29=1 @ 88
	sprite_info palette=25, tiles=85, animation=87 @ 89
	sprite_info palette=25, tiles=86, animation=88 @ 90
	sprite_info palette=25, tiles=87, animation=89 @ 91
	sprite_info palette=25, tiles=88, animation=90 @ 92
	sprite_info palette=25, tiles=89, animation=91 @ 93
	sprite_info palette=25, tiles=90, animation=92 @ 94
	sprite_info palette=25, tiles=91, animation=93 @ 95
	sprite_info palette=25, tiles=92, animation=94 @ 96
	sprite_info palette=25, tiles=93, animation=95 @ 97
	sprite_info palette=25, tiles=94, animation=96 @ 98
	sprite_info palette=25, tiles=95, animation=97 @ 99
	sprite_info palette=26, tiles=96, animation=98 @ 100
	sprite_info palette=27, tiles=97, animation=99, field_0_29=1 @ 101
	sprite_info palette=27, tiles=98, animation=100, field_0_29=2 @ 102
	sprite_info palette=27, tiles=98, animation=101 @ 103
	sprite_info palette=27, tiles=98, animation=102 @ 104
	sprite_info palette=27, tiles=98, animation=103, field_0_29=1 @ 105
	sprite_info palette=27, tiles=98, animation=104 @ 106
	sprite_info palette=27, tiles=98, animation=105 @ 107
	sprite_info palette=28, tiles=99, animation=106, field_0_29=1 @ 108
	sprite_info palette=29, tiles=99, animation=106, field_0_29=1 @ 109
	sprite_info palette=28, tiles=100, animation=107 @ 110
	sprite_info palette=28, tiles=99, animation=108 @ 111
	sprite_info palette=29, tiles=99, animation=108 @ 112
	sprite_info palette=30, tiles=101, animation=109, field_0_29=1 @ 113
	sprite_info palette=30, tiles=102, animation=110 @ 114
	sprite_info palette=30, tiles=103, animation=111 @ 115
	sprite_info palette=30, tiles=104, animation=112, field_0_29=1 @ 116
	sprite_info palette=30, tiles=105, animation=113 @ 117
	sprite_info palette=31, tiles=106, animation=114, field_0_29=1 @ 118
	sprite_info palette=32, tiles=107, animation=114, field_0_29=1 @ 119
	sprite_info palette=33, tiles=108, animation=115 @ 120
	sprite_info palette=34, tiles=109, animation=116, field_0_29=1 @ 121
	sprite_info palette=34, tiles=110, animation=117 @ 122
	sprite_info palette=34, tiles=111, animation=118, field_0_29=2 @ 123
	sprite_info palette=34, tiles=112, animation=119 @ 124
	sprite_info palette=34, tiles=113, animation=120 @ 125
	sprite_info palette=34, tiles=114, animation=121, field_0_29=2 @ 126
	sprite_info palette=34, tiles=115, animation=122 @ 127
	sprite_info palette=34, tiles=116, animation=123 @ 128
	sprite_info palette=35, tiles=109, animation=124, field_0_29=1 @ 129
	sprite_info palette=35, tiles=117, animation=117 @ 130
	sprite_info palette=35, tiles=118, animation=118, field_0_29=2 @ 131
	sprite_info palette=35, tiles=119, animation=119 @ 132
	sprite_info palette=35, tiles=120, animation=125 @ 133
	sprite_info palette=35, tiles=121, animation=121, field_0_29=2 @ 134
	sprite_info palette=35, tiles=122, animation=122 @ 135
	sprite_info palette=35, tiles=123, animation=126 @ 136
	sprite_info palette=35, tiles=109, animation=127 @ 137
	sprite_info palette=35, tiles=124, animation=128 @ 138
	sprite_info palette=36, tiles=125, animation=129 @ 139
	sprite_info palette=35, tiles=126, animation=130 @ 140
	sprite_info palette=37, tiles=127, animation=131, field_0_29=1 @ 141
	sprite_info palette=38, tiles=128, animation=131, field_0_29=1 @ 142
	sprite_info palette=39, tiles=129, animation=131, field_0_29=1 @ 143
	sprite_info palette=40, tiles=130, animation=131, field_0_29=1 @ 144
	sprite_info palette=37, tiles=127, animation=132 @ 145
	sprite_info palette=37, tiles=131, animation=133 @ 146
	sprite_info palette=41, tiles=132, animation=134, field_0_29=1 @ 147
	sprite_info palette=42, tiles=132, animation=135, field_0_29=1 @ 148
	sprite_info palette=43, tiles=133, animation=136 @ 149
	sprite_info palette=44, tiles=134, animation=137, field_0_29=1 @ 150
	sprite_info palette=45, tiles=135, animation=137, field_0_29=1 @ 151
	sprite_info palette=46, tiles=136, animation=138, field_0_29=1 @ 152
	sprite_info palette=47, tiles=137, animation=137, field_0_29=1 @ 153
	sprite_info palette=48, tiles=138, animation=137, field_0_29=1 @ 154
	sprite_info palette=49, tiles=139, animation=138, field_0_29=1 @ 155
	sprite_info palette=44, tiles=140, animation=139 @ 156
	sprite_info palette=45, tiles=141, animation=140 @ 157
	sprite_info palette=46, tiles=142, animation=141 @ 158
	sprite_info palette=47, tiles=143, animation=140 @ 159
	sprite_info palette=48, tiles=144, animation=142 @ 160
	sprite_info palette=49, tiles=145, animation=140 @ 161
	sprite_info palette=46, tiles=146, animation=143 @ 162
	sprite_info palette=48, tiles=147, animation=144 @ 163
	sprite_info palette=50, tiles=148, animation=145 @ 164
	sprite_info palette=51, tiles=149, animation=146 @ 165
	sprite_info palette=51, tiles=150, animation=147 @ 166
	sprite_info palette=52, tiles=151, animation=148, field_0_29=1 @ 167
	sprite_info palette=53, tiles=152, animation=149, field_0_29=1 @ 168
	sprite_info palette=54, tiles=153, animation=150, field_0_29=1 @ 169
	sprite_info palette=54, tiles=154, animation=151, field_0_29=1 @ 170
	sprite_info palette=54, tiles=155, animation=152 @ 171
	sprite_info palette=54, tiles=156, animation=153 @ 172
	sprite_info palette=55, tiles=157, animation=154, field_0_29=1 @ 173
	sprite_info palette=56, tiles=158, animation=155 @ 174
	sprite_info palette=56, tiles=159, animation=156 @ 175
	sprite_info palette=57, tiles=160, animation=157 @ 176
	sprite_info palette=58, tiles=161, animation=158, field_0_29=1 @ 177
	sprite_info palette=58, tiles=162, animation=159 @ 178
	sprite_info palette=58, tiles=163, animation=160 @ 179
	sprite_info palette=58, tiles=164, animation=161 @ 180
	sprite_info palette=58, tiles=165, animation=162 @ 181
	sprite_info palette=58, tiles=166, animation=163 @ 182
	sprite_info palette=58, tiles=167, animation=164 @ 183
	sprite_info palette=58, tiles=168, animation=165 @ 184
	sprite_info palette=59, tiles=169, animation=166 @ 185
	sprite_info palette=60, tiles=170, animation=167 @ 186
	sprite_info palette=61, tiles=171, animation=168 @ 187
	sprite_info palette=62, tiles=172, animation=169 @ 188
	sprite_info palette=63, tiles=173, animation=170, field_0_29=1 @ 189
	sprite_info palette=63, tiles=174, animation=171 @ 190
	sprite_info palette=63, tiles=175, animation=172 @ 191
	sprite_info palette=63, tiles=176, animation=173 @ 192
	sprite_info palette=64, tiles=177, animation=174 @ 193
	sprite_info palette=63, tiles=178, animation=175 @ 194
	sprite_info palette=65, tiles=179, animation=176 @ 195
	sprite_info palette=66, tiles=180, animation=177, field_0_29=1 @ 196
	sprite_info palette=66, tiles=181, animation=178 @ 197
	sprite_info palette=66, tiles=182, animation=179 @ 198
	sprite_info palette=67, tiles=180, animation=180, field_0_29=1 @ 199
	sprite_info palette=67, tiles=181, animation=181 @ 200
	sprite_info palette=67, tiles=182, animation=182 @ 201
	sprite_info palette=68, tiles=183, animation=183, field_0_29=1 @ 202
	sprite_info palette=69, tiles=183, animation=183, field_0_29=1 @ 203
	sprite_info palette=68, tiles=184, animation=184, field_0_29=1 @ 204
	sprite_info palette=69, tiles=184, animation=185, field_0_29=1 @ 205
	sprite_info palette=70, tiles=185, animation=186, field_0_29=1 @ 206
	sprite_info palette=71, tiles=185, animation=186, field_0_29=1 @ 207
	sprite_info palette=70, tiles=186, animation=187 @ 208
	sprite_info palette=72, tiles=187, animation=188, field_0_29=1 @ 209
	sprite_info palette=72, tiles=188, animation=189 @ 210
	sprite_info palette=72, tiles=189, animation=190 @ 211
	sprite_info palette=72, tiles=190, animation=191 @ 212
	sprite_info palette=73, tiles=191, animation=192, field_0_29=1 @ 213
	sprite_info palette=74, tiles=191, animation=192, field_0_29=1 @ 214
	sprite_info palette=75, tiles=191, animation=192, field_0_29=1 @ 215
	sprite_info palette=76, tiles=191, animation=192, field_0_29=1 @ 216
	sprite_info palette=77, tiles=191, animation=192, field_0_29=1 @ 217
	sprite_info palette=78, tiles=191, animation=192, field_0_29=1 @ 218
	sprite_info palette=79, tiles=191, animation=192, field_0_29=1 @ 219
	sprite_info palette=73, tiles=192, animation=193 @ 220
	sprite_info palette=73, tiles=193, animation=194 @ 221
	sprite_info palette=80, tiles=138, animation=137, field_0_29=1 @ 222
	sprite_info palette=80, tiles=194, animation=195 @ 223
	sprite_info palette=81, tiles=195, animation=196 @ 224
	sprite_info palette=81, tiles=196, animation=197 @ 225
	sprite_info palette=18, tiles=197, animation=198 @ 226
	sprite_info palette=82, tiles=198, animation=199, field_0_29=1 @ 227
	sprite_info palette=82, tiles=199, animation=200 @ 228
	sprite_info palette=83, tiles=200, animation=201, field_0_29=1 @ 229
	sprite_info palette=83, tiles=201, animation=202 @ 230
	sprite_info palette=84, tiles=202, animation=203, field_0_29=1 @ 231
	sprite_info palette=85, tiles=203, animation=204, field_0_29=1 @ 232
	sprite_info palette=85, tiles=204, animation=205 @ 233
	sprite_info palette=85, tiles=205, animation=206 @ 234
	sprite_info palette=86, tiles=206, animation=207, field_0_29=1 @ 235
	sprite_info palette=86, tiles=207, animation=208 @ 236
	sprite_info palette=86, tiles=208, animation=209 @ 237
	sprite_info palette=87, tiles=209, animation=210 @ 238
	sprite_info palette=87, tiles=210, animation=211 @ 239
	sprite_info palette=88, tiles=209, animation=210 @ 240
	sprite_info palette=89, tiles=209, animation=210 @ 241
	sprite_info palette=90, tiles=209, animation=210 @ 242
	sprite_info palette=91, tiles=211, animation=212 @ 243
	sprite_info palette=91, tiles=212, animation=213 @ 244
	sprite_info palette=92, tiles=213, animation=214, field_0_29=1 @ 245
	sprite_info palette=92, tiles=214, animation=215 @ 246
	sprite_info palette=92, tiles=215, animation=216 @ 247
	sprite_info palette=92, tiles=216, animation=217 @ 248
	sprite_info palette=93, tiles=217, animation=218 @ 249
	sprite_info palette=94, tiles=218, animation=219 @ 250
	sprite_info palette=95, tiles=219, animation=220 @ 251
	sprite_info palette=95, tiles=220, animation=221 @ 252
	sprite_info palette=96, tiles=219, animation=220 @ 253
	sprite_info palette=97, tiles=221, animation=222 @ 254
	sprite_info palette=98, tiles=222, animation=223 @ 255
	sprite_info palette=99, tiles=223, animation=224 @ 256
	sprite_info palette=100, tiles=224, animation=225, field_0_29=1 @ 257
	sprite_info palette=101, tiles=225, animation=226, field_0_29=1 @ 258
	sprite_info palette=101, tiles=226, animation=227 @ 259
	sprite_info palette=101, tiles=227, animation=228 @ 260
	sprite_info palette=101, tiles=228, animation=229 @ 261
	sprite_info palette=102, tiles=229, animation=230, field_0_29=1 @ 262
	sprite_info palette=103, tiles=229, animation=230, field_0_29=1 @ 263
	sprite_info palette=102, tiles=230, animation=231 @ 264
	sprite_info palette=102, tiles=231, animation=232 @ 265
	sprite_info palette=102, tiles=232, animation=233 @ 266
	sprite_info palette=103, tiles=233, animation=234 @ 267
	sprite_info palette=103, tiles=234, animation=235 @ 268
	sprite_info palette=103, tiles=235, animation=236 @ 269
	sprite_info palette=103, tiles=236, animation=237 @ 270
	sprite_info palette=102, tiles=237, animation=238 @ 271
	sprite_info palette=102, tiles=238, animation=239 @ 272
	sprite_info palette=103, tiles=239, animation=240 @ 273
	sprite_info palette=103, tiles=240, animation=241 @ 274
	sprite_info palette=102, tiles=241, animation=242 @ 275
	sprite_info palette=103, tiles=241, animation=243 @ 276
	sprite_info palette=104, tiles=242, animation=244, field_0_29=1 @ 277
	sprite_info palette=105, tiles=243, animation=244, field_0_29=1 @ 278
	sprite_info palette=106, tiles=244, animation=244, field_0_29=1 @ 279
	sprite_info palette=107, tiles=245, animation=245 @ 280
	sprite_info palette=108, tiles=246, animation=246 @ 281
	sprite_info palette=109, tiles=247, animation=247 @ 282
	sprite_info palette=110, tiles=248, animation=248, field_0_29=1 @ 283
	sprite_info palette=111, tiles=249, animation=249, field_0_29=1 @ 284
	sprite_info palette=112, tiles=249, animation=249, field_0_29=1 @ 285
	sprite_info palette=113, tiles=250, animation=250, field_0_29=1 @ 286
	sprite_info palette=114, tiles=251, animation=251, field_0_29=1 @ 287
	sprite_info palette=115, tiles=252, animation=252, field_0_29=1 @ 288
	sprite_info palette=116, tiles=253, animation=250, field_0_29=1 @ 289
	sprite_info palette=117, tiles=254, animation=250, field_0_29=1 @ 290
	sprite_info palette=118, tiles=255, animation=253, field_0_29=1 @ 291
	sprite_info palette=119, tiles=256, animation=254 @ 292
	sprite_info palette=113, tiles=257, animation=255 @ 293
	sprite_info palette=120, tiles=258, animation=256, field_0_29=1 @ 294
	sprite_info palette=121, tiles=97, animation=99, field_0_29=1 @ 295
	sprite_info palette=122, tiles=259, animation=257, field_0_29=1 @ 296
	sprite_info palette=122, tiles=260, animation=258 @ 297
	sprite_info palette=123, tiles=261, animation=259, field_0_29=1 @ 298
	sprite_info palette=124, tiles=262, animation=260, field_0_29=1 @ 299
	sprite_info palette=125, tiles=263, animation=261, field_0_29=1 @ 300
	sprite_info palette=126, tiles=264, animation=262, field_0_29=1 @ 301
	sprite_info palette=126, tiles=265, animation=263 @ 302
	sprite_info palette=126, tiles=266, animation=264 @ 303
	sprite_info palette=127, tiles=267, animation=265 @ 304
	sprite_info palette=128, tiles=268, animation=266 @ 305
	sprite_info palette=129, tiles=269, animation=267 @ 306
	sprite_info palette=130, tiles=270, animation=268 @ 307
	sprite_info palette=131, tiles=271, animation=269 @ 308
	sprite_info palette=132, tiles=272, animation=270 @ 309
	sprite_info palette=133, tiles=273, animation=271 @ 310
	sprite_info palette=134, tiles=274, animation=272 @ 311
	sprite_info palette=135, tiles=275, animation=273 @ 312
	sprite_info palette=136, tiles=276, animation=274 @ 313
	sprite_info palette=137, tiles=277, animation=275 @ 314
	sprite_info palette=131, tiles=278, animation=276 @ 315
	sprite_info palette=132, tiles=279, animation=277 @ 316
	sprite_info palette=133, tiles=280, animation=278 @ 317
	sprite_info palette=134, tiles=281, animation=279 @ 318
	sprite_info palette=135, tiles=282, animation=280 @ 319
	sprite_info palette=136, tiles=283, animation=281 @ 320
	sprite_info palette=137, tiles=284, animation=282 @ 321
	sprite_info palette=138, tiles=285, animation=283 @ 322
	sprite_info palette=139, tiles=286, animation=284, field_0_29=1 @ 323
	sprite_info palette=25, tiles=287, animation=285 @ 324
	sprite_info palette=4, tiles=288, animation=286 @ 325
	sprite_info palette=4, tiles=288, animation=287 @ 326
	sprite_info palette=4, tiles=288, animation=288 @ 327
	sprite_info palette=102, tiles=289, animation=289 @ 328
	sprite_info palette=103, tiles=289, animation=289 @ 329
	sprite_info palette=12, tiles=290, animation=290 @ 330
	sprite_info palette=6, tiles=291, animation=291 @ 331
	sprite_info palette=23, tiles=292, animation=292 @ 332
	sprite_info palette=73, tiles=293, animation=293 @ 333
	sprite_info palette=74, tiles=293, animation=293 @ 334
	sprite_info palette=75, tiles=293, animation=293 @ 335
	sprite_info palette=76, tiles=293, animation=293 @ 336
	sprite_info palette=77, tiles=293, animation=293 @ 337
	sprite_info palette=78, tiles=293, animation=293 @ 338
	sprite_info palette=79, tiles=293, animation=293 @ 339
	sprite_info palette=140, tiles=294, animation=294 @ 340
	sprite_info palette=141, tiles=295, animation=295 @ 341
	sprite_info palette=25, tiles=296, animation=296 @ 342
	sprite_info palette=30, tiles=297, animation=297 @ 343
	sprite_info palette=142, tiles=298, animation=298 @ 344
	sprite_info palette=143, tiles=299, animation=299 @ 345
	sprite_info palette=144, tiles=300, animation=300 @ 346
	sprite_info palette=145, tiles=301, animation=301, field_0_29=1 @ 347
	sprite_info palette=144, tiles=302, animation=302 @ 348
	sprite_info palette=146, tiles=303, animation=303 @ 349
	sprite_info palette=147, tiles=304, animation=304 @ 350
	sprite_info palette=147, tiles=305, animation=305 @ 351
	sprite_info palette=147, tiles=306, animation=306 @ 352
	sprite_info palette=147, tiles=307, animation=307 @ 353
	sprite_info palette=148, tiles=308, animation=308 @ 354
	sprite_info palette=149, tiles=309, animation=309 @ 355
	sprite_info palette=146, tiles=310, animation=310 @ 356
	sprite_info palette=146, tiles=311, animation=311 @ 357
	sprite_info palette=146, tiles=310, animation=310 @ 358
	sprite_info palette=146, tiles=311, animation=311 @ 359
	sprite_info palette=146, tiles=312, animation=312 @ 360
	sprite_info palette=146, tiles=313, animation=313 @ 361
	sprite_info palette=146, tiles=314, animation=314 @ 362
	sprite_info palette=146, tiles=315, animation=315, field_0_29=1 @ 363
	sprite_info palette=146, tiles=316, animation=316 @ 364
	sprite_info palette=150, tiles=317, animation=317 @ 365
	sprite_info palette=151, tiles=318, animation=318 @ 366
	sprite_info palette=152, tiles=319, animation=319 @ 367

	.global dSpriteBank2Animations
dSpriteBank2Animations: @ 083CD1EC
	.4byte dSpriteBank2Animation0 + 0x224
	.4byte dSpriteBank2Animation1 + 0xe9
	.4byte dSpriteBank2Animation2 + 0x81
	.4byte dSpriteBank2Animation3 + 0xf4
	.4byte dSpriteBank2Animation4 + 0xcd
	.4byte dSpriteBank2Animation5 + 0x6d
	.4byte dSpriteBank2Animation6 + 0x154
	.4byte dSpriteBank2Animation7 + 0x6c8
	.4byte dSpriteBank2Animation8 + 0x5bb
	.4byte dSpriteBank2Animation9 + 0x147
	.4byte dSpriteBank2Animation10 + 0x5c
	.4byte dSpriteBank2Animation11 + 0x99
	.4byte dSpriteBank2Animation12 + 0x71
	.4byte dSpriteBank2Animation13 + 0x50
	.4byte dSpriteBank2Animation14 + 0x67
	.4byte dSpriteBank2Animation15 + 0xe0
	.4byte dSpriteBank2Animation16 + 0x11f
	.4byte dSpriteBank2Animation17 + 0x19f
	.4byte dSpriteBank2Animation18 + 0x32a
	.4byte dSpriteBank2Animation19 + 0x258
	.4byte dSpriteBank2Animation20 + 0x130
	.4byte dSpriteBank2Animation21 + 0x20b
	.4byte dSpriteBank2Animation22 + 0x2d9
	.4byte dSpriteBank2Animation23 + 0x1f3
	.4byte dSpriteBank2Animation24 + 0x41
	.4byte dSpriteBank2Animation25 + 0x41
	.4byte dSpriteBank2Animation26 + 0x41
	.4byte dSpriteBank2Animation27 + 0x69
	.4byte dSpriteBank2Animation28 + 0x166
	.4byte dSpriteBank2Animation29 + 0x16a
	.4byte dSpriteBank2Animation30 + 0x1d
	.4byte dSpriteBank2Animation31 + 0x1be
	.4byte dSpriteBank2Animation32 + 0x8d
	.4byte dSpriteBank2Animation33 + 0xc70
	.4byte dSpriteBank2Animation34 + 0x1d
	.4byte dSpriteBank2Animation35 + 0xad
	.4byte dSpriteBank2Animation36 + 0x2c0
	.4byte dSpriteBank2Animation37 + 0x43
	.4byte dSpriteBank2Animation38 + 0x183
	.4byte dSpriteBank2Animation39 + 0x1b9
	.4byte dSpriteBank2Animation40 + 0x155
	.4byte dSpriteBank2Animation41 + 0x61
	.4byte dSpriteBank2Animation42 + 0xc4
	.4byte dSpriteBank2Animation43 + 0x79
	.4byte dSpriteBank2Animation44 + 0x61
	.4byte dSpriteBank2Animation45 + 0x19b
	.4byte dSpriteBank2Animation46 + 0x67
	.4byte dSpriteBank2Animation47 + 0x52b
	.4byte dSpriteBank2Animation48 + 0x1b0
	.4byte dSpriteBank2Animation49 + 0xa3
	.4byte dSpriteBank2Animation50 + 0x10f
	.4byte dSpriteBank2Animation51 + 0x1d9
	.4byte dSpriteBank2Animation52 + 0x81
	.4byte dSpriteBank2Animation53 + 0x34c
	.4byte dSpriteBank2Animation54 + 0x160
	.4byte dSpriteBank2Animation55 + 0x354
	.4byte dSpriteBank2Animation56 + 0x25f
	.4byte dSpriteBank2Animation57 + 0x6c
	.4byte dSpriteBank2Animation58 + 0x19
	.4byte dSpriteBank2Animation59 + 0x1a7
	.4byte dSpriteBank2Animation60 + 0x5d
	.4byte dSpriteBank2Animation61 + 0xc1
	.4byte dSpriteBank2Animation62 + 0x31
	.4byte dSpriteBank2Animation63 + 0x55
	.4byte dSpriteBank2Animation64 + 0xd4
	.4byte dSpriteBank2Animation65 + 0x125
	.4byte dSpriteBank2Animation66 + 0xf2
	.4byte dSpriteBank2Animation67 + 0x2b7
	.4byte dSpriteBank2Animation68 + 0x2f6
	.4byte dSpriteBank2Animation69 + 0x2c0
	.4byte dSpriteBank2Animation70 + 0x378
	.4byte dSpriteBank2Animation71 + 0x123
	.4byte dSpriteBank2Animation72 + 0xc7
	.4byte dSpriteBank2Animation73 + 0xb1
	.4byte dSpriteBank2Animation74 + 0x25
	.4byte dSpriteBank2Animation75 + 0x71
	.4byte dSpriteBank2Animation76 + 0x81
	.4byte dSpriteBank2Animation77 + 0x11
	.4byte dSpriteBank2Animation78 + 0x8d
	.4byte dSpriteBank2Animation79 + 0x3e
	.4byte dSpriteBank2Animation80 + 0xac
	.4byte dSpriteBank2Animation81 + 0x14b
	.4byte dSpriteBank2Animation82 + 0x15
	.4byte dSpriteBank2Animation83 + 0x1ec
	.4byte dSpriteBank2Animation84 + 0x2b
	.4byte dSpriteBank2Animation85 + 0xd1
	.4byte dSpriteBank2Animation86 + 0x1c9
	.4byte dSpriteBank2Animation87 + 0xee
	.4byte dSpriteBank2Animation88 + 0x43
	.4byte dSpriteBank2Animation89 + 0x13f
	.4byte dSpriteBank2Animation90 + 0x77
	.4byte dSpriteBank2Animation91 + 0x43
	.4byte dSpriteBank2Animation92 + 0x12c
	.4byte dSpriteBank2Animation93 + 0x43
	.4byte dSpriteBank2Animation94 + 0x6e
	.4byte dSpriteBank2Animation95 + 0xd5
	.4byte dSpriteBank2Animation96 + 0x45
	.4byte dSpriteBank2Animation97 + 0x187
	.4byte dSpriteBank2Animation98 + 0x21f
	.4byte dSpriteBank2Animation99 + 0xf7
	.4byte dSpriteBank2Animation100 + 0x207
	.4byte dSpriteBank2Animation101 + 0x14c
	.4byte dSpriteBank2Animation102 + 0x11
	.4byte dSpriteBank2Animation103 + 0x8b
	.4byte dSpriteBank2Animation104 + 0xd6
	.4byte dSpriteBank2Animation105 + 0xd0
	.4byte dSpriteBank2Animation106 + 0x147
	.4byte dSpriteBank2Animation107 + 0x2c
	.4byte dSpriteBank2Animation108 + 0x1ed
	.4byte dSpriteBank2Animation109 + 0x13a
	.4byte dSpriteBank2Animation110 + 0x41
	.4byte dSpriteBank2Animation111 + 0x49
	.4byte dSpriteBank2Animation112 + 0x73
	.4byte dSpriteBank2Animation113 + 0x31
	.4byte dSpriteBank2Animation114 + 0xf7
	.4byte dSpriteBank2Animation115 + 0x11b
	.4byte dSpriteBank2Animation116 + 0x133
	.4byte dSpriteBank2Animation117 + 0x4c
	.4byte dSpriteBank2Animation118 + 0xc1
	.4byte dSpriteBank2Animation119 + 0x19
	.4byte dSpriteBank2Animation120 + 0xcc
	.4byte dSpriteBank2Animation121 + 0xc1
	.4byte dSpriteBank2Animation122 + 0x31
	.4byte dSpriteBank2Animation123 + 0xd5
	.4byte dSpriteBank2Animation124 + 0x15a
	.4byte dSpriteBank2Animation125 + 0x19
	.4byte dSpriteBank2Animation126 + 0x29
	.4byte dSpriteBank2Animation127 + 0x18
	.4byte dSpriteBank2Animation128 + 0x29
	.4byte dSpriteBank2Animation129 + 0x10f
	.4byte dSpriteBank2Animation130 + 0xa7
	.4byte dSpriteBank2Animation131 + 0xd9
	.4byte dSpriteBank2Animation132 + 0x49
	.4byte dSpriteBank2Animation133 + 0x49
	.4byte dSpriteBank2Animation134 + 0x1f3
	.4byte dSpriteBank2Animation135 + 0x20b
	.4byte dSpriteBank2Animation136 + 0x376
	.4byte dSpriteBank2Animation137 + 0xf7
	.4byte dSpriteBank2Animation138 + 0xf7
	.4byte dSpriteBank2Animation139 + 0x69
	.4byte dSpriteBank2Animation140 + 0xf
	.4byte dSpriteBank2Animation141 + 0x1d
	.4byte dSpriteBank2Animation142 + 0x1d
	.4byte dSpriteBank2Animation143 + 0x31
	.4byte dSpriteBank2Animation144 + 0x2d
	.4byte dSpriteBank2Animation145 + 0x2b
	.4byte dSpriteBank2Animation146 + 0x2b
	.4byte dSpriteBank2Animation147 + 0x2b
	.4byte dSpriteBank2Animation148 + 0xc1
	.4byte dSpriteBank2Animation149 + 0x12b
	.4byte dSpriteBank2Animation150 + 0x10f
	.4byte dSpriteBank2Animation151 + 0xb5
	.4byte dSpriteBank2Animation152 + 0x21
	.4byte dSpriteBank2Animation153 + 0x21
	.4byte dSpriteBank2Animation154 + 0x14b
	.4byte dSpriteBank2Animation155 + 0x29f
	.4byte dSpriteBank2Animation156 + 0xff
	.4byte dSpriteBank2Animation157 + 0x22
	.4byte dSpriteBank2Animation158 + 0x147
	.4byte dSpriteBank2Animation159 + 0xcd
	.4byte dSpriteBank2Animation160 + 0x3d
	.4byte dSpriteBank2Animation161 + 0x3d
	.4byte dSpriteBank2Animation162 + 0xad
	.4byte dSpriteBank2Animation163 + 0x29
	.4byte dSpriteBank2Animation164 + 0x3c
	.4byte dSpriteBank2Animation165 + 0x1d
	.4byte dSpriteBank2Animation166 + 0x22
	.4byte dSpriteBank2Animation167 + 0x22
	.4byte dSpriteBank2Animation168 + 0xa9
	.4byte dSpriteBank2Animation169 + 0xa4
	.4byte dSpriteBank2Animation170 + 0x111
	.4byte dSpriteBank2Animation171 + 0x3c
	.4byte dSpriteBank2Animation172 + 0x29
	.4byte dSpriteBank2Animation173 + 0x17f
	.4byte dSpriteBank2Animation174 + 0x319
	.4byte dSpriteBank2Animation175 + 0x45
	.4byte dSpriteBank2Animation176 + 0x90
	.4byte dSpriteBank2Animation177 + 0x188
	.4byte dSpriteBank2Animation178 + 0x1c9
	.4byte dSpriteBank2Animation179 + 0x122
	.4byte dSpriteBank2Animation180 + 0x170
	.4byte dSpriteBank2Animation181 + 0x19f
	.4byte dSpriteBank2Animation182 + 0xa4
	.4byte dSpriteBank2Animation183 + 0x10f
	.4byte dSpriteBank2Animation184 + 0x1dd
	.4byte dSpriteBank2Animation185 + 0x1e0
	.4byte dSpriteBank2Animation186 + 0x12d
	.4byte dSpriteBank2Animation187 + 0x7f
	.4byte dSpriteBank2Animation188 + 0x151
	.4byte dSpriteBank2Animation189 + 0x6d
	.4byte dSpriteBank2Animation190 + 0x49
	.4byte dSpriteBank2Animation191 + 0x91
	.4byte dSpriteBank2Animation192 + 0x11f
	.4byte dSpriteBank2Animation193 + 0x6a
	.4byte dSpriteBank2Animation194 + 0x1d5
	.4byte dSpriteBank2Animation195 + 0xa4
	.4byte dSpriteBank2Animation196 + 0x3ed
	.4byte dSpriteBank2Animation197 + 0x319
	.4byte dSpriteBank2Animation198 + 0x110
	.4byte dSpriteBank2Animation199 + 0x112
	.4byte dSpriteBank2Animation200 + 0x4cb
	.4byte dSpriteBank2Animation201 + 0xf1
	.4byte dSpriteBank2Animation202 + 0x17
	.4byte dSpriteBank2Animation203 + 0x61
	.4byte dSpriteBank2Animation204 + 0x16f
	.4byte dSpriteBank2Animation205 + 0xfe
	.4byte dSpriteBank2Animation206 + 0xf
	.4byte dSpriteBank2Animation207 + 0x16f
	.4byte dSpriteBank2Animation208 + 0x1b2
	.4byte dSpriteBank2Animation209 + 0xf
	.4byte dSpriteBank2Animation210 + 0x1a3
	.4byte dSpriteBank2Animation211 + 0x1ac
	.4byte dSpriteBank2Animation212 + 0x22d
	.4byte dSpriteBank2Animation213 + 0x151
	.4byte dSpriteBank2Animation214 + 0x1ba
	.4byte dSpriteBank2Animation215 + 0x195
	.4byte dSpriteBank2Animation216 + 0x11d
	.4byte dSpriteBank2Animation217 + 0x4e
	.4byte dSpriteBank2Animation218 + 0xad
	.4byte dSpriteBank2Animation219 + 0x509
	.4byte dSpriteBank2Animation220 + 0x106
	.4byte dSpriteBank2Animation221 + 0xd1
	.4byte dSpriteBank2Animation222 + 0x514
	.4byte dSpriteBank2Animation223 + 0x72a
	.4byte dSpriteBank2Animation224 + 0x294
	.4byte dSpriteBank2Animation225 + 0xf7
	.4byte dSpriteBank2Animation226 + 0x17e
	.4byte dSpriteBank2Animation227 + 0x93
	.4byte dSpriteBank2Animation228 + 0x5c
	.4byte dSpriteBank2Animation229 + 0x1b5
	.4byte dSpriteBank2Animation230 + 0x16f
	.4byte dSpriteBank2Animation231 + 0x71
	.4byte dSpriteBank2Animation232 + 0x97
	.4byte dSpriteBank2Animation233 + 0x79
	.4byte dSpriteBank2Animation234 + 0xc0
	.4byte dSpriteBank2Animation235 + 0x3d
	.4byte dSpriteBank2Animation236 + 0x73
	.4byte dSpriteBank2Animation237 + 0xad
	.4byte dSpriteBank2Animation238 + 0xbc
	.4byte dSpriteBank2Animation239 + 0x52
	.4byte dSpriteBank2Animation240 + 0xc9
	.4byte dSpriteBank2Animation241 + 0x90
	.4byte dSpriteBank2Animation242 + 0x51
	.4byte dSpriteBank2Animation243 + 0x51
	.4byte dSpriteBank2Animation244 + 0x14e
	.4byte dSpriteBank2Animation245 + 0x2f2
	.4byte dSpriteBank2Animation246 + 0x67
	.4byte dSpriteBank2Animation247 + 0xae
	.4byte dSpriteBank2Animation248 + 0x16f
	.4byte dSpriteBank2Animation249 + 0x24d
	.4byte dSpriteBank2Animation250 + 0xf7
	.4byte dSpriteBank2Animation251 + 0xf7
	.4byte dSpriteBank2Animation252 + 0xf7
	.4byte dSpriteBank2Animation253 + 0xf7
	.4byte dSpriteBank2Animation254 + 0x22
	.4byte dSpriteBank2Animation255 + 0x34
	.4byte dSpriteBank2Animation256 + 0xf7
	.4byte dSpriteBank2Animation257 + 0x1c1
	.4byte dSpriteBank2Animation258 + 0x10d
	.4byte dSpriteBank2Animation259 + 0x9d
	.4byte dSpriteBank2Animation260 + 0x9d
	.4byte dSpriteBank2Animation261 + 0xb5
	.4byte dSpriteBank2Animation262 + 0x6a
	.4byte dSpriteBank2Animation263 + 0x131
	.4byte dSpriteBank2Animation264 + 0x8f
	.4byte dSpriteBank2Animation265 + 0x3f6
	.4byte dSpriteBank2Animation266 + 0x3a
	.4byte dSpriteBank2Animation267 + 0xa9
	.4byte dSpriteBank2Animation268 + 0x6a
	.4byte dSpriteBank2Animation269 + 0x23b
	.4byte dSpriteBank2Animation270 + 0xa6
	.4byte dSpriteBank2Animation271 + 0x317
	.4byte dSpriteBank2Animation272 + 0x153
	.4byte dSpriteBank2Animation273 + 0x78
	.4byte dSpriteBank2Animation274 + 0x52f
	.4byte dSpriteBank2Animation275 + 0x1d0
	.4byte dSpriteBank2Animation276 + 0x63
	.4byte dSpriteBank2Animation277 + 0x88
	.4byte dSpriteBank2Animation278 + 0x71
	.4byte dSpriteBank2Animation279 + 0xa2
	.4byte dSpriteBank2Animation280 + 0x71
	.4byte dSpriteBank2Animation281 + 0x65
	.4byte dSpriteBank2Animation282 + 0x59
	.4byte dSpriteBank2Animation283 + 0x202
	.4byte dSpriteBank2Animation284 + 0x91
	.4byte dSpriteBank2Animation285 + 0xf
	.4byte dSpriteBank2Animation286 + 0xb3
	.4byte dSpriteBank2Animation287 + 0xb4
	.4byte dSpriteBank2Animation288 + 0x11
	.4byte dSpriteBank2Animation289 + 0x22
	.4byte dSpriteBank2Animation290 + 0x11f
	.4byte dSpriteBank2Animation291 + 0x98
	.4byte dSpriteBank2Animation292 + 0x25
	.4byte dSpriteBank2Animation293 + 0x17
	.4byte dSpriteBank2Animation294 + 0x31
	.4byte dSpriteBank2Animation295 + 0xc1
	.4byte dSpriteBank2Animation296 + 0x40
	.4byte dSpriteBank2Animation297 + 0x31
	.4byte dSpriteBank2Animation298 + 0x2d8
	.4byte dSpriteBank2Animation299 + 0x128
	.4byte dSpriteBank2Animation300 + 0x343
	.4byte dSpriteBank2Animation301 + 0x1aa
	.4byte dSpriteBank2Animation302 + 0x1c2
	.4byte dSpriteBank2Animation303 + 0x192
	.4byte dSpriteBank2Animation304 + 0x1c4
	.4byte dSpriteBank2Animation305 + 0x41d
	.4byte dSpriteBank2Animation306 + 0x43d
	.4byte dSpriteBank2Animation307 + 0x65
	.4byte dSpriteBank2Animation308 + 0x477
	.4byte dSpriteBank2Animation309 + 0x227
	.4byte dSpriteBank2Animation310 + 0xc
	.4byte dSpriteBank2Animation311 + 0xc
	.4byte dSpriteBank2Animation312 + 0xea
	.4byte dSpriteBank2Animation313 + 0x2f9
	.4byte dSpriteBank2Animation314 + 0xb5
	.4byte dSpriteBank2Animation315 + 0x2d8
	.4byte dSpriteBank2Animation316 + 0x189
	.4byte dSpriteBank2Animation317 + 0x13b
	.4byte dSpriteBank2Animation318 + 0x19
	.4byte dSpriteBank2Animation319 + 0xf4

dSpriteBank2Palette0: @ 083CD6EC
	.incbin "assets/sprites/bank2/palettes/0.gbapal"
dSpriteBank2GameBoyPlayerPalette0: @ 083CD70C
	.incbin "assets/sprites/bank2/palettes/0_gbp.gbapal"
dSpriteBank2Palette1: @ 083CD72C
	.incbin "assets/sprites/bank2/palettes/1.gbapal"
dSpriteBank2GameBoyPlayerPalette1: @ 083CD74C
	.incbin "assets/sprites/bank2/palettes/1_gbp.gbapal"
dSpriteBank2Palette2: @ 083CD76C
	.incbin "assets/sprites/bank2/palettes/2.gbapal"
dSpriteBank2GameBoyPlayerPalette2: @ 083CD78C
	.incbin "assets/sprites/bank2/palettes/2_gbp.gbapal"
dSpriteBank2Palette3: @ 083CD7AC
	.incbin "assets/sprites/bank2/palettes/3.gbapal"
dSpriteBank2GameBoyPlayerPalette3: @ 083CD7CC
	.incbin "assets/sprites/bank2/palettes/3_gbp.gbapal"
dSpriteBank2Palette4: @ 083CD7EC
	.incbin "assets/sprites/bank2/palettes/4.gbapal"
dSpriteBank2GameBoyPlayerPalette4: @ 083CD80C
	.incbin "assets/sprites/bank2/palettes/4_gbp.gbapal"
dSpriteBank2Palette5: @ 083CD82C
	.incbin "assets/sprites/bank2/palettes/5.gbapal"
dSpriteBank2GameBoyPlayerPalette5: @ 083CD86C
	.incbin "assets/sprites/bank2/palettes/5_gbp.gbapal"
dSpriteBank2Palette6: @ 083CD8AC
	.incbin "assets/sprites/bank2/palettes/6.gbapal"
dSpriteBank2GameBoyPlayerPalette6: @ 083CD8CC
	.incbin "assets/sprites/bank2/palettes/6_gbp.gbapal"
dSpriteBank2Palette7: @ 083CD8EC
	.incbin "assets/sprites/bank2/palettes/7.gbapal"
dSpriteBank2GameBoyPlayerPalette7: @ 083CD90C
	.incbin "assets/sprites/bank2/palettes/7_gbp.gbapal"
dSpriteBank2Palette8: @ 083CD92C
	.incbin "assets/sprites/bank2/palettes/8.gbapal"
dSpriteBank2GameBoyPlayerPalette8: @ 083CD94C
	.incbin "assets/sprites/bank2/palettes/8_gbp.gbapal"
dSpriteBank2Palette9: @ 083CD96C
	.incbin "assets/sprites/bank2/palettes/9.gbapal"
dSpriteBank2GameBoyPlayerPalette9: @ 083CD98C
	.incbin "assets/sprites/bank2/palettes/9_gbp.gbapal"
dSpriteBank2Palette10: @ 083CD9AC
	.incbin "assets/sprites/bank2/palettes/10.gbapal"
dSpriteBank2GameBoyPlayerPalette10: @ 083CD9CC
	.incbin "assets/sprites/bank2/palettes/10_gbp.gbapal"
dSpriteBank2Palette11: @ 083CD9EC
	.incbin "assets/sprites/bank2/palettes/11.gbapal"
dSpriteBank2GameBoyPlayerPalette11: @ 083CDA0C
	.incbin "assets/sprites/bank2/palettes/11_gbp.gbapal"
dSpriteBank2Palette12: @ 083CDA2C
	.incbin "assets/sprites/bank2/palettes/12.gbapal"
dSpriteBank2GameBoyPlayerPalette12: @ 083CDA4C
	.incbin "assets/sprites/bank2/palettes/12_gbp.gbapal"
dSpriteBank2Palette13: @ 083CDA6C
	.incbin "assets/sprites/bank2/palettes/13.gbapal"
dSpriteBank2GameBoyPlayerPalette13: @ 083CDA8C
	.incbin "assets/sprites/bank2/palettes/13_gbp.gbapal"
dSpriteBank2Palette14: @ 083CDAAC
	.incbin "assets/sprites/bank2/palettes/14.gbapal"
dSpriteBank2GameBoyPlayerPalette14: @ 083CDACC
	.incbin "assets/sprites/bank2/palettes/14_gbp.gbapal"
dSpriteBank2Palette15: @ 083CDAEC
	.incbin "assets/sprites/bank2/palettes/15.gbapal"
dSpriteBank2GameBoyPlayerPalette15: @ 083CDB0C
	.incbin "assets/sprites/bank2/palettes/15_gbp.gbapal"
dSpriteBank2Palette16: @ 083CDB2C
	.incbin "assets/sprites/bank2/palettes/16.gbapal"
dSpriteBank2GameBoyPlayerPalette16: @ 083CDB4C
	.incbin "assets/sprites/bank2/palettes/16_gbp.gbapal"
dSpriteBank2Palette17: @ 083CDB6C
	.incbin "assets/sprites/bank2/palettes/17.gbapal"
dSpriteBank2GameBoyPlayerPalette17: @ 083CDB8C
	.incbin "assets/sprites/bank2/palettes/17_gbp.gbapal"
dSpriteBank2Palette18: @ 083CDBAC
	.incbin "assets/sprites/bank2/palettes/18.gbapal"
dSpriteBank2GameBoyPlayerPalette18: @ 083CDBCC
	.incbin "assets/sprites/bank2/palettes/18_gbp.gbapal"
dSpriteBank2Palette19: @ 083CDBEC
	.incbin "assets/sprites/bank2/palettes/19.gbapal"
dSpriteBank2GameBoyPlayerPalette19: @ 083CDC0C
	.incbin "assets/sprites/bank2/palettes/19_gbp.gbapal"
dSpriteBank2Palette20: @ 083CDC2C
	.incbin "assets/sprites/bank2/palettes/20.gbapal"
dSpriteBank2GameBoyPlayerPalette20: @ 083CDC4C
	.incbin "assets/sprites/bank2/palettes/20_gbp.gbapal"
dSpriteBank2Palette21: @ 083CDC6C
	.incbin "assets/sprites/bank2/palettes/21.gbapal"
dSpriteBank2GameBoyPlayerPalette21: @ 083CDCEC
	.incbin "assets/sprites/bank2/palettes/21_gbp.gbapal"
dSpriteBank2Palette22: @ 083CDD6C
	.incbin "assets/sprites/bank2/palettes/22.gbapal"
dSpriteBank2GameBoyPlayerPalette22: @ 083CDD8C
	.incbin "assets/sprites/bank2/palettes/22_gbp.gbapal"
dSpriteBank2Palette23: @ 083CDDAC
	.incbin "assets/sprites/bank2/palettes/23.gbapal"
dSpriteBank2GameBoyPlayerPalette23: @ 083CDDCC
	.incbin "assets/sprites/bank2/palettes/23_gbp.gbapal"
dSpriteBank2Palette24: @ 083CDDEC
	.incbin "assets/sprites/bank2/palettes/24.gbapal"
dSpriteBank2GameBoyPlayerPalette24: @ 083CDE0C
	.incbin "assets/sprites/bank2/palettes/24_gbp.gbapal"
dSpriteBank2Palette25: @ 083CDE2C
	.incbin "assets/sprites/bank2/palettes/25.gbapal"
dSpriteBank2GameBoyPlayerPalette25: @ 083CDE4C
	.incbin "assets/sprites/bank2/palettes/25_gbp.gbapal"
dSpriteBank2Palette26: @ 083CDE6C
	.incbin "assets/sprites/bank2/palettes/26.gbapal"
dSpriteBank2GameBoyPlayerPalette26: @ 083CDE8C
	.incbin "assets/sprites/bank2/palettes/26_gbp.gbapal"
dSpriteBank2Palette27: @ 083CDEAC
	.incbin "assets/sprites/bank2/palettes/27.gbapal"
dSpriteBank2GameBoyPlayerPalette27: @ 083CDECC
	.incbin "assets/sprites/bank2/palettes/27_gbp.gbapal"
dSpriteBank2Palette28: @ 083CDEEC
	.incbin "assets/sprites/bank2/palettes/28.gbapal"
dSpriteBank2GameBoyPlayerPalette28: @ 083CDF0C
	.incbin "assets/sprites/bank2/palettes/28_gbp.gbapal"
dSpriteBank2Palette29: @ 083CDF2C
	.incbin "assets/sprites/bank2/palettes/29.gbapal"
dSpriteBank2GameBoyPlayerPalette29: @ 083CDF4C
	.incbin "assets/sprites/bank2/palettes/29_gbp.gbapal"
dSpriteBank2Palette30: @ 083CDF6C
	.incbin "assets/sprites/bank2/palettes/30.gbapal"
dSpriteBank2GameBoyPlayerPalette30: @ 083CDF8C
	.incbin "assets/sprites/bank2/palettes/30_gbp.gbapal"
dSpriteBank2Palette31: @ 083CDFAC
	.incbin "assets/sprites/bank2/palettes/31.gbapal"
dSpriteBank2GameBoyPlayerPalette31: @ 083CDFCC
	.incbin "assets/sprites/bank2/palettes/31_gbp.gbapal"
dSpriteBank2Palette32: @ 083CDFEC
	.incbin "assets/sprites/bank2/palettes/32.gbapal"
dSpriteBank2GameBoyPlayerPalette32: @ 083CE00C
	.incbin "assets/sprites/bank2/palettes/32_gbp.gbapal"
dSpriteBank2Palette33: @ 083CE02C
	.incbin "assets/sprites/bank2/palettes/33.gbapal"
dSpriteBank2GameBoyPlayerPalette33: @ 083CE06C
	.incbin "assets/sprites/bank2/palettes/33_gbp.gbapal"
dSpriteBank2Palette34: @ 083CE0AC
	.incbin "assets/sprites/bank2/palettes/34.gbapal"
dSpriteBank2GameBoyPlayerPalette34: @ 083CE0CC
	.incbin "assets/sprites/bank2/palettes/34_gbp.gbapal"
dSpriteBank2Palette35: @ 083CE0EC
	.incbin "assets/sprites/bank2/palettes/35.gbapal"
dSpriteBank2GameBoyPlayerPalette35: @ 083CE10C
	.incbin "assets/sprites/bank2/palettes/35_gbp.gbapal"
dSpriteBank2Palette36: @ 083CE12C
	.incbin "assets/sprites/bank2/palettes/36.gbapal"
dSpriteBank2GameBoyPlayerPalette36: @ 083CE14C
	.incbin "assets/sprites/bank2/palettes/36_gbp.gbapal"
dSpriteBank2Palette37: @ 083CE16C
	.incbin "assets/sprites/bank2/palettes/37.gbapal"
dSpriteBank2GameBoyPlayerPalette37: @ 083CE18C
	.incbin "assets/sprites/bank2/palettes/37_gbp.gbapal"
dSpriteBank2Palette38: @ 083CE1AC
	.incbin "assets/sprites/bank2/palettes/38.gbapal"
dSpriteBank2GameBoyPlayerPalette38: @ 083CE1CC
	.incbin "assets/sprites/bank2/palettes/38_gbp.gbapal"
dSpriteBank2Palette39: @ 083CE1EC
	.incbin "assets/sprites/bank2/palettes/39.gbapal"
dSpriteBank2GameBoyPlayerPalette39: @ 083CE20C
	.incbin "assets/sprites/bank2/palettes/39_gbp.gbapal"
dSpriteBank2Palette40: @ 083CE22C
	.incbin "assets/sprites/bank2/palettes/40.gbapal"
dSpriteBank2GameBoyPlayerPalette40: @ 083CE24C
	.incbin "assets/sprites/bank2/palettes/40_gbp.gbapal"
dSpriteBank2Palette41: @ 083CE26C
	.incbin "assets/sprites/bank2/palettes/41.gbapal"
dSpriteBank2GameBoyPlayerPalette41: @ 083CE28C
	.incbin "assets/sprites/bank2/palettes/41_gbp.gbapal"
dSpriteBank2Palette42: @ 083CE2AC
	.incbin "assets/sprites/bank2/palettes/42.gbapal"
dSpriteBank2GameBoyPlayerPalette42: @ 083CE2CC
	.incbin "assets/sprites/bank2/palettes/42_gbp.gbapal"
dSpriteBank2Palette43: @ 083CE2EC
	.incbin "assets/sprites/bank2/palettes/43.gbapal"
dSpriteBank2GameBoyPlayerPalette43: @ 083CE30C
	.incbin "assets/sprites/bank2/palettes/43_gbp.gbapal"
dSpriteBank2Palette44: @ 083CE32C
	.incbin "assets/sprites/bank2/palettes/44.gbapal"
dSpriteBank2GameBoyPlayerPalette44: @ 083CE34C
	.incbin "assets/sprites/bank2/palettes/44_gbp.gbapal"
dSpriteBank2Palette45: @ 083CE36C
	.incbin "assets/sprites/bank2/palettes/45.gbapal"
dSpriteBank2GameBoyPlayerPalette45: @ 083CE38C
	.incbin "assets/sprites/bank2/palettes/45_gbp.gbapal"
dSpriteBank2Palette46: @ 083CE3AC
	.incbin "assets/sprites/bank2/palettes/46.gbapal"
dSpriteBank2GameBoyPlayerPalette46: @ 083CE3CC
	.incbin "assets/sprites/bank2/palettes/46_gbp.gbapal"
dSpriteBank2Palette47: @ 083CE3EC
	.incbin "assets/sprites/bank2/palettes/47.gbapal"
dSpriteBank2GameBoyPlayerPalette47: @ 083CE40C
	.incbin "assets/sprites/bank2/palettes/47_gbp.gbapal"
dSpriteBank2Palette48: @ 083CE42C
	.incbin "assets/sprites/bank2/palettes/48.gbapal"
dSpriteBank2GameBoyPlayerPalette48: @ 083CE44C
	.incbin "assets/sprites/bank2/palettes/48_gbp.gbapal"
dSpriteBank2Palette49: @ 083CE46C
	.incbin "assets/sprites/bank2/palettes/49.gbapal"
dSpriteBank2GameBoyPlayerPalette49: @ 083CE48C
	.incbin "assets/sprites/bank2/palettes/49_gbp.gbapal"
dSpriteBank2Palette50: @ 083CE4AC
	.incbin "assets/sprites/bank2/palettes/50.gbapal"
dSpriteBank2GameBoyPlayerPalette50: @ 083CE4CC
	.incbin "assets/sprites/bank2/palettes/50_gbp.gbapal"
dSpriteBank2Palette51: @ 083CE4EC
	.incbin "assets/sprites/bank2/palettes/51.gbapal"
dSpriteBank2GameBoyPlayerPalette51: @ 083CE50C
	.incbin "assets/sprites/bank2/palettes/51_gbp.gbapal"
dSpriteBank2Palette52: @ 083CE52C
	.incbin "assets/sprites/bank2/palettes/52.gbapal"
dSpriteBank2GameBoyPlayerPalette52: @ 083CE54C
	.incbin "assets/sprites/bank2/palettes/52_gbp.gbapal"
dSpriteBank2Palette53: @ 083CE56C
	.incbin "assets/sprites/bank2/palettes/53.gbapal"
dSpriteBank2GameBoyPlayerPalette53: @ 083CE58C
	.incbin "assets/sprites/bank2/palettes/53_gbp.gbapal"
dSpriteBank2Palette54: @ 083CE5AC
	.incbin "assets/sprites/bank2/palettes/54.gbapal"
dSpriteBank2GameBoyPlayerPalette54: @ 083CE5CC
	.incbin "assets/sprites/bank2/palettes/54_gbp.gbapal"
dSpriteBank2Palette55: @ 083CE5EC
	.incbin "assets/sprites/bank2/palettes/55.gbapal"
dSpriteBank2GameBoyPlayerPalette55: @ 083CE60C
	.incbin "assets/sprites/bank2/palettes/55_gbp.gbapal"
dSpriteBank2Palette56: @ 083CE62C
	.incbin "assets/sprites/bank2/palettes/56.gbapal"
dSpriteBank2GameBoyPlayerPalette56: @ 083CE64C
	.incbin "assets/sprites/bank2/palettes/56_gbp.gbapal"
dSpriteBank2Palette57: @ 083CE66C
	.incbin "assets/sprites/bank2/palettes/57.gbapal"
dSpriteBank2GameBoyPlayerPalette57: @ 083CE68C
	.incbin "assets/sprites/bank2/palettes/57_gbp.gbapal"
dSpriteBank2Palette58: @ 083CE6AC
	.incbin "assets/sprites/bank2/palettes/58.gbapal"
dSpriteBank2GameBoyPlayerPalette58: @ 083CE6CC
	.incbin "assets/sprites/bank2/palettes/58_gbp.gbapal"
dSpriteBank2Palette59: @ 083CE6EC
	.incbin "assets/sprites/bank2/palettes/59.gbapal"
dSpriteBank2GameBoyPlayerPalette59: @ 083CE70C
	.incbin "assets/sprites/bank2/palettes/59_gbp.gbapal"
dSpriteBank2Palette60: @ 083CE72C
	.incbin "assets/sprites/bank2/palettes/60.gbapal"
dSpriteBank2GameBoyPlayerPalette60: @ 083CE74C
	.incbin "assets/sprites/bank2/palettes/60_gbp.gbapal"
dSpriteBank2Palette61: @ 083CE76C
	.incbin "assets/sprites/bank2/palettes/61.gbapal"
dSpriteBank2GameBoyPlayerPalette61: @ 083CE78C
	.incbin "assets/sprites/bank2/palettes/61_gbp.gbapal"
dSpriteBank2Palette62: @ 083CE7AC
	.incbin "assets/sprites/bank2/palettes/62.gbapal"
dSpriteBank2GameBoyPlayerPalette62: @ 083CE7CC
	.incbin "assets/sprites/bank2/palettes/62_gbp.gbapal"
dSpriteBank2Palette63: @ 083CE7EC
	.incbin "assets/sprites/bank2/palettes/63.gbapal"
dSpriteBank2GameBoyPlayerPalette63: @ 083CE80C
	.incbin "assets/sprites/bank2/palettes/63_gbp.gbapal"
dSpriteBank2Palette64: @ 083CE82C
	.incbin "assets/sprites/bank2/palettes/64.gbapal"
dSpriteBank2GameBoyPlayerPalette64: @ 083CE84C
	.incbin "assets/sprites/bank2/palettes/64_gbp.gbapal"
dSpriteBank2Palette65: @ 083CE86C
	.incbin "assets/sprites/bank2/palettes/65.gbapal"
dSpriteBank2GameBoyPlayerPalette65: @ 083CE88C
	.incbin "assets/sprites/bank2/palettes/65_gbp.gbapal"
dSpriteBank2Palette66: @ 083CE8AC
	.incbin "assets/sprites/bank2/palettes/66.gbapal"
dSpriteBank2GameBoyPlayerPalette66: @ 083CE8CC
	.incbin "assets/sprites/bank2/palettes/66_gbp.gbapal"
dSpriteBank2Palette67: @ 083CE8EC
	.incbin "assets/sprites/bank2/palettes/67.gbapal"
dSpriteBank2GameBoyPlayerPalette67: @ 083CE90C
	.incbin "assets/sprites/bank2/palettes/67_gbp.gbapal"
dSpriteBank2Palette68: @ 083CE92C
	.incbin "assets/sprites/bank2/palettes/68.gbapal"
dSpriteBank2GameBoyPlayerPalette68: @ 083CE94C
	.incbin "assets/sprites/bank2/palettes/68_gbp.gbapal"
dSpriteBank2Palette69: @ 083CE96C
	.incbin "assets/sprites/bank2/palettes/69.gbapal"
dSpriteBank2GameBoyPlayerPalette69: @ 083CE98C
	.incbin "assets/sprites/bank2/palettes/69_gbp.gbapal"
dSpriteBank2Palette70: @ 083CE9AC
	.incbin "assets/sprites/bank2/palettes/70.gbapal"
dSpriteBank2GameBoyPlayerPalette70: @ 083CE9CC
	.incbin "assets/sprites/bank2/palettes/70_gbp.gbapal"
dSpriteBank2Palette71: @ 083CE9EC
	.incbin "assets/sprites/bank2/palettes/71.gbapal"
dSpriteBank2GameBoyPlayerPalette71: @ 083CEA0C
	.incbin "assets/sprites/bank2/palettes/71_gbp.gbapal"
dSpriteBank2Palette72: @ 083CEA2C
	.incbin "assets/sprites/bank2/palettes/72.gbapal"
dSpriteBank2GameBoyPlayerPalette72: @ 083CEA4C
	.incbin "assets/sprites/bank2/palettes/72_gbp.gbapal"
dSpriteBank2Palette73: @ 083CEA6C
	.incbin "assets/sprites/bank2/palettes/73.gbapal"
dSpriteBank2GameBoyPlayerPalette73: @ 083CEA8C
	.incbin "assets/sprites/bank2/palettes/73_gbp.gbapal"
dSpriteBank2Palette74: @ 083CEAAC
	.incbin "assets/sprites/bank2/palettes/74.gbapal"
dSpriteBank2GameBoyPlayerPalette74: @ 083CEACC
	.incbin "assets/sprites/bank2/palettes/74_gbp.gbapal"
dSpriteBank2Palette75: @ 083CEAEC
	.incbin "assets/sprites/bank2/palettes/75.gbapal"
dSpriteBank2GameBoyPlayerPalette75: @ 083CEB0C
	.incbin "assets/sprites/bank2/palettes/75_gbp.gbapal"
dSpriteBank2Palette76: @ 083CEB2C
	.incbin "assets/sprites/bank2/palettes/76.gbapal"
dSpriteBank2GameBoyPlayerPalette76: @ 083CEB4C
	.incbin "assets/sprites/bank2/palettes/76_gbp.gbapal"
dSpriteBank2Palette77: @ 083CEB6C
	.incbin "assets/sprites/bank2/palettes/77.gbapal"
dSpriteBank2GameBoyPlayerPalette77: @ 083CEB8C
	.incbin "assets/sprites/bank2/palettes/77_gbp.gbapal"
dSpriteBank2Palette78: @ 083CEBAC
	.incbin "assets/sprites/bank2/palettes/78.gbapal"
dSpriteBank2GameBoyPlayerPalette78: @ 083CEBCC
	.incbin "assets/sprites/bank2/palettes/78_gbp.gbapal"
dSpriteBank2Palette79: @ 083CEBEC
	.incbin "assets/sprites/bank2/palettes/79.gbapal"
dSpriteBank2GameBoyPlayerPalette79: @ 083CEC0C
	.incbin "assets/sprites/bank2/palettes/79_gbp.gbapal"
dSpriteBank2Palette80: @ 083CEC2C
	.incbin "assets/sprites/bank2/palettes/80.gbapal"
dSpriteBank2GameBoyPlayerPalette80: @ 083CEC4C
	.incbin "assets/sprites/bank2/palettes/80_gbp.gbapal"
dSpriteBank2Palette81: @ 083CEC6C
	.incbin "assets/sprites/bank2/palettes/81.gbapal"
dSpriteBank2GameBoyPlayerPalette81: @ 083CEC8C
	.incbin "assets/sprites/bank2/palettes/81_gbp.gbapal"
dSpriteBank2Palette82: @ 083CECAC
	.incbin "assets/sprites/bank2/palettes/82.gbapal"
dSpriteBank2GameBoyPlayerPalette82: @ 083CECCC
	.incbin "assets/sprites/bank2/palettes/82_gbp.gbapal"
dSpriteBank2Palette83: @ 083CECEC
	.incbin "assets/sprites/bank2/palettes/83.gbapal"
dSpriteBank2GameBoyPlayerPalette83: @ 083CED0C
	.incbin "assets/sprites/bank2/palettes/83_gbp.gbapal"
dSpriteBank2Palette84: @ 083CED2C
	.incbin "assets/sprites/bank2/palettes/84.gbapal"
dSpriteBank2GameBoyPlayerPalette84: @ 083CED4C
	.incbin "assets/sprites/bank2/palettes/84_gbp.gbapal"
dSpriteBank2Palette85: @ 083CED6C
	.incbin "assets/sprites/bank2/palettes/85.gbapal"
dSpriteBank2GameBoyPlayerPalette85: @ 083CED8C
	.incbin "assets/sprites/bank2/palettes/85_gbp.gbapal"
dSpriteBank2Palette86: @ 083CEDAC
	.incbin "assets/sprites/bank2/palettes/86.gbapal"
dSpriteBank2GameBoyPlayerPalette86: @ 083CEDCC
	.incbin "assets/sprites/bank2/palettes/86_gbp.gbapal"
dSpriteBank2Palette87: @ 083CEDEC
	.incbin "assets/sprites/bank2/palettes/87.gbapal"
dSpriteBank2GameBoyPlayerPalette87: @ 083CEE0C
	.incbin "assets/sprites/bank2/palettes/87_gbp.gbapal"
dSpriteBank2Palette88: @ 083CEE2C
	.incbin "assets/sprites/bank2/palettes/88.gbapal"
dSpriteBank2GameBoyPlayerPalette88: @ 083CEE4C
	.incbin "assets/sprites/bank2/palettes/88_gbp.gbapal"
dSpriteBank2Palette89: @ 083CEE6C
	.incbin "assets/sprites/bank2/palettes/89.gbapal"
dSpriteBank2GameBoyPlayerPalette89: @ 083CEE8C
	.incbin "assets/sprites/bank2/palettes/89_gbp.gbapal"
dSpriteBank2Palette90: @ 083CEEAC
	.incbin "assets/sprites/bank2/palettes/90.gbapal"
dSpriteBank2GameBoyPlayerPalette90: @ 083CEECC
	.incbin "assets/sprites/bank2/palettes/90_gbp.gbapal"
dSpriteBank2Palette91: @ 083CEEEC
	.incbin "assets/sprites/bank2/palettes/91.gbapal"
dSpriteBank2GameBoyPlayerPalette91: @ 083CEF0C
	.incbin "assets/sprites/bank2/palettes/91_gbp.gbapal"
dSpriteBank2Palette92: @ 083CEF2C
	.incbin "assets/sprites/bank2/palettes/92.gbapal"
dSpriteBank2GameBoyPlayerPalette92: @ 083CEF4C
	.incbin "assets/sprites/bank2/palettes/92_gbp.gbapal"
dSpriteBank2Palette93: @ 083CEF6C
	.incbin "assets/sprites/bank2/palettes/93.gbapal"
dSpriteBank2GameBoyPlayerPalette93: @ 083CEF8C
	.incbin "assets/sprites/bank2/palettes/93_gbp.gbapal"
dSpriteBank2Palette94: @ 083CEFAC
	.incbin "assets/sprites/bank2/palettes/94.gbapal"
dSpriteBank2GameBoyPlayerPalette94: @ 083CEFCC
	.incbin "assets/sprites/bank2/palettes/94_gbp.gbapal"
dSpriteBank2Palette95: @ 083CEFEC
	.incbin "assets/sprites/bank2/palettes/95.gbapal"
dSpriteBank2GameBoyPlayerPalette95: @ 083CF00C
	.incbin "assets/sprites/bank2/palettes/95_gbp.gbapal"
dSpriteBank2Palette96: @ 083CF02C
	.incbin "assets/sprites/bank2/palettes/96.gbapal"
dSpriteBank2GameBoyPlayerPalette96: @ 083CF04C
	.incbin "assets/sprites/bank2/palettes/96_gbp.gbapal"
dSpriteBank2Palette97: @ 083CF06C
	.incbin "assets/sprites/bank2/palettes/97.gbapal"
dSpriteBank2GameBoyPlayerPalette97: @ 083CF08C
	.incbin "assets/sprites/bank2/palettes/97_gbp.gbapal"
dSpriteBank2Palette98: @ 083CF0AC
	.incbin "assets/sprites/bank2/palettes/98.gbapal"
dSpriteBank2GameBoyPlayerPalette98: @ 083CF0CC
	.incbin "assets/sprites/bank2/palettes/98_gbp.gbapal"
dSpriteBank2Palette99: @ 083CF0EC
	.incbin "assets/sprites/bank2/palettes/99.gbapal"
dSpriteBank2GameBoyPlayerPalette99: @ 083CF10C
	.incbin "assets/sprites/bank2/palettes/99_gbp.gbapal"
dSpriteBank2Palette100: @ 083CF12C
	.incbin "assets/sprites/bank2/palettes/100.gbapal"
dSpriteBank2GameBoyPlayerPalette100: @ 083CF14C
	.incbin "assets/sprites/bank2/palettes/100_gbp.gbapal"
dSpriteBank2Palette101: @ 083CF16C
	.incbin "assets/sprites/bank2/palettes/101.gbapal"
dSpriteBank2GameBoyPlayerPalette101: @ 083CF18C
	.incbin "assets/sprites/bank2/palettes/101_gbp.gbapal"
dSpriteBank2Palette102: @ 083CF1AC
	.incbin "assets/sprites/bank2/palettes/102.gbapal"
dSpriteBank2GameBoyPlayerPalette102: @ 083CF1CC
	.incbin "assets/sprites/bank2/palettes/102_gbp.gbapal"
dSpriteBank2Palette103: @ 083CF1EC
	.incbin "assets/sprites/bank2/palettes/103.gbapal"
dSpriteBank2GameBoyPlayerPalette103: @ 083CF20C
	.incbin "assets/sprites/bank2/palettes/103_gbp.gbapal"
dSpriteBank2Palette104: @ 083CF22C
	.incbin "assets/sprites/bank2/palettes/104.gbapal"
dSpriteBank2GameBoyPlayerPalette104: @ 083CF24C
	.incbin "assets/sprites/bank2/palettes/104_gbp.gbapal"
dSpriteBank2Palette105: @ 083CF26C
	.incbin "assets/sprites/bank2/palettes/105.gbapal"
dSpriteBank2GameBoyPlayerPalette105: @ 083CF28C
	.incbin "assets/sprites/bank2/palettes/105_gbp.gbapal"
dSpriteBank2Palette106: @ 083CF2AC
	.incbin "assets/sprites/bank2/palettes/106.gbapal"
dSpriteBank2GameBoyPlayerPalette106: @ 083CF2CC
	.incbin "assets/sprites/bank2/palettes/106_gbp.gbapal"
dSpriteBank2Palette107: @ 083CF2EC
	.incbin "assets/sprites/bank2/palettes/107.gbapal"
dSpriteBank2GameBoyPlayerPalette107: @ 083CF30C
	.incbin "assets/sprites/bank2/palettes/107_gbp.gbapal"
dSpriteBank2Palette108: @ 083CF32C
	.incbin "assets/sprites/bank2/palettes/108.gbapal"
dSpriteBank2GameBoyPlayerPalette108: @ 083CF34C
	.incbin "assets/sprites/bank2/palettes/108_gbp.gbapal"
dSpriteBank2Palette109: @ 083CF36C
	.incbin "assets/sprites/bank2/palettes/109.gbapal"
dSpriteBank2GameBoyPlayerPalette109: @ 083CF38C
	.incbin "assets/sprites/bank2/palettes/109_gbp.gbapal"
dSpriteBank2Palette110: @ 083CF3AC
	.incbin "assets/sprites/bank2/palettes/110.gbapal"
dSpriteBank2GameBoyPlayerPalette110: @ 083CF3CC
	.incbin "assets/sprites/bank2/palettes/110_gbp.gbapal"
dSpriteBank2Palette111: @ 083CF3EC
	.incbin "assets/sprites/bank2/palettes/111.gbapal"
dSpriteBank2GameBoyPlayerPalette111: @ 083CF40C
	.incbin "assets/sprites/bank2/palettes/111_gbp.gbapal"
dSpriteBank2Palette112: @ 083CF42C
	.incbin "assets/sprites/bank2/palettes/112.gbapal"
dSpriteBank2GameBoyPlayerPalette112: @ 083CF44C
	.incbin "assets/sprites/bank2/palettes/112_gbp.gbapal"
dSpriteBank2Palette113: @ 083CF46C
	.incbin "assets/sprites/bank2/palettes/113.gbapal"
dSpriteBank2GameBoyPlayerPalette113: @ 083CF48C
	.incbin "assets/sprites/bank2/palettes/113_gbp.gbapal"
dSpriteBank2Palette114: @ 083CF4AC
	.incbin "assets/sprites/bank2/palettes/114.gbapal"
dSpriteBank2GameBoyPlayerPalette114: @ 083CF4CC
	.incbin "assets/sprites/bank2/palettes/114_gbp.gbapal"
dSpriteBank2Palette115: @ 083CF4EC
	.incbin "assets/sprites/bank2/palettes/115.gbapal"
dSpriteBank2GameBoyPlayerPalette115: @ 083CF50C
	.incbin "assets/sprites/bank2/palettes/115_gbp.gbapal"
dSpriteBank2Palette116: @ 083CF52C
	.incbin "assets/sprites/bank2/palettes/116.gbapal"
dSpriteBank2GameBoyPlayerPalette116: @ 083CF54C
	.incbin "assets/sprites/bank2/palettes/116_gbp.gbapal"
dSpriteBank2Palette117: @ 083CF56C
	.incbin "assets/sprites/bank2/palettes/117.gbapal"
dSpriteBank2GameBoyPlayerPalette117: @ 083CF58C
	.incbin "assets/sprites/bank2/palettes/117_gbp.gbapal"
dSpriteBank2Palette118: @ 083CF5AC
	.incbin "assets/sprites/bank2/palettes/118.gbapal"
dSpriteBank2GameBoyPlayerPalette118: @ 083CF5CC
	.incbin "assets/sprites/bank2/palettes/118_gbp.gbapal"
dSpriteBank2Palette119: @ 083CF5EC
	.incbin "assets/sprites/bank2/palettes/119.gbapal"
dSpriteBank2GameBoyPlayerPalette119: @ 083CF60C
	.incbin "assets/sprites/bank2/palettes/119_gbp.gbapal"
dSpriteBank2Palette120: @ 083CF62C
	.incbin "assets/sprites/bank2/palettes/120.gbapal"
dSpriteBank2GameBoyPlayerPalette120: @ 083CF64C
	.incbin "assets/sprites/bank2/palettes/120_gbp.gbapal"
dSpriteBank2Palette121: @ 083CF66C
	.incbin "assets/sprites/bank2/palettes/121.gbapal"
dSpriteBank2GameBoyPlayerPalette121: @ 083CF68C
	.incbin "assets/sprites/bank2/palettes/121_gbp.gbapal"
dSpriteBank2Palette122: @ 083CF6AC
	.incbin "assets/sprites/bank2/palettes/122.gbapal"
dSpriteBank2GameBoyPlayerPalette122: @ 083CF6CC
	.incbin "assets/sprites/bank2/palettes/122_gbp.gbapal"
dSpriteBank2Palette123: @ 083CF6EC
	.incbin "assets/sprites/bank2/palettes/123.gbapal"
dSpriteBank2GameBoyPlayerPalette123: @ 083CF70C
	.incbin "assets/sprites/bank2/palettes/123_gbp.gbapal"
dSpriteBank2Palette124: @ 083CF72C
	.incbin "assets/sprites/bank2/palettes/124.gbapal"
dSpriteBank2GameBoyPlayerPalette124: @ 083CF74C
	.incbin "assets/sprites/bank2/palettes/124_gbp.gbapal"
dSpriteBank2Palette125: @ 083CF76C
	.incbin "assets/sprites/bank2/palettes/125.gbapal"
dSpriteBank2GameBoyPlayerPalette125: @ 083CF78C
	.incbin "assets/sprites/bank2/palettes/125_gbp.gbapal"
dSpriteBank2Palette126: @ 083CF7AC
	.incbin "assets/sprites/bank2/palettes/126.gbapal"
dSpriteBank2GameBoyPlayerPalette126: @ 083CF7CC
	.incbin "assets/sprites/bank2/palettes/126_gbp.gbapal"
dSpriteBank2Palette127: @ 083CF7EC
	.incbin "assets/sprites/bank2/palettes/127.gbapal"
dSpriteBank2GameBoyPlayerPalette127: @ 083CF80C
	.incbin "assets/sprites/bank2/palettes/127_gbp.gbapal"
dSpriteBank2Palette128: @ 083CF82C
	.incbin "assets/sprites/bank2/palettes/128.gbapal"
dSpriteBank2GameBoyPlayerPalette128: @ 083CF84C
	.incbin "assets/sprites/bank2/palettes/128_gbp.gbapal"
dSpriteBank2Palette129: @ 083CF86C
	.incbin "assets/sprites/bank2/palettes/129.gbapal"
dSpriteBank2GameBoyPlayerPalette129: @ 083CF88C
	.incbin "assets/sprites/bank2/palettes/129_gbp.gbapal"
dSpriteBank2Palette130: @ 083CF8AC
	.incbin "assets/sprites/bank2/palettes/130.gbapal"
dSpriteBank2GameBoyPlayerPalette130: @ 083CF8CC
	.incbin "assets/sprites/bank2/palettes/130_gbp.gbapal"
dSpriteBank2Palette131: @ 083CF8EC
	.incbin "assets/sprites/bank2/palettes/131.gbapal"
dSpriteBank2GameBoyPlayerPalette131: @ 083CF90C
	.incbin "assets/sprites/bank2/palettes/131_gbp.gbapal"
dSpriteBank2Palette132: @ 083CF92C
	.incbin "assets/sprites/bank2/palettes/132.gbapal"
dSpriteBank2GameBoyPlayerPalette132: @ 083CF94C
	.incbin "assets/sprites/bank2/palettes/132_gbp.gbapal"
dSpriteBank2Palette133: @ 083CF96C
	.incbin "assets/sprites/bank2/palettes/133.gbapal"
dSpriteBank2GameBoyPlayerPalette133: @ 083CF98C
	.incbin "assets/sprites/bank2/palettes/133_gbp.gbapal"
dSpriteBank2Palette134: @ 083CF9AC
	.incbin "assets/sprites/bank2/palettes/134.gbapal"
dSpriteBank2GameBoyPlayerPalette134: @ 083CF9CC
	.incbin "assets/sprites/bank2/palettes/134_gbp.gbapal"
dSpriteBank2Palette135: @ 083CF9EC
	.incbin "assets/sprites/bank2/palettes/135.gbapal"
dSpriteBank2GameBoyPlayerPalette135: @ 083CFA0C
	.incbin "assets/sprites/bank2/palettes/135_gbp.gbapal"
dSpriteBank2Palette136: @ 083CFA2C
	.incbin "assets/sprites/bank2/palettes/136.gbapal"
dSpriteBank2GameBoyPlayerPalette136: @ 083CFA4C
	.incbin "assets/sprites/bank2/palettes/136_gbp.gbapal"
dSpriteBank2Palette137: @ 083CFA6C
	.incbin "assets/sprites/bank2/palettes/137.gbapal"
dSpriteBank2GameBoyPlayerPalette137: @ 083CFA8C
	.incbin "assets/sprites/bank2/palettes/137_gbp.gbapal"
dSpriteBank2Palette138: @ 083CFAAC
	.incbin "assets/sprites/bank2/palettes/138.gbapal"
dSpriteBank2GameBoyPlayerPalette138: @ 083CFACC
	.incbin "assets/sprites/bank2/palettes/138_gbp.gbapal"
dSpriteBank2Palette139: @ 083CFAEC
	.incbin "assets/sprites/bank2/palettes/139.gbapal"
dSpriteBank2GameBoyPlayerPalette139: @ 083CFB0C
	.incbin "assets/sprites/bank2/palettes/139_gbp.gbapal"
dSpriteBank2Palette140: @ 083CFB2C
	.incbin "assets/sprites/bank2/palettes/140.gbapal"
dSpriteBank2GameBoyPlayerPalette140: @ 083CFB4C
	.incbin "assets/sprites/bank2/palettes/140_gbp.gbapal"
dSpriteBank2Palette141: @ 083CFB6C
	.incbin "assets/sprites/bank2/palettes/141.gbapal"
dSpriteBank2GameBoyPlayerPalette141: @ 083CFB8C
	.incbin "assets/sprites/bank2/palettes/141_gbp.gbapal"
dSpriteBank2Palette142: @ 083CFBAC
	.incbin "assets/sprites/bank2/palettes/142.gbapal"
dSpriteBank2GameBoyPlayerPalette142: @ 083CFBCC
	.incbin "assets/sprites/bank2/palettes/142_gbp.gbapal"
dSpriteBank2Palette143: @ 083CFBEC
	.incbin "assets/sprites/bank2/palettes/143.gbapal"
dSpriteBank2GameBoyPlayerPalette143: @ 083CFC0C
	.incbin "assets/sprites/bank2/palettes/143_gbp.gbapal"
dSpriteBank2Palette144: @ 083CFC2C
	.incbin "assets/sprites/bank2/palettes/144.gbapal"
dSpriteBank2GameBoyPlayerPalette144: @ 083CFC4C
	.incbin "assets/sprites/bank2/palettes/144_gbp.gbapal"
dSpriteBank2Palette145: @ 083CFC6C
	.incbin "assets/sprites/bank2/palettes/145.gbapal"
dSpriteBank2GameBoyPlayerPalette145: @ 083CFC8C
	.incbin "assets/sprites/bank2/palettes/145_gbp.gbapal"
dSpriteBank2Palette146: @ 083CFCAC
	.incbin "assets/sprites/bank2/palettes/146.gbapal"
dSpriteBank2GameBoyPlayerPalette146: @ 083CFCCC
	.incbin "assets/sprites/bank2/palettes/146_gbp.gbapal"
dSpriteBank2Palette147: @ 083CFCEC
	.incbin "assets/sprites/bank2/palettes/147.gbapal"
dSpriteBank2GameBoyPlayerPalette147: @ 083CFD0C
	.incbin "assets/sprites/bank2/palettes/147_gbp.gbapal"
dSpriteBank2Palette148: @ 083CFD2C
	.incbin "assets/sprites/bank2/palettes/148.gbapal"
dSpriteBank2GameBoyPlayerPalette148: @ 083CFD4C
	.incbin "assets/sprites/bank2/palettes/148_gbp.gbapal"
dSpriteBank2Palette149: @ 083CFD6C
	.incbin "assets/sprites/bank2/palettes/149.gbapal"
dSpriteBank2GameBoyPlayerPalette149: @ 083CFD8C
	.incbin "assets/sprites/bank2/palettes/149_gbp.gbapal"
dSpriteBank2Palette150: @ 083CFDAC
	.incbin "assets/sprites/bank2/palettes/150.gbapal"
dSpriteBank2GameBoyPlayerPalette150: @ 083CFDCC
	.incbin "assets/sprites/bank2/palettes/150_gbp.gbapal"
dSpriteBank2Palette151: @ 083CFDEC
	.incbin "assets/sprites/bank2/palettes/151.gbapal"
dSpriteBank2GameBoyPlayerPalette151: @ 083CFE0C
	.incbin "assets/sprites/bank2/palettes/151_gbp.gbapal"
dSpriteBank2Palette152: @ 083CFE2C
	.incbin "assets/sprites/bank2/palettes/152.gbapal"
dSpriteBank2GameBoyPlayerPalette152: @ 083CFE4C
	.incbin "assets/sprites/bank2/palettes/152_gbp.gbapal"

	.global dSpriteBank2Palettes
dSpriteBank2Palettes: @ 083CFE6C
	.4byte dSpriteBank2Palette0
	.4byte dSpriteBank2Palette1
	.4byte dSpriteBank2Palette2
	.4byte dSpriteBank2Palette3
	.4byte dSpriteBank2Palette4
	.4byte dSpriteBank2Palette5
	.4byte dSpriteBank2Palette6
	.4byte dSpriteBank2Palette7
	.4byte dSpriteBank2Palette8
	.4byte dSpriteBank2Palette9
	.4byte dSpriteBank2Palette10
	.4byte dSpriteBank2Palette11
	.4byte dSpriteBank2Palette12
	.4byte dSpriteBank2Palette13
	.4byte dSpriteBank2Palette14
	.4byte dSpriteBank2Palette15
	.4byte dSpriteBank2Palette16
	.4byte dSpriteBank2Palette17
	.4byte dSpriteBank2Palette18
	.4byte dSpriteBank2Palette19
	.4byte dSpriteBank2Palette20
	.4byte dSpriteBank2Palette21
	.4byte dSpriteBank2Palette22
	.4byte dSpriteBank2Palette23
	.4byte dSpriteBank2Palette24
	.4byte dSpriteBank2Palette25
	.4byte dSpriteBank2Palette26
	.4byte dSpriteBank2Palette27
	.4byte dSpriteBank2Palette28
	.4byte dSpriteBank2Palette29
	.4byte dSpriteBank2Palette30
	.4byte dSpriteBank2Palette31
	.4byte dSpriteBank2Palette32
	.4byte dSpriteBank2Palette33
	.4byte dSpriteBank2Palette34
	.4byte dSpriteBank2Palette35
	.4byte dSpriteBank2Palette36
	.4byte dSpriteBank2Palette37
	.4byte dSpriteBank2Palette38
	.4byte dSpriteBank2Palette39
	.4byte dSpriteBank2Palette40
	.4byte dSpriteBank2Palette41
	.4byte dSpriteBank2Palette42
	.4byte dSpriteBank2Palette43
	.4byte dSpriteBank2Palette44
	.4byte dSpriteBank2Palette45
	.4byte dSpriteBank2Palette46
	.4byte dSpriteBank2Palette47
	.4byte dSpriteBank2Palette48
	.4byte dSpriteBank2Palette49
	.4byte dSpriteBank2Palette50
	.4byte dSpriteBank2Palette51
	.4byte dSpriteBank2Palette52
	.4byte dSpriteBank2Palette53
	.4byte dSpriteBank2Palette54
	.4byte dSpriteBank2Palette55
	.4byte dSpriteBank2Palette56
	.4byte dSpriteBank2Palette57
	.4byte dSpriteBank2Palette58
	.4byte dSpriteBank2Palette59
	.4byte dSpriteBank2Palette60
	.4byte dSpriteBank2Palette61
	.4byte dSpriteBank2Palette62
	.4byte dSpriteBank2Palette63
	.4byte dSpriteBank2Palette64
	.4byte dSpriteBank2Palette65
	.4byte dSpriteBank2Palette66
	.4byte dSpriteBank2Palette67
	.4byte dSpriteBank2Palette68
	.4byte dSpriteBank2Palette69
	.4byte dSpriteBank2Palette70
	.4byte dSpriteBank2Palette71
	.4byte dSpriteBank2Palette72
	.4byte dSpriteBank2Palette73
	.4byte dSpriteBank2Palette74
	.4byte dSpriteBank2Palette75
	.4byte dSpriteBank2Palette76
	.4byte dSpriteBank2Palette77
	.4byte dSpriteBank2Palette78
	.4byte dSpriteBank2Palette79
	.4byte dSpriteBank2Palette80
	.4byte dSpriteBank2Palette81
	.4byte dSpriteBank2Palette82
	.4byte dSpriteBank2Palette83
	.4byte dSpriteBank2Palette84
	.4byte dSpriteBank2Palette85
	.4byte dSpriteBank2Palette86
	.4byte dSpriteBank2Palette87
	.4byte dSpriteBank2Palette88
	.4byte dSpriteBank2Palette89
	.4byte dSpriteBank2Palette90
	.4byte dSpriteBank2Palette91
	.4byte dSpriteBank2Palette92
	.4byte dSpriteBank2Palette93
	.4byte dSpriteBank2Palette94
	.4byte dSpriteBank2Palette95
	.4byte dSpriteBank2Palette96
	.4byte dSpriteBank2Palette97
	.4byte dSpriteBank2Palette98
	.4byte dSpriteBank2Palette99
	.4byte dSpriteBank2Palette100
	.4byte dSpriteBank2Palette101
	.4byte dSpriteBank2Palette102
	.4byte dSpriteBank2Palette103
	.4byte dSpriteBank2Palette104
	.4byte dSpriteBank2Palette105
	.4byte dSpriteBank2Palette106
	.4byte dSpriteBank2Palette107
	.4byte dSpriteBank2Palette108
	.4byte dSpriteBank2Palette109
	.4byte dSpriteBank2Palette110
	.4byte dSpriteBank2Palette111
	.4byte dSpriteBank2Palette112
	.4byte dSpriteBank2Palette113
	.4byte dSpriteBank2Palette114
	.4byte dSpriteBank2Palette115
	.4byte dSpriteBank2Palette116
	.4byte dSpriteBank2Palette117
	.4byte dSpriteBank2Palette118
	.4byte dSpriteBank2Palette119
	.4byte dSpriteBank2Palette120
	.4byte dSpriteBank2Palette121
	.4byte dSpriteBank2Palette122
	.4byte dSpriteBank2Palette123
	.4byte dSpriteBank2Palette124
	.4byte dSpriteBank2Palette125
	.4byte dSpriteBank2Palette126
	.4byte dSpriteBank2Palette127
	.4byte dSpriteBank2Palette128
	.4byte dSpriteBank2Palette129
	.4byte dSpriteBank2Palette130
	.4byte dSpriteBank2Palette131
	.4byte dSpriteBank2Palette132
	.4byte dSpriteBank2Palette133
	.4byte dSpriteBank2Palette134
	.4byte dSpriteBank2Palette135
	.4byte dSpriteBank2Palette136
	.4byte dSpriteBank2Palette137
	.4byte dSpriteBank2Palette138
	.4byte dSpriteBank2Palette139
	.4byte dSpriteBank2Palette140
	.4byte dSpriteBank2Palette141
	.4byte dSpriteBank2Palette142
	.4byte dSpriteBank2Palette143
	.4byte dSpriteBank2Palette144
	.4byte dSpriteBank2Palette145
	.4byte dSpriteBank2Palette146
	.4byte dSpriteBank2Palette147
	.4byte dSpriteBank2Palette148
	.4byte dSpriteBank2Palette149
	.4byte dSpriteBank2Palette150
	.4byte dSpriteBank2Palette151
	.4byte dSpriteBank2Palette152

	.global dSpriteBank2GameBoyPlayerPalettes
dSpriteBank2GameBoyPlayerPalettes: @ 083D00D0
	.4byte dSpriteBank2GameBoyPlayerPalette0
	.4byte dSpriteBank2GameBoyPlayerPalette1
	.4byte dSpriteBank2GameBoyPlayerPalette2
	.4byte dSpriteBank2GameBoyPlayerPalette3
	.4byte dSpriteBank2GameBoyPlayerPalette4
	.4byte dSpriteBank2GameBoyPlayerPalette5
	.4byte dSpriteBank2GameBoyPlayerPalette6
	.4byte dSpriteBank2GameBoyPlayerPalette7
	.4byte dSpriteBank2GameBoyPlayerPalette8
	.4byte dSpriteBank2GameBoyPlayerPalette9
	.4byte dSpriteBank2GameBoyPlayerPalette10
	.4byte dSpriteBank2GameBoyPlayerPalette11
	.4byte dSpriteBank2GameBoyPlayerPalette12
	.4byte dSpriteBank2GameBoyPlayerPalette13
	.4byte dSpriteBank2GameBoyPlayerPalette14
	.4byte dSpriteBank2GameBoyPlayerPalette15
	.4byte dSpriteBank2GameBoyPlayerPalette16
	.4byte dSpriteBank2GameBoyPlayerPalette17
	.4byte dSpriteBank2GameBoyPlayerPalette18
	.4byte dSpriteBank2GameBoyPlayerPalette19
	.4byte dSpriteBank2GameBoyPlayerPalette20
	.4byte dSpriteBank2GameBoyPlayerPalette21
	.4byte dSpriteBank2GameBoyPlayerPalette22
	.4byte dSpriteBank2GameBoyPlayerPalette23
	.4byte dSpriteBank2GameBoyPlayerPalette24
	.4byte dSpriteBank2GameBoyPlayerPalette25
	.4byte dSpriteBank2GameBoyPlayerPalette26
	.4byte dSpriteBank2GameBoyPlayerPalette27
	.4byte dSpriteBank2GameBoyPlayerPalette28
	.4byte dSpriteBank2GameBoyPlayerPalette29
	.4byte dSpriteBank2GameBoyPlayerPalette30
	.4byte dSpriteBank2GameBoyPlayerPalette31
	.4byte dSpriteBank2GameBoyPlayerPalette32
	.4byte dSpriteBank2GameBoyPlayerPalette33
	.4byte dSpriteBank2GameBoyPlayerPalette34
	.4byte dSpriteBank2GameBoyPlayerPalette35
	.4byte dSpriteBank2GameBoyPlayerPalette36
	.4byte dSpriteBank2GameBoyPlayerPalette37
	.4byte dSpriteBank2GameBoyPlayerPalette38
	.4byte dSpriteBank2GameBoyPlayerPalette39
	.4byte dSpriteBank2GameBoyPlayerPalette40
	.4byte dSpriteBank2GameBoyPlayerPalette41
	.4byte dSpriteBank2GameBoyPlayerPalette42
	.4byte dSpriteBank2GameBoyPlayerPalette43
	.4byte dSpriteBank2GameBoyPlayerPalette44
	.4byte dSpriteBank2GameBoyPlayerPalette45
	.4byte dSpriteBank2GameBoyPlayerPalette46
	.4byte dSpriteBank2GameBoyPlayerPalette47
	.4byte dSpriteBank2GameBoyPlayerPalette48
	.4byte dSpriteBank2GameBoyPlayerPalette49
	.4byte dSpriteBank2GameBoyPlayerPalette50
	.4byte dSpriteBank2GameBoyPlayerPalette51
	.4byte dSpriteBank2GameBoyPlayerPalette52
	.4byte dSpriteBank2GameBoyPlayerPalette53
	.4byte dSpriteBank2GameBoyPlayerPalette54
	.4byte dSpriteBank2GameBoyPlayerPalette55
	.4byte dSpriteBank2GameBoyPlayerPalette56
	.4byte dSpriteBank2GameBoyPlayerPalette57
	.4byte dSpriteBank2GameBoyPlayerPalette58
	.4byte dSpriteBank2GameBoyPlayerPalette59
	.4byte dSpriteBank2GameBoyPlayerPalette60
	.4byte dSpriteBank2GameBoyPlayerPalette61
	.4byte dSpriteBank2GameBoyPlayerPalette62
	.4byte dSpriteBank2GameBoyPlayerPalette63
	.4byte dSpriteBank2GameBoyPlayerPalette64
	.4byte dSpriteBank2GameBoyPlayerPalette65
	.4byte dSpriteBank2GameBoyPlayerPalette66
	.4byte dSpriteBank2GameBoyPlayerPalette67
	.4byte dSpriteBank2GameBoyPlayerPalette68
	.4byte dSpriteBank2GameBoyPlayerPalette69
	.4byte dSpriteBank2GameBoyPlayerPalette70
	.4byte dSpriteBank2GameBoyPlayerPalette71
	.4byte dSpriteBank2GameBoyPlayerPalette72
	.4byte dSpriteBank2GameBoyPlayerPalette73
	.4byte dSpriteBank2GameBoyPlayerPalette74
	.4byte dSpriteBank2GameBoyPlayerPalette75
	.4byte dSpriteBank2GameBoyPlayerPalette76
	.4byte dSpriteBank2GameBoyPlayerPalette77
	.4byte dSpriteBank2GameBoyPlayerPalette78
	.4byte dSpriteBank2GameBoyPlayerPalette79
	.4byte dSpriteBank2GameBoyPlayerPalette80
	.4byte dSpriteBank2GameBoyPlayerPalette81
	.4byte dSpriteBank2GameBoyPlayerPalette82
	.4byte dSpriteBank2GameBoyPlayerPalette83
	.4byte dSpriteBank2GameBoyPlayerPalette84
	.4byte dSpriteBank2GameBoyPlayerPalette85
	.4byte dSpriteBank2GameBoyPlayerPalette86
	.4byte dSpriteBank2GameBoyPlayerPalette87
	.4byte dSpriteBank2GameBoyPlayerPalette88
	.4byte dSpriteBank2GameBoyPlayerPalette89
	.4byte dSpriteBank2GameBoyPlayerPalette90
	.4byte dSpriteBank2GameBoyPlayerPalette91
	.4byte dSpriteBank2GameBoyPlayerPalette92
	.4byte dSpriteBank2GameBoyPlayerPalette93
	.4byte dSpriteBank2GameBoyPlayerPalette94
	.4byte dSpriteBank2GameBoyPlayerPalette95
	.4byte dSpriteBank2GameBoyPlayerPalette96
	.4byte dSpriteBank2GameBoyPlayerPalette97
	.4byte dSpriteBank2GameBoyPlayerPalette98
	.4byte dSpriteBank2GameBoyPlayerPalette99
	.4byte dSpriteBank2GameBoyPlayerPalette100
	.4byte dSpriteBank2GameBoyPlayerPalette101
	.4byte dSpriteBank2GameBoyPlayerPalette102
	.4byte dSpriteBank2GameBoyPlayerPalette103
	.4byte dSpriteBank2GameBoyPlayerPalette104
	.4byte dSpriteBank2GameBoyPlayerPalette105
	.4byte dSpriteBank2GameBoyPlayerPalette106
	.4byte dSpriteBank2GameBoyPlayerPalette107
	.4byte dSpriteBank2GameBoyPlayerPalette108
	.4byte dSpriteBank2GameBoyPlayerPalette109
	.4byte dSpriteBank2GameBoyPlayerPalette110
	.4byte dSpriteBank2GameBoyPlayerPalette111
	.4byte dSpriteBank2GameBoyPlayerPalette112
	.4byte dSpriteBank2GameBoyPlayerPalette113
	.4byte dSpriteBank2GameBoyPlayerPalette114
	.4byte dSpriteBank2GameBoyPlayerPalette115
	.4byte dSpriteBank2GameBoyPlayerPalette116
	.4byte dSpriteBank2GameBoyPlayerPalette117
	.4byte dSpriteBank2GameBoyPlayerPalette118
	.4byte dSpriteBank2GameBoyPlayerPalette119
	.4byte dSpriteBank2GameBoyPlayerPalette120
	.4byte dSpriteBank2GameBoyPlayerPalette121
	.4byte dSpriteBank2GameBoyPlayerPalette122
	.4byte dSpriteBank2GameBoyPlayerPalette123
	.4byte dSpriteBank2GameBoyPlayerPalette124
	.4byte dSpriteBank2GameBoyPlayerPalette125
	.4byte dSpriteBank2GameBoyPlayerPalette126
	.4byte dSpriteBank2GameBoyPlayerPalette127
	.4byte dSpriteBank2GameBoyPlayerPalette128
	.4byte dSpriteBank2GameBoyPlayerPalette129
	.4byte dSpriteBank2GameBoyPlayerPalette130
	.4byte dSpriteBank2GameBoyPlayerPalette131
	.4byte dSpriteBank2GameBoyPlayerPalette132
	.4byte dSpriteBank2GameBoyPlayerPalette133
	.4byte dSpriteBank2GameBoyPlayerPalette134
	.4byte dSpriteBank2GameBoyPlayerPalette135
	.4byte dSpriteBank2GameBoyPlayerPalette136
	.4byte dSpriteBank2GameBoyPlayerPalette137
	.4byte dSpriteBank2GameBoyPlayerPalette138
	.4byte dSpriteBank2GameBoyPlayerPalette139
	.4byte dSpriteBank2GameBoyPlayerPalette140
	.4byte dSpriteBank2GameBoyPlayerPalette141
	.4byte dSpriteBank2GameBoyPlayerPalette142
	.4byte dSpriteBank2GameBoyPlayerPalette143
	.4byte dSpriteBank2GameBoyPlayerPalette144
	.4byte dSpriteBank2GameBoyPlayerPalette145
	.4byte dSpriteBank2GameBoyPlayerPalette146
	.4byte dSpriteBank2GameBoyPlayerPalette147
	.4byte dSpriteBank2GameBoyPlayerPalette148
	.4byte dSpriteBank2GameBoyPlayerPalette149
	.4byte dSpriteBank2GameBoyPlayerPalette150
	.4byte dSpriteBank2GameBoyPlayerPalette151
	.4byte dSpriteBank2GameBoyPlayerPalette152

	.global dSpriteBank2PaletteCounts
dSpriteBank2PaletteCounts: @ 083D0334
	.byte 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
	.byte 1, 1, 1, 1, 1, 1, 1, 1, 1
	.align 2, 0
