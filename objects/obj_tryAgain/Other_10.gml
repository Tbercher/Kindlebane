if (instance_exists(obj_battleController)
    && !is_undefined(obj_battleController.kindling_before_battle)) {
    obj_gameInfo.kindling = obj_battleController.kindling_before_battle;
}

obj_gameInfo.kindling_reward_message = false;
room_restart();