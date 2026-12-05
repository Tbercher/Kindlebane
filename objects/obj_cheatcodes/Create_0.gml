if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

pause_open = false;
pause_to_menu = false;
pause_instances = [];
pause_slider = noone;
pause_confirm = false;
pause_confirm_from_battle = false;

pause_button_scale = function() {
    return 0.69044596 * min(display_get_gui_width() / 1920, display_get_gui_height() / 1080);
};

pause_button_y = function(_index) {
    return display_get_gui_height() * (430 + _index * 160) / 1080;
};

pause_button_hovered = function(_sprite, _index) {
    var _scale = pause_button_scale();
    var _x = display_get_gui_width() * 0.5;
    var _y = pause_button_y(_index);
    var _half_width = sprite_get_width(_sprite) * _scale * 0.5;
    var _half_height = sprite_get_height(_sprite) * _scale * 0.5;
    return point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _x - _half_width, _y - _half_height, _x + _half_width, _y + _half_height);
};

pause_confirm_hovered = function(_yes) {
    var _width = display_get_gui_width();
    var _height = display_get_gui_height();
    var _x = _width * (_yes ? 0.43 : 0.57);
    var _y = _height * 0.58;
    var _scale = min(_width / 1920, _height / 1080);
    return point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _x - 90 * _scale, _y - 35 * _scale, _x + 90 * _scale, _y + 35 * _scale);
};

open_pause = function(_confirm_from_battle) {
    pause_instances = [];
    with (all) {
        if (id != other.id) {
            array_push(other.pause_instances, id);
        }
    }
    for (var _i = 0; _i < array_length(pause_instances); _i++) {
        instance_deactivate_object(pause_instances[_i]);
    }
    pause_open = true;
    pause_confirm = _confirm_from_battle;
    pause_confirm_from_battle = _confirm_from_battle;
    pause_slider = instance_create_depth(0, 0, -1000, obj_volumeSlider);
    pause_slider.slider_y_ratio = 300 / 1080;
    pause_slider.slider_y_offset = 0;
    pause_slider.visible = !pause_confirm;
    keyboard_clear(vk_escape);
    mouse_clear(mb_left);
};

cancel_pause_confirmation = function() {
    if (pause_confirm_from_battle) {
        close_pause(false);
    }
    else {
        pause_confirm = false;
        pause_slider.visible = true;
        keyboard_clear(vk_escape);
        mouse_clear(mb_left);
    }
};

close_pause = function(_to_menu) {
    if (instance_exists(pause_slider)) {
        instance_destroy(pause_slider);
    }
    pause_slider = noone;
    for (var _i = 0; _i < array_length(pause_instances); _i++) {
        instance_activate_object(pause_instances[_i]);
    }
    pause_instances = [];
    pause_open = false;
    pause_confirm = false;
    pause_confirm_from_battle = false;
    pause_to_menu = _to_menu;
    keyboard_clear(vk_escape);
    mouse_clear(mb_left);
    window_set_cursor(cr_default);
};
