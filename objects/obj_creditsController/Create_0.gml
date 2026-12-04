window_set_cursor(cr_default);

menu_room_target = main_menu_room;

// Scrolling settings
scroll_speed = 1.6;
fast_scroll_multiplier = 3.5;
scroll_y = room_height + 60;

credits_lines = [
    { text: "KINDLEBANE", type: "title" },
    { text: "", type: "space" },

    { text: "Created By", type: "header" },
    { text: "Trevor Bercher", type: "name" },
    { text: "Josiah Blanding", type: "name" },
    { text: "Alex Hsieh", type: "name" },
    { text: "Sam Lucas", type: "name" },
    { text: "", type: "space" },

    { text: "Audio & Licensing", type: "header" },
    { text: "All music and sound effects via Pixabay (Pixabay Content License)", type: "sub" },
    { text: "", type: "space" },

    { text: "\"Dramatic Orchestral Combat Music Loop\" by Cyberwave-Orchestra", type: "license" },
    { text: "\"Fire Crackling Sound\" by SoundReality", type: "license" },
    { text: "\"Sword Slash and Swing\" by DavidDumaisAudio", type: "license" },
    { text: "\"Sword sound 2\" by Merrick079 (Freesound)", type: "license" },
    { text: "\"Sword Swipes\" by deleted_user_6479820 (Freesound)", type: "license" },
    { text: "\"Sword Stab Flesh (Demo)\" by Olivia_Parker", type: "license" },
    { text: "\"Kick Bright Medium\" by Khoamthanh", type: "license" },
    { text: "\"Combat Voice Charge 2\" by AppleHillStudios", type: "license" },
    { text: "\"Combat Voice Hold The Line\" by AppleHillStudios", type: "license" },
    { text: "\"Mischievous Laugh\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Angry Male Voice - You Stupid Cat!\" by Universfield", type: "license" },
    { text: "\"Lightning Strike\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Fireball Impact\" by KoiRoylers", type: "license" },
    { text: "\"Electric Spell Impact\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Magic Chargeup\" by cribbler (Freesound)", type: "license" },
    { text: "\"Earth Spell Impact\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Hard Punch SFX\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Holy Healing Spell 2 - Mystic Forest Magic\" by TommasoMotteran", type: "license" },
    { text: "\"Dark magic (1)\" by Yodguard", type: "license" },
    { text: "\"Magic Spell\" by Soumages", type: "license" },
    { text: "\"Holy Spell Cast\" by DRAGON-STUDIO", type: "license" },
    { text: "\"monster bite\" by soundmast123 (Freesound)", type: "license" },
    { text: "\"Heavy Boulder Thud\" by DRAGON-STUDIO", type: "license" },
    { text: "\"Dirt Pound\" by Bitbeast (Freesound)", type: "license" },
    { text: "", type: "space" },

    { text: "Thank you for playing!", type: "header" }
];

// Pre-calculate vertical spacing for each line
var _offset = 0;
for (var i = 0; i < array_length(credits_lines); i++) {
    credits_lines[i].y_offset = _offset;
    switch (credits_lines[i].type) {
        case "title":   _offset += 110; break;
        case "header":  _offset += 65;  break;
        case "name":    _offset += 48;  break;
        case "sub":     _offset += 44;  break;
        case "license": _offset += 34;  break;
        case "space":   _offset += 50;  break;
    }
}
total_height = _offset;