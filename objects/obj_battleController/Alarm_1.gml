if (!is_undefined(hasWon)) {
    exit;
}

var enemyTeamSize = array_length(obj_battleController.village.team);
var playerTeamSize = array_length(obj_battleController.playerTeam.members);

if (enemyTeamSize <= 0) {
    hasWon = true;
    aiTurnStarted = false;
    exit;
}

if (playerTeamSize <= 0) {
    hasWon = false;
    aiTurnStarted = false;
    exit;
}

obj_battleController.enemyTurnSlot = clamp(obj_battleController.enemyTurnSlot, 0, enemyTeamSize - 1);
var characterInstance = obj_battleController.village.team[obj_battleController.enemyTurnSlot].instance;

if (!instance_exists(characterInstance)) {
    obj_battleController.isPlayerTurn = true;
    obj_battleController.aiTurnStarted = false;
    exit;
}

if (!handleSkippedTurn(characterInstance)) {
    // Get all possible damage values for each ability against each enemy
    var highestDamage = 0;
    var bestAbility = undefined;
    var bestPlayerTarget = undefined;
    var character = characterInstance.character;

    for (var abilityIndex = 0; abilityIndex < array_length(character.abilities); abilityIndex++) {
        var ability = character.abilities[abilityIndex];
        for (var enemyIndex = 0; enemyIndex < array_length(obj_battleController.playerTeam.members); enemyIndex++) {
            var enemy = obj_battleController.playerTeam.members[enemyIndex];
            if (characterInstance.isTaunted
                && instance_exists(characterInstance.tauntor)
                && enemy.instance != characterInstance.tauntor) {
                continue;
            }
            var damage = calculateDamage(ability, character, enemy, 1).damage;
            if (damage > highestDamage || is_undefined(bestAbility)) {
                highestDamage = damage;
                bestAbility = ability;
                bestPlayerTarget = enemy;
            }
        }
    }

    if (!is_undefined(bestAbility) && !is_undefined(bestPlayerTarget)) {
        show_debug_message("AI instance: " + string(characterInstance)
            + " taunted: " + string(characterInstance.isTaunted)
            + " tauntor: " + string(characterInstance.tauntor)
            + " chosen target: " + string(bestPlayerTarget.instance));

        if (obj_battleController.skipAITurns){
            bestAbility = {
                name: "Skipped AI Turn",
                cost: 0,
                attack: 0,
                magicAttack: 0,
                spray: 0
            };
        }

        // Execute the best ability against the best target
        handleDamage(bestAbility, character, bestPlayerTarget);
        obj_battleController.enemySelected = bestPlayerTarget;
    }
}

// Handle cleanup that should run after AI turn
handleSpecialAbilityCleanup();

if (instance_exists(characterInstance)) {
    characterInstance.selected = false;
}
obj_battleController.characterSelected = undefined;
obj_battleController.abilitySelected = undefined;
obj_battleController.enemySelected = undefined;
obj_battleController.isPlayerTurn = true;
obj_battleController.aiTurnStarted = false;
obj_battleController.supportedCharacter = undefined;

// Recalculate team sizes after damage/cleanup
playerTeamSize = array_length(obj_battleController.playerTeam.members);
enemyTeamSize = array_length(obj_battleController.village.team);

if (obj_battleController.enemyTurnSlot >= enemyTeamSize - 1) {
    obj_battleController.enemyTurnSlot = 0;
} else {
    obj_battleController.enemyTurnSlot++;
}

if (obj_battleController.playerTurnSlot >= playerTeamSize - 1) {
    obj_battleController.playerTurnSlot = 0;
} else {
    obj_battleController.playerTurnSlot++;
}

if (playerTeamSize <= 0) {
    obj_battleController.hasWon = false;
} else if (enemyTeamSize <= 0) {
    obj_battleController.hasWon = true;
}