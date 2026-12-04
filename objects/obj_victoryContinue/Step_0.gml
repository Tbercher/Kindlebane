var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _half_width = sprite_width * base_scale * 0.5;
var _half_height = sprite_height * base_scale * 0.5;
var _hover = point_in_rectangle(
    _mx,
    _my,
    x - _half_width,
    y - _half_height,
    x + _half_width,
    y + _half_height
);

target_scale = _hover ? 1 + hover_amount : 1;
scale = lerp(scale, target_scale, hover_speed);
image_xscale = base_scale * scale;
image_yscale = base_scale * scale;

if (_hover && mouse_check_button_pressed(mb_left)) {
    if (hasNarrativeSceneRemaining()) {
        room_goto(narrative_room);
    }
    else {
        room_goto(map_room);
    }
}