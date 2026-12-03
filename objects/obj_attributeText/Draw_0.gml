// Draw info text in appropriate UI box. 
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(255, 120, 0));

draw_text_ext_transformed(
    x,
    y,
    !is_undefined(obj_battleController.hoveredStats)
        ? obj_battleController.hoveredStats
        : "",
    -1, 
    1200, // Max width of text
    1, // X scale of text
    1, // Y scale of text
    0 // Rotation
);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_white);