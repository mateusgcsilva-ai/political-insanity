function onEvent(event) {
    var params:Array = event.event.params;
    if (event.event.name == "Change HUD Alpha") {
        if (params[0] == false)
            camHUD.alpha = 0;
        else {
            var flxease:String = params[3] + (params[3] == "linear" ? "" : params[4]);
            hudTween = FlxTween.tween(camHUD, {alpha:params[1]}, ((Conductor.crochet / 4) / 1000) * params[2], {ease: Reflect.field(FlxEase, flxease)});
        }
    }
}