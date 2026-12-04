switch (room) {
    case main_menu_room:
        play_music(main_menu_music, 1.0);
        break;

    case battle_room:
        if (instance_exists(obj_gameInfo) && obj_gameInfo.currentVillage == "boss") {
            play_music(final_boss_music, 0.25); // Replace with your boss battle track
        } else {
            play_music(combat_music, 0.25);
        }
        break;

    case narrative_room:
        if (instance_exists(obj_gameInfo)) {
            switch (obj_gameInfo.currentVillage) {
                case "stonehearth": play_music(stonehearth, 1.0); break;
                case "loamvale":    play_music(loamvale, 1.0); break;
                case "lawhold":     play_music(lawhold, 1.0); break;
                case "lumenhall":   play_music(lumenhall, 1.0); break;
                default:            play_music(main_menu_music, 1.0); break;
            }
        }
        break;

    default:
        play_music(noone);
        break;
}