// Yo

// Draw info text in appropriate UI box. 
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(255, 120, 0));

draw_set_font(Font1Large)
draw_text_ext_transformed(x, y, !is_undefined(obj_battleController.hoveredInfo) ? 
obj_battleController.hoveredInfo : 
"",
-1, //Default line spacing
 1000, //Max width of text box
 .75, // X scale of text
 .75, // Y scale of text
 0 // Rotation
);
draw_set_font(-1); // Reset to default font after drawing info text
draw_set_color(c_white);


/*draw_text_ext_transformed(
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
*/

draw_set_halign(fa_left);
draw_set_valign(fa_top);