

if (!dialogueStarted)
{
    if (instance_exists(obj_gameInfo)
    && variable_instance_exists(obj_gameInfo, "storyRoute"))
    {
        startCurrentNarrativeScene();
        dialogueStarted = true;
    }
}
if (dialogueSprite == noone)
{
    dialogueSprite = getNarrativeSprite();
}

updateNarrativeCharacter();