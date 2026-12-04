x = (display_get_gui_width() - 200) * 0.5;
y = display_get_gui_height() * 0.5 + 30;
var bw = 200;
var bh = 40;
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
var hover = (mx >= x && mx <= x + bw &&
             my >= y && my <= y + bh);

if (hover && mouse_check_button_pressed(mb_left)) {
    var fs = !window_get_fullscreen();
    window_set_fullscreen(fs);
}
