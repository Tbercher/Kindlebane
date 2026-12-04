active = instance_exists(obj_gameInfo)
    && obj_gameInfo.currentVillage == "stonehearth";
ai_turn_started = false;
fight_timer = 0;
tutorial_phase = "choose_ability";
ultimate_selected = false;
kindling_fade = 0;

if (active) {
    obj_gameInfo.kindling = 0;

    if (instance_exists(obj_kindlingMeter)) {
        obj_kindlingMeter.visible = false;
    }
}