// Prevent duplicate controllers if you return to the first room
if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

// Global master volume (1.0 = 100%)
if (!variable_global_exists("volume")) {
    global.volume = 1.0;
}

// Music tracking
current_track = noone;   // The sound asset currently supposed to play
current_inst  = noone;   // The active sound instance ID
fading_out    = [];      // Old music instances fading out so they can be stopped cleanly

// Reusable crossfade method (called from Room Start)
play_music = function(_track, _vol = 1.0) {
    if (_track == current_track) exit;

    // Fade out the old music instance (leaves attack/UI SFX untouched)
    if (current_inst != noone && audio_is_playing(current_inst)) {
        audio_sound_gain(current_inst, 0, 1500);
        array_push(fading_out, current_inst);
    }

    // Start and fade in the new track
    if (_track != noone) {
        current_inst = audio_play_sound(_track, 1, true);
        audio_sound_gain(current_inst, 0, 0);
        audio_sound_gain(current_inst, _vol, 2000);
    } else {
        current_inst = noone;
    }

    current_track = _track;
};

// Play an ability's sound effect (called from handleDamage)
play_ability_sound = function(_ability) {
    if (is_undefined(_ability)) exit;

    if (variable_struct_exists(_ability, "sound") && _ability.sound != noone) {
        var _sfx = audio_play_sound(_ability.sound, 10, false);
        audio_sound_pitch(_sfx, random_range(0.95, 1.05));
    }
};