is_hovered = position_meeting(mouse_x, mouse_y, id);

var _hovered_node = instance_position(mouse_x, mouse_y, obj_mapNode);
if (_hovered_node == noone) {
    window_set_cursor(cr_default);
} else {
    var _hovered_data = global.levels[_hovered_node.level_id];
    window_set_cursor(
        _hovered_data.state == LevelState.AVAILABLE
        ? cr_handpoint
        : cr_default
    );
}