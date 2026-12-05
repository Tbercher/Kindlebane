var _center_x = room_width * 0.5;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(Font1Large);

for (var i = 0; i < array_length(credits_lines); i++) {
    var _line = credits_lines[i];
    if (_line.type == "space") continue;

    var _y = scroll_y + _line.y_offset;

    // Skip drawing lines that are off-screen
    if (_y + _line.height * 0.5 < 0 || _y - _line.height * 0.5 > room_height) continue;

    switch (_line.type) {
        case "title":
            draw_set_color(make_color_rgb(255, 190, 90));
            break;

        case "header":
            draw_set_color(make_color_rgb(230, 210, 175));
            break;

        case "name":
            draw_set_color(c_white);
            break;

        case "sub":
            draw_set_color(c_ltgray);
            break;

        case "license":
            draw_set_color(make_color_rgb(210, 210, 210));
            break;
    }
    draw_text_transformed(_center_x, _y, _line.text, _line.scale, _line.scale, 0);
}

// Reset draw state
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_font(-1);