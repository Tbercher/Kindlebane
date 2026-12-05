if (window_get_fullscreen() && keyboard_check(vk_shift)) {
    window_set_fullscreen(false);
    keyboard_clear(vk_escape);
    exit;
}

if (pause_open) {
    if (pause_confirm) {
        cancel_pause_confirmation();
    }
    else {
        close_pause(false);
    }
}
else if (room == main_menu_room) {
    room_goto(options_room);
}
else if (room != options_room) {
    open_pause(false);
}