var displayCondition = !is_undefined(obj_battleController.hasWon);

if (displayCondition) {
	visible = true;

	if (obj_battleController.hasWon) {
		sprite_index = obj_gameInfo.dynamicUISprites.winner;

		if (level_completed) {
			// Click anywhere (or press Space/Enter) to return to the map
			if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)) {
				room_goto(map_room);
			}
		} else {
			// Runs once on the frame you win
			level_completed = true;
			complete_level(global.current_level);

			// Keep obj_gameInfo.villages in sync too
			if (instance_exists(obj_gameInfo)) {
				var _v = obj_gameInfo.currentVillage;
				if (variable_struct_exists(obj_gameInfo.villages, _v)) {
					obj_gameInfo.villages[$ _v].conquered = true;
				}
			}
		}
	} else {
		// Player lost: show the lose screen and stay here
		sprite_index = obj_gameInfo.dynamicUISprites.loser;
	}
} else {
	visible = false;
}