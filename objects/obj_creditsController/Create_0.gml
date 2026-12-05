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

draw_set_font(Font1Large);

var _size_factor = 0.7;
var _offset = 0;
var _previous_height = 0;
var _previous_spacing = 0;
for (var i = 0; i < array_length(credits_lines); i++) {
    var _line = credits_lines[i];
    if (_line.type == "space") {
        _offset += 50 * _size_factor;
        continue;
    }

    switch (_line.type) {
        case "title":   _line.scale = 3.0;  _line.spacing = 110; break;
        case "header":  _line.scale = 1.9;  _line.spacing = 65;  break;
        case "name":    _line.scale = 1.45; _line.spacing = 48;  break;
        case "sub":     _line.scale = 1.2;  _line.spacing = 44;  break;
        case "license": _line.scale = 1.1;  _line.spacing = 34;  break;
    }
    _line.scale *= 0.9 * _size_factor;
    _line.spacing *= _size_factor;
    _line.height = string_height(_line.text) * _line.scale;
    if (_previous_spacing > 0) {
        _offset += max(_previous_spacing, (_previous_height + _line.height) * 0.5 + 12 * _size_factor);
    }
    _line.y_offset = _offset;
    _previous_height = _line.height;
    _previous_spacing = _line.spacing;
}
total_height = _offset + _previous_height * 0.5;
draw_set_font(-1);