if (!instance_exists(obj_gameInfo))
{
    instance_destroy();
    exit;
}

var village =
    obj_gameInfo.villages[$ obj_gameInfo.currentVillage];

backgroundSprite = village.backgroundSprite;

backgroundX = village.backgroundX;
backgroundY = village.backgroundY;

backgroundScaleX = village.backgroundScaleX;
backgroundScaleY = village.backgroundScaleY;