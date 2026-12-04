if (!active || !instance_exists(obj_battleController)) {
    exit;
}

if (obj_battleController.hasWon == true) {
    active = false;
    exit;
}

if (tutorial_phase == "fight") {
    fight_timer--;

    if (fight_timer <= 0) {
        active = false;
    }

    exit;
}

if (ai_turn_started) {
    if (obj_battleController.isPlayerTurn) {
        if (tutorial_phase == "ai_turn") {
            tutorial_phase = "kindling";
            ultimate_selected = false;
            ai_turn_started = false;
            kindling_fade = 0;
            obj_gameInfo.kindling = 100;

            if (instance_exists(obj_kindlingMeter)) {
                obj_kindlingMeter.visible = true;
            }
        }
    }
    else {
        tutorial_phase = "ai_turn";
    }
    exit;
}

if (tutorial_phase == "kindling"
    || tutorial_phase == "kindling_target"
    || tutorial_phase == "kindling_confirm") {
    if (tutorial_phase == "kindling") {
        kindling_fade = min(1, kindling_fade + (1 / max(1, room_speed / 2)));

        if (!is_undefined(obj_battleController.abilitySelected)) {
            var _selected_is_ultimate = variable_struct_exists(
                obj_battleController.abilitySelected,
                "isUltimate"
            ) && obj_battleController.abilitySelected.isUltimate;

            if (_selected_is_ultimate) {
                ultimate_selected = true;
                tutorial_phase = "kindling_target";
            }
            else {
                if (variable_struct_exists(obj_battleController.abilitySelected, "instance")
                    && instance_exists(obj_battleController.abilitySelected.instance)) {
                    obj_battleController.abilitySelected.instance.selected = false;
                }
                obj_battleController.abilitySelected = undefined;
            }
        }
    }

    if (tutorial_phase == "kindling_target"
        && is_undefined(obj_battleController.enemySelected)) {
        // Wait for the player to select an enemy.
    }
    else if (tutorial_phase == "kindling_target") {
        tutorial_phase = "kindling_confirm";
    }
    else if (tutorial_phase == "kindling_confirm"
        && is_undefined(obj_battleController.enemySelected)) {
        tutorial_phase = "kindling_target";
    }

    if (ultimate_selected && !obj_battleController.isPlayerTurn) {
        obj_gameInfo.kindling = 100;
        tutorial_phase = "fight";
        fight_timer = max(1, room_speed * 2);
    }

    if (tutorial_phase != "fight") {
        exit;
    }

    exit;
}

if (!obj_battleController.isPlayerTurn) {
    ai_turn_started = true;
    tutorial_phase = "ai_turn";
}
else if (is_undefined(obj_battleController.abilitySelected)) {
    tutorial_phase = "choose_ability";
}
else if (is_undefined(obj_battleController.enemySelected)) {
    tutorial_phase = "choose_target";
}
else {
    tutorial_phase = "confirm";
}