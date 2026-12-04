if (!active) {
    exit;
}

var _gui_width = display_get_gui_width();
var _panel_left = 48;
var _panel_right = _gui_width - 48;
var _panel_top = 36;
var _panel_bottom = 132;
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

    case "fight":
        _message = "FIGHT!";
        break;
}

if (_message == "") {
    exit;
}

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