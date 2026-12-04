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
                slot.visible = false;
                continue; // Skip if the slot number exceeds the number of player team members
            }
            slot.visible = true;
            var sourceCharacter = obj_battleController.playerTeam.members[slotNumber - 1];
            character = variable_clone(sourceCharacter);
            obj_battleController.playerTeam.members[slotNumber - 1] = character; // Update the player team member with the cloned character
        } else {
            if (slotNumber > array_length(obj_battleController.village.team)) {
                slot.visible = false;
                continue; // Skip if the slot number exceeds the number of enemies in the current village
            }
            slot.visible = true;
            var sourceCharacter = obj_battleController.village.team[slotNumber - 1];
            character = variable_clone(sourceCharacter);
            obj_battleController.village.team[slotNumber - 1] = character; // Update the village team member with the cloned character
        }
		var isBoss = variable_struct_exists(character, "isBoss") && character.isBoss;

        var targetHeight = isBoss ? 650 : 350; // Boss height vs normal height (350)
        var widthStretch = isBoss ? 1.2 : 1.0; // Set to 1.0 if you don't want horizontal stretch
        var offsetX = isBoss ? 150 : 0;        // Shifts boss right to center over the 4 enemy slots (set to 0 if Slot 1 is already where you want it)

        var scale = targetHeight / sprite_get_height(character.sprite);
        var spawnX = slot.x + offsetX;
        var spawnY = slot.y - ((sprite_get_height(character.sprite) * scale) / 2);
        slot.x = spawnX;

        // Spawn a character at the slot's position
        var characterInstance = instance_create_layer(spawnX, spawnY, "NonBaseObjects", obj_character, {
            character: character,
            slot: slot
        });

        // Scale characters to the correct size
        characterInstance.image_xscale = scale * widthStretch;
        characterInstance.image_yscale = scale;
        if (character.className == "Woodsman"){
            slot.image_xscale *= 1.5;
        }
        else if (character.className == "Apprentice"){
            slot.image_xscale *= 1.10;
        }
        character.instance = characterInstance;
        characterInstance.isEnemy = isEnemy;
    }
}