gpu_set_texfilter(true);
function spawnCharacters(){
    if (!instance_exists(obj_slotNumber)){
		return; 
	}
    var count = instance_number(obj_slotNumber);
    for (var i = 0; i < count; i++){
        var slot = instance_find(obj_slotNumber, i);
        var slotNumber = slot.number
        var isEnemy = slot.isEnemy;

        var character;
        // Find the character corresponding to the slot number
        if (!isEnemy){
            if (slotNumber > array_length(obj_battleController.playerTeam.members)) {
                continue; // Skip if the slot number exceeds the number of player team members
            }
            var sourceCharacter = obj_battleController.playerTeam.members[slotNumber - 1];
            character = variable_clone(sourceCharacter);
            obj_battleController.playerTeam.members[slotNumber - 1] = character; // Update the player team member with the cloned character
        } else {
            if (slotNumber > array_length(obj_battleController.village.team)) {
                continue; // Skip if the slot number exceeds the number of enemies in the current village
            }
            var sourceCharacter = obj_battleController.village.team[slotNumber - 1];
            character = variable_clone(sourceCharacter);
            obj_battleController.village.team[slotNumber - 1] = character; // Update the village team member with the cloned character
        }
        var targetHeight = 350; //160 was the old resolution
        var scale = targetHeight / sprite_get_height(character.sprite);
        // Spawn a character at the slot's position
        var characterInstance = instance_create_layer(slot.x, slot.y - ((sprite_get_height(character.sprite) * scale) / 2), "NonBaseObjects", obj_character, {
            character: character,
            slot: slot
        });
		//Scale characters to the correct size.
        characterInstance.image_xscale = scale;
        characterInstance.image_yscale = scale;
        character.instance = characterInstance;
        characterInstance.isEnemy = isEnemy;
    }
}