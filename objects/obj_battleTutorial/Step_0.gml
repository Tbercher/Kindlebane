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
            tutorial_phase = "fight";
            fight_timer = max(1, room_speed * 2);
        }
    }
    else {
        tutorial_phase = "ai_turn";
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