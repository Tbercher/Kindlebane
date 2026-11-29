// Snap player marker onto whichever node matches global.current_level
var _current = global.current_level;
with (obj_mapNode) {
	if (level_id == _current) {
		other.x = x + other.offset_x;
		other.y = y + other.offset_y;
		other.target_x = other.x;
		other.target_y = other.y;
		break;
	}
}