var _dx = 0;
var _dy = gui_h * 0.6;
var _boxw = gui_w;
var _boxh = gui_h - _dy;

draw_sprite_stretched(spr_box1, 0, _dx, _dy, _boxw, _boxh);
_dx += 16;
_dy += 16;

draw_set_font(Font1Large);

var _name = messages[current_message].name;
draw_text(_dx, _dy, _name);

_dy += 40;

draw_text_ext(_dx, _dy, draw_message, -1, _boxw - _dx * 2);

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(gui_w * 0.25, gui_h - 36, "Press SPACE to continue");
draw_text(gui_w * 0.75, gui_h - 36, "Press S to skip");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
