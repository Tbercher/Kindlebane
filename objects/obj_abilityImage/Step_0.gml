if (instance_exists(obj_battleController) && !is_undefined(obj_battleController.abilitySelected) && obj_battleController.abilitySelected.instance != id){
		selected = false;
	}

if (is_undefined(obj_battleController.characterSelected)){
	ability = undefined;
	info = undefined;
	sprite_index = obj_gameInfo.abilitySprites.nonSpecific;
	clickable = false;
}

if (!is_undefined(ability)){
	var _tutorial_allows_ultimate = instance_exists(obj_battleTutorial)
		&& obj_battleTutorial.active
		&& obj_battleTutorial.tutorial_phase == "kindling"
		&& variable_struct_exists(ability, "isUltimate")
		&& ability.isUltimate;

	var _tutorial_selecting_ultimate = instance_exists(obj_battleTutorial)
		&& obj_battleTutorial.active
		&& obj_battleTutorial.tutorial_phase == "kindling";

	if (_tutorial_selecting_ultimate) {
		clickable = _tutorial_allows_ultimate;
		hasLockShowing = false;
	}
	else if (ability.cost > obj_gameInfo.kindling){
		clickable = false;
		hasLockShowing = true;
	} else {
		hasLockShowing = false;
	}
}