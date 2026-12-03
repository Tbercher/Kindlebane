//apply master volume control
audio_master_gain(global.volume);

if (room == main_menu_room && !music_started) {
	audio_stop_all()
    audio_sound_gain(bgm_mainMenu, 0, 0);
    audio_play_sound(bgm_mainMenu, 1, true);
    audio_sound_gain(bgm_mainMenu, 0.75, 2000);
    music_started = true;
}
if (room == options_room && music_started) {
	audio_sound_gain(bgm_1, 0, 1500); //fade out over 1.5 seconds
    audio_sound_gain(bgm_2, 0, 1500);
	audio_sound_gain(bgm_mainMenu, 0, 1500);
    music_started = false;
}
if (room == battle_room && !music_started) {
	audio_stop_all()
    audio_sound_gain(bgm_2, 0, 0);
    audio_play_sound(bgm_2, 1, true);
    audio_sound_gain(bgm_2, 0.50, 2000);
    music_started = true;
}
if (room == narrative_room && !music_started) {
	audio_stop_all()
    audio_sound_gain(bgm_1, 0, 0);
    audio_play_sound(bgm_1, 1, true);
    audio_sound_gain(bgm_1, 0.75, 2000);
    music_started = true;
}

if (room != battle_room && room != narrative_room && room != main_menu_room && music_started) {
    audio_sound_gain(bgm_1, 0, 1500); //fade out over 1.5 seconds
    audio_sound_gain(bgm_2, 0, 1500);
	audio_sound_gain(bgm_mainMenu, 0, 1500);
    music_started = false;
}