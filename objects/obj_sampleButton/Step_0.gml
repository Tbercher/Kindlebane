if (instance_exists(obj_battleController) && !is_undefined(obj_battleController.characterSelected) && !is_undefined(obj_battleController.abilitySelected)){
    // If a character and ability are selected, show reset box
    visible = true;
    clickable = true;
}
else{
    visible = false;
    clickable = false;
}