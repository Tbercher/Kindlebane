event_inherited();

if (instance_exists(obj_gameInfo) && obj_gameInfo.currentVillage == "boss") {
    room_goto(credits_room);
}
else {
    room_goto(narrative_room);
}

