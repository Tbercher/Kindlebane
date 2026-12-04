if (window_get_fullscreen() && keyboard_check(vk_shift)) {
    window_set_fullscreen(false);
    keyboard_clear(vk_escape);
    exit;
}

if (room == main_menu_room) {
    room_goto(options_room);
}
else if (room != options_room) {
    // TODO: Show the in-game options overlay without leaving the current room.
}