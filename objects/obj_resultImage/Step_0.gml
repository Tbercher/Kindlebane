var displayCondition = !is_undefined(obj_battleController.hasWon);

if (displayCondition) {
	visible = true;

	if (obj_battleController.hasWon) {
		sprite_index = obj_gameInfo.dynamicUISprites.winner;

		if (!level_completed) {
			// Runs once on the frame you win
			level_completed = true;
			complete_level(global.current_level);
			obj_gameInfo.kindling = min(100, obj_gameInfo.kindling + 50);
			obj_gameInfo.kindling_reward_message = true;

			// Keep obj_gameInfo.villages in sync too
			if (instance_exists(obj_gameInfo)) {
				var _v = obj_gameInfo.currentVillage;
				if (variable_struct_exists(obj_gameInfo.villages, _v)) {
					obj_gameInfo.villages[$ _v].conquered = true;
				}
			}
		}
	} else {
		// Player lost: show the lose screen and wait for a button.
		sprite_index = obj_gameInfo.dynamicUISprites.loser;
	}
} else {
	visible = false;
}