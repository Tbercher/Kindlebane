// Don't allow clicking while the player marker is already walking
if (instance_exists(obj_mapPlayer) && obj_mapPlayer.is_moving) exit;

var _data = global.levels[level_id];
if (_data.state != LevelState.AVAILABLE) exit;

// Case 1: Already standing on this available node (e.g., Loamvale at game start)
if (level_id == global.current_level) {
	if (instance_exists(obj_gameInfo)) {
		obj_gameInfo.currentVillage = _data.village_key;
	}
	room_goto(battle_room); // Replace with your exact battle room name if different
	exit;
}

// Case 2: Move to a different available node, then enter battle on arrival
if (move_to_level(level_id)) {
	if (instance_exists(obj_mapPlayer)) {
		obj_mapPlayer.move_to(x, y, true);
	} else {
		room_goto(battle_room);
	}
}