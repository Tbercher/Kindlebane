// Inherit the parent event
event_inherited();

if (room == battle_room) {
    if (instance_exists(obj_cheatcodes)) {
        obj_cheatcodes.open_pause(true);
    }
    else {
        show_debug_message("Cannot confirm return to main menu: obj_cheatcodes is missing.");
    }
}
else {
    room_goto(main_menu_room);
}

