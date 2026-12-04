draw_self();

draw_set_color(make_color_rgb(197, 145, 71));
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text(
    x,
    y + (sprite_get_height(sprite_index) * image_yscale * 0.12) + 18,
    "Kindling: " + string(obj_gameInfo.kindling)
);

if (instance_exists(obj_battleController)
    && obj_battleController.hasWon
    && obj_gameInfo.kindling_reward_message) {
    draw_text(
        x,
        y + (sprite_get_height(sprite_index) * image_yscale * 0.12) + 42,
        "Kindling increased!"
    );
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);