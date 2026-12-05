function create_dialogue(_messages){
	if (instance_exists(obj_dialogue)) return;
	
	var _inst = instance_create_depth(0, 0, 0, obj_dialogue);
	_inst.messages = _messages;
	_inst.current_message = 0;
}

/// Returns the current scene for the active route.
function getCurrentNarrativeScene()
{
    if (!instance_exists(obj_gameInfo))
    {
        show_debug_message("No obj_gameInfo found.");
        return undefined;
    }

    if (!variable_instance_exists(obj_gameInfo, "storyRoute"))
    {
        show_debug_message("storyRoute missing.");
        return undefined;
    }

    if (!variable_instance_exists(obj_gameInfo, "storySceneIndex"))
    {
        show_debug_message("storySceneIndex missing.");
        return undefined;
    }

    if (!variable_instance_exists(obj_gameInfo, "storyScenes"))
    {
        show_debug_message("storyScenes missing.");
        return undefined;
    }

    var route = obj_gameInfo.storyRoute;

    var routeScenes =
        variable_struct_get(
            obj_gameInfo.storyScenes,
            route
        );

    if (obj_gameInfo.storySceneIndex >= array_length(routeScenes))
    {
        return undefined;
    }

    return routeScenes[obj_gameInfo.storySceneIndex];
}

/// Returns whether the active route has another narrative scene.
function hasNarrativeSceneRemaining()
{
    return !is_undefined(getCurrentNarrativeScene());
}

/// Creates dialogue messages from the current story scene.
function startCurrentNarrativeScene()
{
    var scene = getCurrentNarrativeScene();

    if (is_undefined(scene))
    {
        room_goto(map_room);
        return;
    }

    create_dialogue(scene);
}

/// Advances story progression and returns to the map.
function finishCurrentNarrativeScene()
{
    obj_gameInfo.storySceneIndex += 1;

    if (!hasNarrativeSceneRemaining())
    {
        room_goto(credits_room);
        return;
    }

    room_goto(map_room);
}

/// Returns the dialogue sprite for the active route.
function getNarrativeSprite()
{
	if (!instance_exists(obj_gameInfo)) {
	return noone;
	}
 
	if (!variable_instance_exists(obj_gameInfo, "storyRoute")) {
	return noone;
	}
 
	return variable_struct_get(
	obj_gameInfo.dialogueSprites,
	obj_gameInfo.storyRoute
	);
}

/// Slides the narrative character onto screen.
function updateNarrativeCharacter()
{
    if (!instance_exists(obj_narrativeManager)) {
        return;
    }

    var manager = obj_narrativeManager;

    manager.dialogueSpriteX = lerp(
        manager.dialogueSpriteX,
        manager.dialogueSpriteTargetX,
        0.08
    );
}

/// Draws the narrative character.
function drawNarrativeCharacter()
{
    if (!instance_exists(obj_narrativeManager)) {
        return;
    }

    var manager = obj_narrativeManager;

    if (manager.dialogueSprite == noone) {
        return;
    }

    draw_sprite_ext(
        manager.dialogueSprite,
        0,
        manager.dialogueSpriteX,
        manager.dialogueSpriteY,
        manager.dialogueSpriteScaleX,
        manager.dialogueSpriteScaleY,
        0,
        c_white,
        1
    );
}