if (pause_open || pause_to_menu) exit;

// Battle room cheats 
if (room == battle_room){

    // Toggle lowered defense for all enemies
    if (keyboard_check_pressed(ord("E"))){
        for (var i = 0; i < array_length(obj_battleController.village.team); i++){
            var enemy = obj_battleController.village.team[i];
            if (enemy != undefined){
                if (enemy.instance.loweredDefenseTurns > 0){
                    enemy.instance.loweredDefenseTurns = 0;
                }
                else{
                    enemy.instance.loweredDefenseTurns = 100;
                }
            }
        }
    }

    // Deliver fatal damage to one random enemy
    if (keyboard_check_pressed(ord("D"))){
        var enemies = obj_battleController.village.team;
        var validEnemies = [];
        for (var i = 0; i < array_length(enemies); i++){
            if (enemies[i] != undefined){
                array_push(validEnemies, enemies[i]);
            }
        }
        if (array_length(validEnemies) > 0){
            var randomEnemy = validEnemies[irandom(array_length(validEnemies) - 1)];
            if (randomEnemy != undefined){
                randomEnemy.instance.newHealth = 0;
            }
        }
    }

    // Skip a player turn
    if (keyboard_check_pressed(ord("S"))){
        if (obj_battleController.isPlayerTurn){
            recklesslyHandleSkippedTurn();
        }
    }

    // Toggle immediate AI turns
    if (keyboard_check_pressed(ord("A"))){
        obj_battleController.aiTurnSelectionTimer = (obj_battleController.aiTurnSelectionTimer == 1) ? obj_battleController.historicalAITurnSelectionTimer : 1;
        obj_battleController.aiTurnDecisionTimer = (obj_battleController.aiTurnDecisionTimer == 1) ? obj_battleController.historicalAITurnDecisionTimer : 1;
    }

    // Toggle fake AI attacks
    if (keyboard_check_pressed(ord("K"))){
        obj_battleController.skipAITurns = !obj_battleController.skipAITurns;
    }

    if (keyboard_check_pressed(ord("R"))){
        room_restart();
    }

    // Enable invincibility for player characters
    if (keyboard_check_pressed(ord("I"))){
        for (var i = 0; i < array_length(obj_battleController.playerTeam.members); i++){
            var player = obj_battleController.playerTeam.members[i];
            if (player != undefined){
                player.instance.defense = 9999;
                player.instance.magicDefense = 9999;
                player.instance.historicalDefense = 9999;
                player.instance.historicalMagicDefense = 9999;
            }
        }
    }

    // Enable invincibility for enemy characters
    if (keyboard_check_pressed(ord("N"))){
        for (var i = 0; i < array_length(obj_battleController.village.team); i++){
            var enemy = obj_battleController.village.team[i];
            if (enemy != undefined){
                enemy.instance.defense = 9999;
                enemy.instance.magicDefense = 9999;
                enemy.instance.historicalDefense = 9999;
                enemy.instance.historicalMagicDefense = 9999;
            }
        }
    }

    // Drop all player character health to half
    if (keyboard_check_pressed(ord("H"))){
        for (var i = 0; i < array_length(obj_battleController.playerTeam.members); i++){
            var player = obj_battleController.playerTeam.members[i];
            if (player != undefined){
                player.instance.newHealth = floor(player.myHealth / 2);
            }
        }
    }

    // Automatic win
    if (keyboard_check_pressed(ord("W"))){
        for (var i = 0; i < array_length(obj_battleController.village.team); i++){
            var enemy = obj_battleController.village.team[i];
            if (enemy != undefined){
                enemy.instance.newHealth = 0;
            }
        }
    }

    // Automatic loss
    if (keyboard_check_pressed(ord("L"))){
        for (var i = 0; i < array_length(obj_battleController.playerTeam.members); i++){
            var player = obj_battleController.playerTeam.members[i];
            if (player != undefined){
                player.instance.newHealth = 0;
            }
        }
    }
}

// General cheats
// Unlock all non-boss villages on the map
if (keyboard_check_pressed(ord("U"))){
    if (!variable_global_exists("levels")){
        init_level_data();
    }

    var _all_villages_unlocked = true;

    for (var i = 0; i < array_length(global.levels); i++){
        if (!global.levels[i].is_boss
        && global.levels[i].state == LevelState.LOCKED){
            _all_villages_unlocked = false;
            break;
        }
    }

    if (!_all_villages_unlocked){
        for (var i = 0; i < array_length(global.levels); i++){
            if (!global.levels[i].is_boss){
                global.levels[i].state = LevelState.AVAILABLE;
            }
        }

        show_debug_message("Cheat: all non-boss villages unlocked");
    }
    else {
        for (var i = 0; i < array_length(global.levels); i++){
            if (global.levels[i].is_boss){
                global.levels[i].state = LevelState.AVAILABLE;
            }
        }

        show_debug_message("Cheat: boss village unlocked");
    }
}

// Next room
if (keyboard_check_pressed(ord("T"))){
    if (room_exists(room_next(room))){
        room_goto_next();
    }
}
