// Button Logic Here
is_hovered = position_meeting(mouse_x, mouse_y, id);

if (is_hovered) {
    window_set_cursor(cr_handpoint);

    if (mouse_check_button_pressed(mb_left)) {
        event_user(0);
    }
} else {
    window_set_cursor(cr_default);
}