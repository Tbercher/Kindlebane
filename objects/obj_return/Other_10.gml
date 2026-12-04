window_set_cursor(cr_default);

if (hasNarrativeSceneRemaining()) {
    room_goto(narrative_room);
}
else {
    room_goto(map_room);
}