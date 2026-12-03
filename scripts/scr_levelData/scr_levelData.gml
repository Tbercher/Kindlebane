/// scr_levelData

enum LevelState {
	LOCKED,
	AVAILABLE,
	COMPLETED
}

function init_level_data() {
	global.levels = [
		{
			id: 0,
			name: "Stonehearth",
			village_key: "stonehearth",
			state: LevelState.AVAILABLE,
			is_boss: false
		},
		{
			id: 1,
			name: "Loamvale",
			village_key: "loamvale",
			state: LevelState.LOCKED,
			is_boss: false
		},
		{
			id: 2,
			name: "Lawhold",
			village_key: "lawhold",
			state: LevelState.LOCKED,
			is_boss: false
		},
		{
			id: 3,
			name: "Lumenhall",
			village_key: "lumenhall",
			state: LevelState.LOCKED,
			is_boss: false
		},
		{
			id: 4,
			name: "Boss Lair",
			village_key: "boss",
			state: LevelState.LOCKED,
			is_boss: true
		}
	];

	global.current_level = 0; // Stonehearth
}

/// @desc Returns true only if the player is allowed to move to _target_id.
function can_select_level(_target_id) {
	if (_target_id < 0 || _target_id >= array_length(global.levels)) return false;
	if (_target_id == global.current_level) return false;
	return (global.levels[_target_id].state == LevelState.AVAILABLE);
}

/// @desc Moves player to _target_id and syncs obj_gameInfo.currentVillage.
function move_to_level(_target_id) {
	if (!can_select_level(_target_id)) return false;

	global.current_level = _target_id;

	if (instance_exists(obj_gameInfo)) {
		obj_gameInfo.currentVillage = global.levels[_target_id].village_key;
	}

	return true;
}

/// @desc Returns the current village's data.
function getCurrentVillageData()
{
    if (!instance_exists(obj_gameInfo))
    {
        return undefined;
    }

    return obj_gameInfo.villages[$ obj_gameInfo.currentVillage];
}


/// @desc Returns true when all 4 villages (Loamvale, Stonehearth, Lawhold, Lumenhall) are COMPLETED.
function all_villages_completed() {
	for (var i = 0; i < array_length(global.levels); i++) {
		if (!global.levels[i].is_boss && global.levels[i].state != LevelState.COMPLETED) {
			return false;
		}
	}
	return true;
}

/// @desc Marks a level COMPLETED, syncs obj_gameInfo.villages, and unlocks the next valid levels.
function complete_level(_level_id) {
	global.levels[_level_id].state = LevelState.COMPLETED;

	// Sync conquered flag inside obj_gameInfo.villages
	if (instance_exists(obj_gameInfo)) {
		var _key = global.levels[_level_id].village_key;
		if (variable_struct_exists(obj_gameInfo.villages, _key)) {
			obj_gameInfo.villages[$ _key].conquered = true;
		}
	}

	// Beating Tutorial (Loamvale, id 0) unlocks Stonehearth, Lawhold, and Lumenhall
	if (_level_id == 0) {
		for (var i = 0; i < array_length(global.levels); i++) {
			if (!global.levels[i].is_boss && global.levels[i].state == LevelState.LOCKED) {
				global.levels[i].state = LevelState.AVAILABLE;
			}
		}
	}

	// Beating all 4 villages unlocks the Boss Lair (id 4)
	if (all_villages_completed()) {
		for (var i = 0; i < array_length(global.levels); i++) {
			if (global.levels[i].is_boss && global.levels[i].state == LevelState.LOCKED) {
				global.levels[i].state = LevelState.AVAILABLE;
			}
		}
	}
}