if (pause_to_menu) {
    pause_to_menu = false;
    room_goto(main_menu_room);
    exit;
}

if (!pause_open) exit;

if (pause_confirm) {
    if (mouse_check_button_pressed(mb_left)) {
        if (pause_confirm_hovered(true)) {
            close_pause(true);
        }
        else if (pause_confirm_hovered(false)) {
            cancel_pause_confirmation();
        }
    }
    exit;
}

var _fullscreen_sprite = window_get_fullscreen() ? spr_fullscreenOff : spr_fullscreenOn;
var _fullscreen_hover = pause_button_hovered(_fullscreen_sprite, 0);
var _menu_hover = pause_button_hovered(spr_mainMenu, 1);
var _resume_hover = pause_button_hovered(spr_resume, 2);

if (mouse_check_button_pressed(mb_left)) {
    if (_fullscreen_hover) {
        window_set_fullscreen(!window_get_fullscreen());
    }
    else if (_menu_hover) {
        if (room == battle_room) {
            pause_confirm = true;
            pause_slider.visible = false;
            mouse_clear(mb_left);
        }
        else {
            close_pause(true);
        }
    }
    else if (_resume_hover) {
        event_perform_object(obj_resume, ev_other, ev_user0);
    }
}
