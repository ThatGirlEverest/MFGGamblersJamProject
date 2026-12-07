if keyboard_check_pressed(vk_up) {x=672 y=723 audio_play_sound(snd_r61beep,1,0,1,0.19)}
if keyboard_check_pressed(vk_down) {x=672 y=884  audio_play_sound(snd_r61beep,1,0,1,0.19)}
if keyboard_check_pressed(vk_left) && global.difficulty > 1 && y == 884  {global.difficulty -= 1  audio_play_sound(snd_r61beep,1,0,1,0.19)}
if keyboard_check_pressed(vk_right) && global.difficulty < 11 && y == 884  {global.difficulty += 1  audio_play_sound(snd_r61beep,1,0,1,0.19)}
if keyboard_check_pressed(vk_enter) && y == 723 {room_goto_next()}