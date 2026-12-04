var _center_x = room_width * 0.5;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Optional: uncomment and set your game's font
// draw_set_font(fnt_yourFont);

for (var i = 0; i < array_length(credits_lines); i++) {
    var _line = credits_lines[i];
    if (_line.type == "space") continue;

    var _y = scroll_y + _line.y_offset;

    // Skip drawing lines that are off-screen
    if (_y < -80 || _y > room_height + 80) continue;

    switch (_line.type) {
        case "title":
            draw_set_color(make_color_rgb(255, 190, 90));
            draw_text_transformed(_center_x, _y, _line.text, 3.0, 3.0, 0);
            break;

        case "header":
            draw_set_color(make_color_rgb(230, 210, 175));
            draw_text_transformed(_center_x, _y, _line.text, 1.9, 1.9, 0);
            break;

        case "name":
            draw_set_color(c_white);
            draw_text_transformed(_center_x, _y, _line.text, 1.45, 1.45, 0);
            break;

        case "sub":
            draw_set_color(c_ltgray);
            draw_text_transformed(_center_x, _y, _line.text, 1.2, 1.2, 0);
            break;

        case "license":
            draw_set_color(make_color_rgb(210, 210, 210));
            draw_text_transformed(_center_x, _y, _line.text, 1.1, 1.1, 0);
            break;
    }
}

// Reset draw state
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);