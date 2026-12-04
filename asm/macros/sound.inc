@ Songs and sound effects for the sound driver.
@
@ A sequence starts with the channels it uses and the offset of the track of every channel. Channels
@ 0-7 play samples, channels 8-11 are the PSG channels (square 1, square 2, wave and noise).
@ All lengths are in ticks, with 48 ticks in a quarter note.
@
@ The driver also has commands for detune, vibrato, tremolo and nested loops, and notes with a gap
@ after them, but no sequence uses them.

	@ Keys: Cn4 is middle C, Cs4 the C sharp above it. The lowest octave is M1 (-1).
	.macro define_octave octave:req, base:req
	.equiv Cn\octave, \base + 0
	.equiv Cs\octave, \base + 1
	.equiv Dn\octave, \base + 2
	.equiv Ds\octave, \base + 3
	.equiv En\octave, \base + 4
	.equiv Fn\octave, \base + 5
	.equiv Fs\octave, \base + 6
	.equiv Gn\octave, \base + 7
	.equiv Gs\octave, \base + 8
	.equiv An\octave, \base + 9
	.equiv As\octave, \base + 10
	.equiv Bn\octave, \base + 11
	.endm

	define_octave M1, 0
	define_octave 0, 12
	define_octave 1, 24
	define_octave 2, 36
	define_octave 3, 48
	define_octave 4, 60
	define_octave 5, 72
	define_octave 6, 84
	define_octave 7, 96
	define_octave 8, 108
	.equiv Cn9, 120
	.equiv Cs9, 121
	.equiv Dn9, 122
	.equiv Ds9, 123
	.equiv En9, 124
	.equiv Fn9, 125
	.equiv Fs9, 126
	.equiv Gn9, 127

	@ Starts a sequence with the channels it uses, in ascending order. One track_offset for every
	@ channel has to follow.
	.macro sequence name:req, channels:vararg
	.align 2, 0
	.global \name
\name:
	.set __sequence__, \name
	.set __channels__, 0
	.ifnb \channels
	.irp channel, \channels
	.set __channels__, __channels__ | (1 << \channel)
	.endr
	.endif
	.2byte __channels__
	.endm

	.macro track_offset track:req
	.2byte \track - __sequence__
	.endm

	@ Plays a note.
	.macro note key:req, length:req
	.if (\length) < 1 || (\length) > 0xDF
	.error "the length of a note has to be 1-223"
	.endif
	.byte \length, \key
	.endm

	@ Plays a note without ending it: the next note only changes the pitch. Without a length, the next
	@ command follows immediately.
	.macro tie key:req, length
	.ifb \length
	.byte 0x00, \key
	.else
	.byte 0x00, (\key) | 0x80, \length
	.endif
	.endm

	.macro rest length:req
	.byte 0xF6, \length
	.endm

	.macro instrument index:req
	.byte 0xF0, \index
	.endm

	@ 0-255
	.macro volume value:req
	.byte 0xF1, \value
	.endm

	@ 0 (right) to 255 (left), 127 and 128 are the center. PSG channels only have right, center and left.
	.macro pan value:req
	.byte 0xF2, \value
	.endm

	@ Range of pitch_bend: in semitones for the sample channels, in half semitones for the PSG channels
	.macro bend_range value:req
	.byte 0xF4, \value
	.endm

	@ -128 to 127
	.macro pitch_bend value:req
	.byte 0xF5, \value
	.endm

	@ Beats per minute. Every track has its own tempo.
	.macro tempo value:req
	.byte 0xF9, \value
	.endm

	.macro jump target:req
	.byte 0xF8
	.2byte \target - (. + 2)
	.endm

	.macro end_track
	.byte 0xFF
	.endm

@ Instruments are lists of key zones. The zone with the played key has the sound and its envelope:
@   sound    index of the sample, duty cycle of the square channels (0-3) or index of the pattern of the
@            wave channel; not used by the noise channel
@   attack   speed from silence to the full volume, 255 is immediate
@   decay    speed from the full volume to the sustain level. The sample channels don't use it: the
@            mixer always goes to the sustain level at once.
@   sustain  volume while the note is held, 255 is the full volume
@   release  speed from the sustain level to silence when the note ends, 255 is immediate
@ The square and noise channels only use the upper 3 bits of the speeds, and never leave the full volume
@ if the decay is 224 or higher. The wave channel has no envelope, it always plays at the full volume.
@ Keys without a zone are silent.

	@ Entry of the offset table at the start of dInstruments
	.macro instrument_offset label:req
	.2byte \label - dInstruments
	.endm

	.macro key_zone low:req, high:req, sound:req, attack:req, decay:req, sustain:req, release:req
	.byte \low, \high
	.2byte \sound
	.byte \attack, \decay, \sustain, \release
	.endm

	.macro all_keys sound:req, attack:req, decay:req, sustain:req, release:req
	key_zone CnM1, Gn9, \sound, \attack, \decay, \sustain, \release
	.endm

	@ Plays a sample at its own pitch instead of the pitch of the key.
	.macro drum key:req, sample:req, attack:req, decay:req, sustain:req, release:req
	key_zone \key, \key, (\sample) | 0x8000, \attack, \decay, \sustain, \release
	.endm
