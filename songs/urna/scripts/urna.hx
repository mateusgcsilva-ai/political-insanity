import funkin.menus.ui.AlphabetAlignment;

var digitos:Array<String> = ["13", "22", "Lula", "Flávio", "Bolsomaster"];

function onDadHit(event:NoteHitEvent) {
    if (!event.note.isSustainNote)
        criarPalavra();
}

function criarPalavra() {
    var palavra:Alphabet = new Alphabet(dad.x + 120, dad.y + 500, digitos[FlxG.random.int(0, 4)], "bold");
    palavra.velocity.y -= 500;
    palavra.alignment = AlphabetAlignment.CENTER;
    palavra.velocity.x += FlxG.random.float(-300, 300);
    add(palavra);

    FlxTween.num(-500, 1500, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.smootherStepOut}, (val:Float) -> {palavra.velocity.y = val;});
    FlxTween.num(1, 0, (Conductor.stepCrochet / 1000) * 16, {ease: FlxEase.smootherStepOut, 
        onComplete: function(_) {
            remove(palavra);
        }},
        (val:Float) -> {palavra.alpha = val;});
}