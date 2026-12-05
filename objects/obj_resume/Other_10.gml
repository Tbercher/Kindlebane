if (instance_exists(obj_cheatcodes) && obj_cheatcodes.pause_open) {
    obj_cheatcodes.close_pause(false);
}
else {
    show_debug_message("Cannot resume: the pause menu is not open.");
}
