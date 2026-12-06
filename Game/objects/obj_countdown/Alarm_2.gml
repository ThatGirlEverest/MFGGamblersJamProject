if (countdown == 0) {
	audio_play_sound(snd_r61beep,1,0,1,0,1.2)
	sprite_index = spr_countdownGO
	countdown = -1
}
