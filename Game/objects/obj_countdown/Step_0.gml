if (countdown == 3) {alarm[0]= room_speed 
	audio_play_sound(snd_r61beep,1,0)
		sprite_index = spr_countdown3
	countdown = 2}
if (countdown == -1) {image_alpha -= 0.05}
if image_alpha <= 0 {global.buttonpressed = 1 audio_play_sound(mus_InGameBGM,1,0) instance_create_depth(x,y,0,obj_timer) instance_destroy()}