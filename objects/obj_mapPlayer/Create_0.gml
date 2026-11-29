if (!variable_global_exists("levels")) {
	init_level_data();
}

// Adjust these two numbers to position the player icon around each village
// Example: offset_y = -60 stands above the node; offset_x = -60 stands to its left
offset_x = 0;
offset_y = -60;

target_x = x;
target_y = y;
move_speed = 6;
is_moving = false;
enter_on_arrive = false;

move_to = function(_tx, _ty, _enter_battle = true) {
	target_x = _tx + offset_x;
	target_y = _ty + offset_y;
	is_moving = true;
	enter_on_arrive = _enter_battle;
};