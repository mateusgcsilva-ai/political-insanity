var colors:Array<FlxColor> = [0xFFC24B99, 0xFF00FFFF, 0xFF12FA05, 0xFFF9393F];

var screen:FunkinSprite;

function postCreate() {
    screen = new FunkinSprite(0, 0, Paths.image("characters/urna_tela"));
    screen.color = 0xFF000000;
}

function onNoteHit(event:NoteHitEvent) {
    if (event.character == this) {
        FlxTween.cancelTweensOf(screen);
        FlxTween.color(screen, (Conductor.stepCrochet / 1000) * 4, colors[event.direction], 0xFF000000);
    }
}

function draw(_) {
    screen.draw();
}

function update(elapsed) {
    screen.visible = this.visible;
    screen.antialiasing = this.antialiasing;
    screen.scrollFactor = this.scrollFactor;
    screen.flipX = this.flipX;
    screen.scale.set(this.scale.x, this.scale.y);

    screen.update(elapsed);
    screen.setPosition(globalOffset.x + this.x + 132, globalOffset.y + this.y + 158);
}