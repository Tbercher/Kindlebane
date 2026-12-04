draw_set_color(c_grey);
draw_rectangle(x, y, x + slider_width, y + 8, false);

var knob_x = x + (slider_value * slider_width);
draw_set_color(make_color_rgb(197, 145, 71));
draw_circle(knob_x, y + 4, 12, false);

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_text(x + slider_width * 0.5, y - 20, "Volume");

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_self();