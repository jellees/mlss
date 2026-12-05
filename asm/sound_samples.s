	.include "asm/macros.inc"

	.data
	.align 2, 0

	@ The samples are made from the WAV files in assets/sound with tools/wav2sample.
	.macro sample_offset label:req
	.4byte \label - dSamples
	.endm

	.macro sample name:req
	.align 2, 0
\name:
	.incbin "assets/sound/\name\().sample"
	.endm

	.global dSamples
dSamples: @ 08A806B8
	sample_offset sample_000
	sample_offset sample_001
	sample_offset sample_002
	sample_offset sample_003
	sample_offset sample_004
	sample_offset sample_005
	sample_offset sample_006
	sample_offset sample_007
	sample_offset sample_008
	sample_offset sample_009
	sample_offset sample_010
	sample_offset sample_011
	sample_offset sample_012
	sample_offset sample_013
	sample_offset sample_014
	sample_offset sample_015
	sample_offset sample_016
	sample_offset sample_017
	sample_offset sample_018
	sample_offset sample_019
	sample_offset sample_020
	sample_offset sample_021
	sample_offset sample_022
	sample_offset sample_023
	sample_offset sample_024
	sample_offset sample_025
	sample_offset sample_026
	sample_offset sample_027
	sample_offset sample_028
	sample_offset sample_029
	sample_offset sample_030
	sample_offset sample_031
	sample_offset sample_032
	sample_offset sample_033
	sample_offset sample_034
	sample_offset sample_035
	sample_offset sample_036
	sample_offset sample_037
	sample_offset sample_038
	sample_offset sample_039
	sample_offset sample_040
	sample_offset sample_041
	sample_offset sample_042
	sample_offset sample_043
	sample_offset sample_044
	sample_offset sample_045
	sample_offset sample_046
	sample_offset sample_047
	sample_offset sample_048
	sample_offset sample_049
	sample_offset sample_050
	sample_offset sample_051
	sample_offset sample_052
	sample_offset sample_053
	sample_offset sample_054
	sample_offset sample_055
	sample_offset sample_056
	sample_offset sample_057
	sample_offset sample_058
	sample_offset sample_059
	sample_offset sample_060
	sample_offset sample_061
	sample_offset sample_062
	sample_offset sample_063
	sample_offset sample_064
	sample_offset sample_065
	sample_offset sample_066
	sample_offset sample_067
	sample_offset sample_068
	sample_offset sample_069
	sample_offset sample_070
	sample_offset sample_071
	sample_offset sample_072
	sample_offset sample_073
	sample_offset sample_074
	sample_offset sample_075
	sample_offset sample_076
	sample_offset sample_077
	sample_offset sample_078
	sample_offset sample_079
	sample_offset sample_080
	sample_offset sample_081
	sample_offset sample_082
	sample_offset sample_083
	sample_offset sample_084
	sample_offset sample_085
	sample_offset sample_086
	sample_offset sample_087
	sample_offset sample_088
	sample_offset sample_089
	sample_offset sample_090
	sample_offset sample_091
	sample_offset sample_092
	sample_offset sample_093
	sample_offset sample_094
	sample_offset sample_095
	sample_offset sample_096
	sample_offset sample_097
	sample_offset sample_098
	sample_offset sample_099
	sample_offset sample_100
	sample_offset sample_101
	sample_offset sample_102
	sample_offset sample_103
	sample_offset sample_104
	sample_offset sample_105
	sample_offset sample_106
	.4byte 0 @ 107
	sample_offset sample_108
	.4byte 0 @ 109
	sample_offset sample_110
	sample_offset sample_111
	sample_offset sample_112
	.4byte 0 @ 113
	sample_offset sample_114
	.4byte 0 @ 115
	.4byte 0 @ 116
	.4byte 0 @ 117
	.4byte 0 @ 118
	.4byte 0 @ 119
	sample_offset sample_120
	sample_offset sample_121
	sample_offset sample_122
	sample_offset sample_123
	sample_offset sample_124
	sample_offset sample_125
	.4byte 0 @ 126
	.4byte 0 @ 127
	.4byte 0 @ 128
	.4byte 0 @ 129
	.4byte 0 @ 130
	.4byte 0 @ 131
	.4byte 0 @ 132
	.4byte 0 @ 133
	.4byte 0 @ 134
	.4byte 0 @ 135
	.4byte 0 @ 136
	.4byte 0 @ 137
	.4byte 0 @ 138
	.4byte 0 @ 139
	.4byte 0 @ 140
	.4byte 0 @ 141
	.4byte 0 @ 142
	sample_offset sample_143
	sample_offset sample_144
	sample_offset sample_145
	sample_offset sample_146
	sample_offset sample_147
	sample_offset sample_148
	sample_offset sample_149
	sample_offset sample_150
	sample_offset sample_151
	sample_offset sample_152
	sample_offset sample_153
	sample_offset sample_154
	sample_offset sample_155
	sample_offset sample_156
	sample_offset sample_157
	sample_offset sample_158
	sample_offset sample_159
	sample_offset sample_160
	sample_offset sample_161
	sample_offset sample_162
	sample_offset sample_163
	sample_offset sample_164
	sample_offset sample_165
	sample_offset sample_166
	sample_offset sample_167
	sample_offset sample_168
	sample_offset sample_169
	sample_offset sample_170
	sample_offset sample_171
	sample_offset sample_172
	sample_offset sample_173
	sample_offset sample_174
	sample_offset sample_175
	sample_offset sample_176
	sample_offset sample_177
	sample_offset sample_178
	sample_offset sample_179
	sample_offset sample_180
	sample_offset sample_181
	sample_offset sample_182
	sample_offset sample_183
	sample_offset sample_184
	sample_offset sample_185
	sample_offset sample_186
	sample_offset sample_187
	sample_offset sample_188
	sample_offset sample_189
	sample_offset sample_190
	sample_offset sample_191
	sample_offset sample_192
	sample_offset sample_193
	sample_offset sample_194
	sample_offset sample_195
	sample_offset sample_196
	sample_offset sample_197
	sample_offset sample_198
	sample_offset sample_199
	sample_offset sample_200
	sample_offset sample_201
	sample_offset sample_202
	sample_offset sample_203
	sample_offset sample_204
	sample_offset sample_205
	sample_offset sample_206
	sample_offset sample_207
	sample_offset sample_208
	sample_offset sample_209
	sample_offset sample_210
	sample_offset sample_211
	sample_offset sample_212
	sample_offset sample_213
	sample_offset sample_214
	sample_offset sample_215
	sample_offset sample_216
	sample_offset sample_217
	sample_offset sample_218
	sample_offset sample_219
	sample_offset sample_220
	sample_offset sample_221
	sample_offset sample_222
	sample_offset sample_223
	sample_offset sample_224
	sample_offset sample_225
	sample_offset sample_226
	sample_offset sample_227
	sample_offset sample_228
	sample_offset sample_229
	sample_offset sample_230
	sample_offset sample_231
	sample_offset sample_232
	sample_offset sample_233
	sample_offset sample_234
	sample_offset sample_235

	sample sample_000
	sample sample_001
	sample sample_002
	sample sample_003
	sample sample_004
	sample sample_005 @ Unused
	sample sample_006 @ Unused
	sample sample_007
	sample sample_008
	sample sample_009
	sample sample_010
	sample sample_011
	sample sample_012
	sample sample_013
	sample sample_014
	sample sample_015
	sample sample_016
	sample sample_017
	sample sample_018
	sample sample_019
	sample sample_020
	sample sample_021
	sample sample_022
	sample sample_023
	sample sample_024
	sample sample_025
	sample sample_026
	sample sample_027
	sample sample_028
	sample sample_029
	sample sample_030
	sample sample_031
	sample sample_032
	sample sample_033
	sample sample_034
	sample sample_035
	sample sample_036
	sample sample_037
	sample sample_038
	sample sample_039
	sample sample_040
	sample sample_041
	sample sample_042
	sample sample_043
	sample sample_044
	sample sample_045
	sample sample_046
	sample sample_047
	sample sample_048
	sample sample_049
	sample sample_050
	sample sample_051
	sample sample_052
	sample sample_053
	sample sample_054
	sample sample_055
	sample sample_056
	sample sample_057
	sample sample_058
	sample sample_059
	sample sample_060
	sample sample_061
	sample sample_062
	sample sample_063
	sample sample_064
	sample sample_065
	sample sample_066
	sample sample_067 @ Unused
	sample sample_068
	sample sample_069
	sample sample_070
	sample sample_071 @ Unused
	sample sample_072
	sample sample_073
	sample sample_074
	sample sample_075
	sample sample_076
	sample sample_077
	sample sample_078 @ Unused
	sample sample_079
	sample sample_080
	sample sample_081
	sample sample_082
	sample sample_083
	sample sample_084
	sample sample_085 @ Unused
	sample sample_086
	sample sample_087
	sample sample_088
	sample sample_089
	sample sample_090
	sample sample_091 @ Unused
	sample sample_092 @ Unused
	sample sample_093
	sample sample_094
	sample sample_095
	sample sample_096
	sample sample_097
	sample sample_098
	sample sample_099
	sample sample_100
	sample sample_101
	sample sample_102
	sample sample_103
	sample sample_104 @ Unused
	sample sample_105
	sample sample_106 @ Unused
	sample sample_108
	sample sample_110
	sample sample_111 @ Unused
	sample sample_112
	sample sample_114 @ Unused
	sample sample_120
	sample sample_121
	sample sample_122
	sample sample_123
	sample sample_124
	sample sample_125
	sample sample_143
	sample sample_144
	sample sample_145
	sample sample_146
	sample sample_147
	sample sample_148
	sample sample_149 @ Unused
	sample sample_150
	sample sample_151
	sample sample_152
	sample sample_153
	sample sample_154
	sample sample_155
	sample sample_156
	sample sample_157
	sample sample_158
	sample sample_159
	sample sample_160
	sample sample_161
	sample sample_162
	sample sample_163
	sample sample_164
	sample sample_165
	sample sample_166
	sample sample_167
	sample sample_168
	sample sample_169
	sample sample_170
	sample sample_171
	sample sample_172
	sample sample_173
	sample sample_174
	sample sample_175
	sample sample_176
	sample sample_177
	sample sample_178
	sample sample_179
	sample sample_180
	sample sample_181
	sample sample_182
	sample sample_183
	sample sample_184
	sample sample_185
	sample sample_186
	sample sample_187
	sample sample_188
	sample sample_189
	sample sample_190
	sample sample_191
	sample sample_192
	sample sample_193
	sample sample_194
	sample sample_195
	sample sample_196
	sample sample_197
	sample sample_198
	sample sample_199
	sample sample_200
	sample sample_201
	sample sample_202
	sample sample_203
	sample sample_204
	sample sample_205
	sample sample_206
	sample sample_207
	sample sample_208
	sample sample_209
	sample sample_210
	sample sample_211
	sample sample_212
	sample sample_213
	sample sample_214
	sample sample_215
	sample sample_216
	sample sample_217
	sample sample_218
	sample sample_219
	sample sample_220
	sample sample_221
	sample sample_222
	sample sample_223
	sample sample_224
	sample sample_225
	sample sample_226
	sample sample_227
	sample sample_228
	sample sample_229
	sample sample_230
	sample sample_231
	sample sample_232
	sample sample_233
	sample sample_234
	sample sample_235

	.align 2, 0
