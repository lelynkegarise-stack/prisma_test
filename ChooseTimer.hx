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

//Title Text
var headerText = new TextField();
headerText.x = 0;
headerText.y = 50;
headerText.width = stage.stageWidth;
headerText.defaultTextFormat = defaultTextFormat;
headerText.textColor = 0xFFFFFF;
headerText.text = "Timer Customization";
addChild(headerText);

//Variables for the boxes that hold timer information
final boxWidth = 225;
final edgeMarginX = 75;
final edgeMarginY = 135;
final betweenMargin = 15;

//Scrollview container
var scrollView = new ScrollView();
scrollView.styleString = "background: #222244; border: 2px solid #222244";
scrollView.x = edgeMarginX;
scrollView.y = edgeMarginY;
scrollView.width = stage.stageWidth - 2 * edgeMarginX;
scrollView.height = stage.stageHeight - edgeMarginY - betweenMargin;
scrollView.verticalScrollPolicy = ALWAYS;
scrollView.horizontalScrollPolicy = NEVER;

//Creting the grid that stores timers and the new timer button
var timerGrid = new Component();
var newTimer = new Sprite();
newTimer.x = 0;
newTimer.y = 0;
newTimer.graphics.beginFill(0x444488);
newTimer.graphics.drawRoundRect(0,0,boxWidth,1.15*boxWidth,35,35);
final plusDim = 50;
final plusThick = 20;
newTimer.graphics.beginFill(0xFFFFFF);
newTimer.graphics.drawRect((boxWidth-plusThick)/2,0.575*boxWidth-plusDim,plusThick,2*plusDim);
newTimer.graphics.beginFill(0xFFFFFF);
newTimer.graphics.drawRect(0.5*boxWidth-plusDim,(1.15*boxWidth-plusThick)/2,2*plusDim,plusThick);
var newTimerText = new TextField();
newTimerText.x = 0;
newTimerText.y = 1.15*boxWidth-50;
newTimerText.width = newTimer.width;
newTimerText.defaultTextFormat = defaultTextFormat;
newTimerText.textColor = 0xFFFFFF;
newTimerText.text = "New Timer";
newTimerText.setTextFormat(new TextFormat(null,24));
newTimer.addChild(newTimerText);
newTimer.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    newTimer.graphics.clear();
    newTimer.graphics.beginFill(0x444488);
    newTimer.graphics.drawRoundRect(0,0,boxWidth,1.15*boxWidth,35,35);
    final plusDim = 50;
    final plusThick = 20;
    newTimer.graphics.beginFill(0xFFFFFF);
    newTimer.graphics.drawRect((boxWidth-plusThick)/2,0.575*boxWidth-plusDim,plusThick,2*plusDim);
    newTimer.graphics.beginFill(0xFFFFFF);
    newTimer.graphics.drawRect(0.5*boxWidth-plusDim,(1.15*boxWidth-plusThick)/2,2*plusDim,plusThick);
});
newTimer.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    newTimer.graphics.clear();
    newTimer.graphics.beginFill(0x6666DD);
    newTimer.graphics.drawRoundRect(0,0,boxWidth,1.15*boxWidth,35,35);
    final plusDim = 50;
    final plusThick = 20;
    newTimer.graphics.beginFill(0xFFFFFF);
    newTimer.graphics.drawRect((boxWidth-plusThick)/2,0.575*boxWidth-plusDim,plusThick,2*plusDim);
    newTimer.graphics.beginFill(0xFFFFFF);
    newTimer.graphics.drawRect(0.5*boxWidth-plusDim,(1.15*boxWidth-plusThick)/2,2*plusDim,plusThick);
});
newTimer.addEventListener(MouseEvent.CLICK,function(event) {
    timerCreator();
});
timerGrid.addChild(newTimer);

final colPerRow = Math.floor((stage.stageWidth-2*edgeMarginX+betweenMargin)/(boxWidth+betweenMargin))-1;
var curCol = 1;
var curRow = 0;
trace("chosenTimer ",chosenTimer);
if(currentAccount.timers == null) {currentAccount.timers=[];}
if(currentAccount.timers[0]!=null) {
    trace("currentAccount.timers.length: "+currentAccount.timers.length);
    for(i in 0...currentAccount.timers.length) {
        var currentTimer = currentAccount.timers[i];
        trace("in loop");
        if(curCol > colPerRow) {curCol = 0; curRow++;}
        var box = new Sprite();
        box.x = curCol*(boxWidth+betweenMargin);
        box.y = curRow*(1.15*boxWidth+betweenMargin);
        box.name = "timerBox"+i;
        box.addEventListener(MouseEvent.ROLL_OUT,function(event) {
            var isHover = false;
            Macros.include("src/main/ThumbnailHelper.hx");
        });
        box.addEventListener(MouseEvent.ROLL_OVER,function(event) {
            var isHover = true;
            Macros.include("src/main/ThumbnailHelper.hx");
        });
        box.addEventListener(MouseEvent.CLICK,function(event) {
            timerGrid.setChildIndex(box,timerGrid.numChildren-1); //Move to front
            final checkRadius = 0.125*(boxWidth+betweenMargin);
            trace("clicked");
            var temp = chosenTimer;
            chosenTimer = Std.parseInt(box.name.substring(8));
            if(chosenTimer==null) {chosenTimer = 0;}
            timerGrid.getChildByName("timerBox"+temp).dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
            box.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OVER));
        });
        box.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
        timerGrid.addChild(box);
        curCol+=1;
    }
    timerGrid.getChildByName("timerBox"+chosenTimer).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
}

//Final container adjustments
timerGrid.width = colPerRow * (boxWidth + betweenMargin);
timerGrid.height = (curRow+1) * (1.15 * boxWidth + betweenMargin);
scrollView.contentHeight = timerGrid.height;
scrollView.contents.paddingLeft = scrollView.width+2*edgeMarginX;
scrollView.contents.addChild(timerGrid);
addChild(scrollView);