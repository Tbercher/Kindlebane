if (mouse_check_button_pressed(mb_left)) {
    window_set_cursor(cr_default);
    room_goto(menu_room_target);
    exit;
}

// Auto-scroll (hold Space to fast-forward)
var _spd = scroll_speed;
if (keyboard_check(vk_space)) {
    _spd *= fast_scroll_multiplier;
}
scroll_y -= _spd;

// Optional manual scroll with mouse wheel
if (mouse_wheel_down()) {
    scroll_y -= 45;
}
if (mouse_wheel_up()) {
    scroll_y = min(scroll_y + 45, room_height + 60);
}
var _finished_scrolling = (scroll_y + total_height < -80);

if (_finished_scrolling) {
    window_set_cursor(cr_default);
    room_goto(menu_room_target);
}