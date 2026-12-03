var _data = global.levels[level_id];

// Color-code the node sprite by state
switch (_data.state) {
    case LevelState.LOCKED:
        image_blend = c_dkgray;
        break;

    case LevelState.AVAILABLE:
        image_blend = is_hovered ? c_yellow : c_white;
        break;

    case LevelState.COMPLETED:
        image_blend = c_lime;
        break;
}

draw_self();

// Draw village name
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_set_color(
    _data.state == LevelState.LOCKED
    ? c_gray
    : c_white
);

draw_text(
    x,
    y + ((sprite_height * image_yscale) * 0.5) + 8,
    _data.name
);

// Reset draw state
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);