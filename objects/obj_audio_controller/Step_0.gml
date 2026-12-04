// Apply master volume control
audio_master_gain(global.volume);

// Stop faded-out music instances once they hit silence
for (var i = array_length(fading_out) - 1; i >= 0; i--) {
    var inst = fading_out[i];
    if (!audio_is_playing(inst) || audio_sound_get_gain(inst) <= 0.01) {
        audio_stop_sound(inst);
        array_delete(fading_out, i, 1);
    }
}