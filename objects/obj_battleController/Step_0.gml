// Perform initialization once other objects have loaded
if (is_undefined(info) && instance_exists(obj_gameInfo)) {
    kindling_before_battle = obj_gameInfo.kindling;
    obj_gameInfo.kindling_reward_message = false;
    info = variable_clone(obj_gameInfo);
    playerTeam = variable_clone(obj_gameInfo.playerTeam);
    village = variable_clone(info.villages[$ obj_gameInfo.currentVillage]);
    spawnCharacters();

    if (obj_gameInfo.currentVillage == "stonehearth"
        && !instance_exists(obj_battleTutorial)) {
        instance_create_layer(0, 0, "NonBaseObjects", obj_battleTutorial);
    }
}

if (!is_undefined(info)) {
    if (is_undefined(hasWon)) {
        if (array_length(village.team) <= 0) {
            hasWon = true;
        } else if (array_length(playerTeam.members) <= 0) {
            hasWon = false;
        }
    }

    playGame();
}