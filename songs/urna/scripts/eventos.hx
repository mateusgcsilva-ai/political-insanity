var blackSprite:FunkinSprite;

function postCreate() {
    blackSprite = new FunkinSprite(0, 0).makeSolid(FlxG.width, FlxG.height, 0xFF000000);
    blackSprite.scrollFactor.set(0, 0);
    blackSprite.zoomFactor = 0;
    add(blackSprite);

    camHUD.alpha = 0;
}

function onStartCountdown(event) {
    event.cancel();
    startedCountdown = true;
}

function onSongStart() {
    FlxTween.tween(blackSprite, {alpha: 0}, (Conductor.stepCrochet / 1000) * 64);
}