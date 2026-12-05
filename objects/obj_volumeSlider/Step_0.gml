if (!visible) exit;

// Always center horizontally in GUI space
x = (display_get_gui_width() - slider_width) * 0.5;
y = display_get_gui_height() * slider_y_ratio + slider_y_offset;

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

// Knob position
var knob_x = x + (slider_value * slider_width);
var knob_y = y + 4;
var knob_radius = 12; // Matches the drawn circle radius

var over_knob = point_distance(mx, my, knob_x, knob_y) <= knob_radius;
var over_bar = (mx >= x && mx <= x + slider_width &&
                my >= y && my <= y + 8);

if (mouse_check_button(mb_left) && (over_knob || over_bar)) {
    var local_x = clamp(mx - x, 0, slider_width);
    slider_value = local_x / slider_width;
    global.volume = slider_value;
    audio_master_gain(global.volume);
}