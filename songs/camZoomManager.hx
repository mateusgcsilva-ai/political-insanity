static var strumLineOppZoom:Float = 0;
static var strumLineBfZoom:Float = 0;
static var strumLineGfZoom:Float = 0;
public var camZoomMult:Float = 1;
public var camZoomLerpMult:Float = 1;
static var lerpCamZoom:Bool = true;
public var forceDefaultCamZoom:Bool = false;

function create() {
    camZooming = false; lerpCamZoom = true; forceDefaultCamZoom = false; camZoomLerpMult = 1; camZoomMult = 1;
    if (stage == null || stage.stageXML == null) return;

    strumLineOppZoom = stage.stageXML.exists("opponentZoom") ? Std.parseFloat(stage.stageXML.get("opponentZoom")) : -1;
    strumLineBfZoom = stage.stageXML.exists("playerZoom") ? Std.parseFloat(stage.stageXML.get("playerZoom")) : -1;
    strumLineGfZoom = stage.stageXML.exists("gfZoom") ? Std.parseFloat(stage.stageXML.get("gfZoom")) : -1;
}

function update() {
    camZooming = false;
    if (lerpCamZoom) {
        var stageZoom:Float = forceDefaultCamZoom ? defaultCamZoom : switch (curCameraTarget) {
            case 0: strumLineOppZoom;
            case 1: strumLineBfZoom;
            case 2: strumLineGfZoom;
            default: defaultCamZoom;
        };

        FlxG.camera.zoom = lerp(FlxG.camera.zoom, stageZoom == -1 ? defaultCamZoom : stageZoom, 0.05 * camZoomLerpMult);
        camHUD.zoom = lerp(camHUD.zoom, defaultHudZoom * camZoomMult, 0.05);
    }
}

function beatHit(beat:Int) {
    if (Options.camZoomOnBeat && lerpCamZoom && FlxG.camera.zoom < maxCamZoom && beat % camZoomingInterval == 0) {
        FlxG.camera.zoom += 0.015 * camZoomingStrength;
        camHUD.zoom += 0.03 * camZoomingStrength;
    }
}

function onNoteHit(_) _.enableCamZooming = false;