var village = getCurrentVillageData();

if (!is_undefined(village))
{
    draw_sprite_ext(
        village.backgroundSprite,
        0,
        village.backgroundX,
        village.backgroundY,
        village.backgroundScaleX,
        village.backgroundScaleY,
        0,
        c_white,
        1
    );
}