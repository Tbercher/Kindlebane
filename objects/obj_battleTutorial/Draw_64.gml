if (!active) {
    exit;
}

var _gui_width = display_get_gui_width();
var _gui_height = display_get_gui_height();
var _message = "";

switch (tutorial_phase) {
    case "choose_ability":
        _message = "Tutorial: Choose an ability to use.";
        break;

    case "choose_target":
        _message = "Tutorial: Choose an enemy to target.";
        break;

    case "confirm":
        _message = "Tutorial: Select confirm to use your ability.";
        break;

    case "ai_turn":
        _message = "Tutorial: The enemy is taking its turn.";
        break;

    case "kindling":
        _message = "Tutorial: Kindling is a resource used for ultimate attacks. Select your ultimate.";
        break;

    case "kindling_target":
        _message = "Tutorial: Select an enemy.";
        break;

    case "kindling_confirm":
        _message = "Tutorial: Select confirm to use your ultimate.";
        break;

    case "fight":
        _message = "FIGHT!";
        break;
}

if (_message == "") {
    exit;
}

var _is_kindling_prompt = tutorial_phase == "kindling"
    || tutorial_phase == "kindling_target"
    || tutorial_phase == "kindling_confirm";

if (_is_kindling_prompt) {
    var _ultimate_image = instance_find(obj_abilityImage, 3);

    if (instance_exists(_ultimate_image)) {
        var _image_half_width = _ultimate_image.sprite_width
            * abs(_ultimate_image.image_xscale) + 24;
        var _image_half_height = _ultimate_image.sprite_height
            * abs(_ultimate_image.image_yscale) + 24;
        var _meter = instance_find(obj_kindlingMeter, 0);
        var _meter_half_width = 0;
        var _meter_half_height = 0;
        var _max_darkness = 0.7;

        if (instance_exists(_meter)) {
            _meter_half_width = _meter.sprite_width
                * abs(_meter.image_xscale) + 48;
            _meter_half_height = _meter.sprite_height
                * abs(_meter.image_yscale) * 0.5 + 30;
        }

        if (tutorial_phase == "kindling") {
            var _feather = 36;
            var _meter_feather = 72;
            var _feather_steps = 10;

            draw_set_color(c_black);

            for (var _step = 0; _step < _feather_steps; _step++) {
                var _progress = 1 - (_step / (_feather_steps - 1));
                var _image_width = _image_half_width + (_feather * _progress);
                var _image_height = _image_half_height + (_feather * _progress);
                var _left = _ultimate_image.x - _image_width;
                var _right = _ultimate_image.x + _image_width;
                var _top = _ultimate_image.y - _image_height;
                var _bottom = _ultimate_image.y + _image_height;

                var _layer_alpha = 1 - power(
                    1 - _max_darkness,
                    1 / _feather_steps
                );
                draw_set_alpha(_layer_alpha * kindling_fade);

                if (instance_exists(_meter)) {
                    var _meter_width = _meter_half_width + (_meter_feather * _progress);
                    var _meter_height = _meter_half_height + (_meter_feather * _progress);
                    var _meter_left = _meter.x - _meter_width;
                    var _meter_right = _meter.x + _meter_width;
                    var _meter_top = _meter.y - _meter_height;
                    var _meter_bottom = _meter.y + _meter_height;

                    if (_meter_right > 0 && _meter_left < _left) {
                        draw_rectangle(0, 0, _meter_left, _gui_height, false);
                        draw_rectangle(_meter_right, 0, _left, _gui_height, false);
                        draw_rectangle(_meter_left, 0, _meter_right, _meter_top, false);
                        draw_rectangle(_meter_left, _meter_bottom, _meter_right, _gui_height, false);
                    }
                    else {
                        draw_rectangle(0, 0, _left, _gui_height, false);
                    }
                }
                else {
                    draw_rectangle(0, 0, _left, _gui_height, false);
                }

                draw_rectangle(_right, 0, _gui_width, _gui_height, false);
                draw_rectangle(_left, 0, _right, _top, false);
                draw_rectangle(_left, _bottom, _right, _gui_height, false);
            }
        }

        draw_set_alpha(1);

        var _message_width = 300;
        var _message_height = 180;
        var _message_left = _ultimate_image.x + _image_half_width + 28;

        if (_message_left + _message_width > _gui_width - 24) {
            _message_left = _ultimate_image.x - _image_half_width - 28 - _message_width;
        }

        var _message_top = clamp(
            _ultimate_image.y - (_message_height * 0.5),
            24,
            _gui_height - _message_height - 24
        );

        draw_set_alpha(0.85 * kindling_fade);
        draw_set_color(c_black);
        draw_rectangle(
            _message_left,
            _message_top,
            _message_left + _message_width,
            _message_top + _message_height,
            false
        );

        draw_set_alpha(kindling_fade);
        draw_set_color(c_yellow);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_text_ext(
            _message_left + 20,
            _message_top + 20,
            _message,
            -1,
            _message_width - 40
        );

        draw_set_color(c_white);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        exit;
    }
}

var _panel_left = 48;
var _panel_right = _gui_width - 48;
var _panel_top = 36;
var _panel_bottom = 132;

draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(_panel_left, _panel_top, _panel_right, _panel_bottom, false);

draw_set_alpha(1);
draw_set_color(c_yellow);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(_gui_width / 2, (_panel_top + _panel_bottom) / 2, _message);

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
