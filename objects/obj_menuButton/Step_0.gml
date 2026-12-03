// Button Logic Here
var _hovered_button = instance_position(mouse_x, mouse_y, obj_menuButton);
is_hovered = _hovered_button == id;

if (_hovered_button == noone) {
    window_set_cursor(cr_default);
}
else if (is_hovered) {
    window_set_cursor(cr_handpoint);

    if (mouse_check_button_pressed(mb_left)) {
        event_user(0);
    }
}