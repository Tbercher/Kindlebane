if (!is_moving) exit;

var _dist = point_distance(x, y, target_x, target_y);

if (_dist <= move_speed) {
	x = target_x;
	y = target_y;
	is_moving = false;

	if (enter_on_arrive) {
		enter_on_arrive = false;
		room_goto(battle_room); // Replace with your exact battle room name if different
	}
} else {
	var _dir = point_direction(x, y, target_x, target_y);
	x += lengthdir_x(move_speed, _dir);
	y += lengthdir_y(move_speed, _dir);
}