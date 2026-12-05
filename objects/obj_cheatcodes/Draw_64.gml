if (!pause_open) exit;

var _gui_width = display_get_gui_width();
var _gui_height = display_get_gui_height();
var _scale = pause_button_scale();

draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, _gui_width, _gui_height, false);
draw_set_color(c_white);

if (pause_confirm) {
    var _yes_hover = pause_confirm_hovered(true);
    var _no_hover = pause_confirm_hovered(false);
    window_set_cursor((_yes_hover || _no_hover) ? cr_handpoint : cr_default);

    draw_set_font(Font1Large);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(_gui_width * 0.5, _gui_height * 0.43, "Return to the main menu?");

    var _confirm_scale = min(_gui_width / 1920, _gui_height / 1080);
    for (var _i = 0; _i < 2; _i++) {
        var _x = _gui_width * (_i == 0 ? 0.43 : 0.57);
        var _y = _gui_height * 0.58;
        draw_set_color(make_color_rgb(197, 145, 71));
        draw_rectangle(_x - 90 * _confirm_scale, _y - 35 * _confirm_scale,
            _x + 90 * _confirm_scale, _y + 35 * _confirm_scale, true);
        draw_set_color(c_white);
        draw_text(_x, _y, _i == 0 ? "Yes" : "No");
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1);
    exit;
}

var _fullscreen_sprite = window_get_fullscreen() ? spr_fullscreenOff : spr_fullscreenOn;
var _hovered = pause_button_hovered(_fullscreen_sprite, 0)
    || pause_button_hovered(spr_mainMenu, 1)
    || pause_button_hovered(spr_resume, 2);
window_set_cursor(_hovered ? cr_handpoint : cr_default);
draw_sprite_ext(_fullscreen_sprite, 0, _gui_width * 0.5, pause_button_y(0), _scale, _scale, 0, c_white, 1);
draw_sprite_ext(spr_mainMenu, 0, _gui_width * 0.5, pause_button_y(1), _scale, _scale, 0, c_white, 1);
draw_sprite_ext(spr_resume, 0, _gui_width * 0.5, pause_button_y(2), _scale, _scale, 0, c_white, 1);
