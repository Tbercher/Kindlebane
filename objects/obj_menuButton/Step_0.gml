if (room == battle_room) {
    var _has_result = instance_exists(obj_battleController)
        && !is_undefined(obj_battleController.hasWon);

    if (object_index == obj_mainMenu) {
        visible = _has_result;
    }
    else if (object_index == obj_continue) {
        visible = _has_result && obj_battleController.hasWon;
    }

    if ((object_index == obj_mainMenu || object_index == obj_continue)
        && !visible) {
        exit;
    }
}

// Button Logic Here
if (object_index == obj_fullscreen) {
    sprite_index = window_get_fullscreen() ? spr_fullscreenOff : spr_fullscreenOn;
}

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