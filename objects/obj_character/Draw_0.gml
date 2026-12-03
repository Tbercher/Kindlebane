// If the character is clickable and not being hovered over and not already selected, draw a pulsing effect to indicate interactivity
if (clickable && !hovered && !selected){
    draw_self();

    var pulse = 0.15 + ((sin(current_time / 400) + 1) * 0.5) * 0.35;

    gpu_set_blendmode(bm_add);

	draw_sprite_ext(
    sprite_index, 
    image_index,  
    x,            
    y,            
    image_xscale,  
    image_yscale, 
    image_angle,   
    c_white,      // Color tint
    pulse         // Alpha/opacity: 1 = fully visible
	);

    gpu_set_blendmode(bm_normal);
}
else{
	draw_self()	
}

// If the character is selected and it is an enemy, draw a circle to indicate selection
if (selected){
    var isAttackingAI = !obj_battleController.isPlayerTurn && isEnemy;

    if (!obj_battleController.isPlayerTurn && isEnemy){
        aiAttackCharacter = obj_battleController.village.team[obj_battleController.enemyTurnSlot].instance.character;
    }



    var ring_color = ((isEnemy || !obj_battleController.isPlayerTurn) && !isAttackingAI) ? c_red : c_orange;
    var ring_y = y + 115 * 1.43;
    var pulse = 2 + sin(current_time / 180);

    draw_set_color(ring_color);
    draw_set_alpha(0.35);
    draw_ellipse(x - 70 - pulse, ring_y - 16, x + 70 + pulse, ring_y + 16, true);
    

    draw_set_alpha(0.8);
    draw_ellipse(x - 64, ring_y - 12, x + 64, ring_y + 12, true);

    draw_set_color(c_white);
    draw_set_alpha(1);

    gpu_set_blendmode(bm_normal);

}

var character_top_y = y - 175;
var bar_width = 80;
var bar_height = 8;
var bar_gap = 16;
var bar_x = x - bar_width / 2;
var bar_y = character_top_y;

//Draw the damage value if an ability and enemy are selected
if (selected || hasNeighborSelected){

    // Get neighbors to draw the spray damage if applicable
    
    
    if (!is_undefined(obj_battleController.abilitySelected)
    && !is_undefined(obj_battleController.enemySelected)
    && !is_undefined(obj_battleController.characterSelected)
    && (isEnemy || (!obj_battleController.isPlayerTurn && !isEnemy))
    ){
        var ability = obj_battleController.abilitySelected;
        var enemy = obj_battleController.enemySelected;
        var damage = 0;
        var attacker = obj_battleController.characterSelected;
        var defender = character;

        if (hasNeighborSelected){
            damage = calculateSprayDamage(ability, attacker, defender);
        }
        else {
            damage = calculateDamage(ability, attacker, defender, attacker.instance.attackBuff).damage;
        }
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        draw_text(x, bar_y + bar_height + bar_gap, "Damage: " + string(damage));

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}

if (stunnedRounds > 0){
    var stunPulse = 0.2 + ((sin(current_time / 180) + 1) * 0.5) * 0.35;

    gpu_set_blendmode(bm_add);
    draw_sprite_ext(
        sprite_index,
        image_index,
        x,
        y,
        image_xscale,
        image_yscale,
        image_angle,
        c_aqua,
        stunPulse
    );
    gpu_set_blendmode(bm_normal);
}

if (cursedRounds > 0){
    var cursePulse = 0.2 + ((sin(current_time / 180) + 1) * 0.5) * 0.35;

    gpu_set_blendmode(bm_subtract);
    draw_sprite_ext(
        sprite_index,
        image_index,
        x,
        y,
        image_xscale,
        image_yscale,
        image_angle,
        c_purple,
        cursePulse
    );
    gpu_set_blendmode(bm_normal);
}

// Draw Health Bar
var health_percent = clamp((newHealth / character.myHealth) * 100, 0, 100);

draw_healthbar(
    bar_x,
    bar_y,
    bar_x + bar_width,
    bar_y + bar_height,
    health_percent,
    c_black,
    c_red,
    c_lime,
    0,
    true,
    true
);

if (statusPopupTimer > 0 && statusPopupText != ""){
    var popupDuration = max(room_speed, 1);
    var popupProgress = 1 - (statusPopupTimer / popupDuration);
    var popupAlpha = 1;

    if (popupProgress > 0.6){
        popupAlpha = 1 - ((popupProgress - 0.6) / 0.4);
    }

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(statusPopupColor);
    draw_set_alpha(popupAlpha);
    draw_text(x, character_top_y - 30 - (popupProgress * 25), statusPopupText);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}