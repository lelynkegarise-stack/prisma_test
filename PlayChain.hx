//*
if(chain==null) {
    chain = new Chain();
    chain.__type = [3,-1,-2,0,-1,-3];
    chain.__duration = [0,25*60,5*60,0,25*60,15*60];
}
if(names==null) {
    names = ["Study Timer","Focus Mode","Short Break","Long Break"];
}
isRunning = true;
var chainIterator = chain.iterator();
function playNextTimer():Void {
    if(!chainIterator.hasNext()) {chainIterator = chain.iterator();}
    var timer = chainIterator.next();
    placeTimer(timer,names);
    final returnWidth = 200;
    final returnHeight = 45;
    var returnText:TextField = new TextField();
    returnText.width = returnWidth; returnText.defaultTextFormat = defaultTextFormat; returnText.y = 6;
    returnText.text = "< Back to home"; returnText.setTextFormat(new TextFormat(null,24,0x000000));
    var returnButton = makeButton(10,10,returnText);
    returnButton.graphics.beginFill(0xFFFFFF);
    returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
    returnButton.graphics.endFill();
    returnButton.addEventListener(MouseEvent.ROLL_OVER,function(event) {
        returnButton.graphics.clear(); returnButton.graphics.beginFill(0xFF8800);
        returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
        returnButton.graphics.endFill();
    });
    returnButton.addEventListener(MouseEvent.ROLL_OUT,function(event) {
        returnButton.graphics.clear(); returnButton.graphics.beginFill(0xFFFFFF);
        returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
        returnButton.graphics.endFill();
    });
    returnButton.addEventListener(MouseEvent.CLICK,function(event) {
        isRunning = false;
        generateStartMenu();
    });
    addChild(returnButton);
    var delay = new Timer(100);
    delay.run = function() {
        if(timer.time >= 0 && this.isRunning) {return;}
        delay.stop();
        if(this.isRunning) {
            removeChildren();
            var returnText:TextField = new TextField();
            returnText.width = returnWidth; returnText.defaultTextFormat = defaultTextFormat; returnText.y = 6;
            returnText.text = "< Back to home"; returnText.setTextFormat(new TextFormat(null,24,0x000000));
            var returnButton = makeButton(10,10,returnText);
            returnButton.graphics.beginFill(0xFFFFFF);
            returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
            returnButton.graphics.endFill();
            returnButton.addEventListener(MouseEvent.ROLL_OVER,function(event) {
                returnButton.graphics.clear(); returnButton.graphics.beginFill(0xFF8800);
                returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
                returnButton.graphics.endFill();
            });
            returnButton.addEventListener(MouseEvent.ROLL_OUT,function(event) {
                returnButton.graphics.clear(); returnButton.graphics.beginFill(0xFFFFFF);
                returnButton.graphics.drawRect(0,0,returnWidth,returnHeight);
                returnButton.graphics.endFill();
            });
            returnButton.addEventListener(MouseEvent.CLICK,function(event) {
                isRunning = false;
                generateStartMenu();
            });
            addChild(returnButton);
            playNextTimer();
        } else {
            timer.pauseTimer();
        }
    }
}
playNextTimer();
//*/