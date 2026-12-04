if (keyboard_check_pressed(ord("S"))) {
    instance_destroy();
    finishCurrentNarrativeScene();
    exit;
}

if (current_message < 0) exit;

var _str = messages[current_message].msg;

// Line is still typing
if (current_char < string_length(_str))
{
    // Skip to the end of the current line
    if (keyboard_check_pressed(input_key))
    {
        current_char = string_length(_str);
        draw_message = _str;
    }
    else
    {
        current_char += char_speed;

        draw_message = string_copy(
            _str,
            1,
            floor(current_char)
        );
    }
}
// Line is finished
else if (keyboard_check_pressed(input_key))
{
    current_message++;

    if (current_message >= array_length(messages))
    {
        instance_destroy();

        finishCurrentNarrativeScene();

        exit;
    }
    else
    {
        current_char = 0;
        draw_message = "";
    }
}