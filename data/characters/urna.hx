var colors:Array<FlxColor> = [0xFFC24B99, 0xFF00FFFF, 0xFF12FA05, 0xFFF9393F];

function onNoteHit(event:NoteHitEvent) {
    if (event.character == this) {
        FlxTween.cancelTweensOf(this);
        FlxTween.color(this, (Conductor.stepCrochet / 1000) * 4, colors[event.direction], 0xFFFFFFFF);
    }
}