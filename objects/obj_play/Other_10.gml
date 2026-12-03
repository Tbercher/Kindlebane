// Inherit the parent event
event_inherited();

// If next room exists go to it
var _next_room = room_next(room);
if (room_exists(_next_room)) {
    room_goto(_next_room);
}