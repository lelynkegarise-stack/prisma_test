trace("chosenTimer ",chosenTimer);
box.removeChildren();
box.graphics.clear();
box.graphics.beginFill(isHover?0x6666DD:0x444488);
box.graphics.drawRoundRect(0,0,boxWidth,1.15*boxWidth,35,35);
//*
var boxText = new TextField();
boxText.x = 0;
boxText.y = 50-24-12.5;
boxText.width = boxWidth;
boxText.defaultTextFormat = defaultTextFormat;
boxText.textColor = 0xFFFFFF;
boxText.text = currentTimer.names[0];
boxText.setTextFormat(new TextFormat(null,24));
box.addChild(boxText);
//*
var thumbnail = timerThumbnail(currentTimer,currentAccount);
thumbnail.x = 0.5*(boxWidth-thumbnail.width);
trace(thumbnail.x);
trace(thumbnail.width);
thumbnail.y = 50;
box.addChild(thumbnail);
thumbnail.validateNow();
if("timerBox"+chosenTimer==box.name) {
    final checkRadius = 0.125*(boxWidth+betweenMargin);
    var checkbox = new Sprite();
    checkbox.x = boxWidth-checkRadius;
    checkbox.y = 1.15*boxWidth-betweenMargin-checkRadius;
    checkbox.graphics.beginFill(0x228811);
    checkbox.graphics.drawCircle(checkRadius,checkRadius,checkRadius);
    checkbox.graphics.endFill();
    checkbox.graphics.lineStyle(3,0xFFFFFF);
    final markProportion = 0.5;
    checkbox.graphics.moveTo(checkRadius+markProportion*0.707*checkRadius,checkRadius-markProportion*0.707*checkRadius);
    checkbox.graphics.lineTo(checkRadius-markProportion*0.707*checkRadius,checkRadius+markProportion*0.707*checkRadius);
    checkbox.graphics.lineTo(checkRadius-1.5*markProportion*0.707*checkRadius,checkRadius+0.667*markProportion*0.707*checkRadius);
    box.addChild(checkbox);
}

final iconDim = 25;
final iconPad = 5;
final thick = 3;
var editIcon = new Sprite();
//editIcon.x = 35; //The border radius of roundRect in ThumbnailHelper.hx
editIcon.y = 1.15*boxWidth-iconDim;
editIcon.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    editIcon.graphics.clear();
    editIcon.graphics.beginFill(0x222244,0);
    editIcon.graphics.drawRect(0,0,iconDim,iconDim);
    editIcon.graphics.beginFill(0xFFFFFF);
    editIcon.graphics.lineStyle(1,0xFFFFFF);
    editIcon.graphics.moveTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.endFill();
    editIcon.graphics.moveTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad,iconPad+thick);
    editIcon.graphics.lineTo(iconPad+thick,iconPad);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.moveTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconDim-iconPad,iconDim-iconPad);
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad));
});
editIcon.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    editIcon.graphics.clear();
    editIcon.graphics.beginFill(0x222244,0);
    editIcon.graphics.drawRect(0,0,iconDim,iconDim);
    editIcon.graphics.beginFill(0xAAAAAA);
    editIcon.graphics.lineStyle(1,0xAAAAAA);
    editIcon.graphics.moveTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.endFill();
    editIcon.graphics.moveTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconPad,iconPad+thick);
    editIcon.graphics.lineTo(iconPad+thick,iconPad);
    editIcon.graphics.lineTo(iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.075*Math.pow(2,0.5)*(iconDim-iconPad));
    editIcon.graphics.moveTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad),iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick);
    editIcon.graphics.lineTo(iconDim-iconPad,iconDim-iconPad);
    editIcon.graphics.lineTo(iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad)+thick,iconPad+0.4*Math.pow(2,0.5)*(iconDim-iconPad));
});
editIcon.addEventListener(MouseEvent.CLICK,function(event) {
    timerCreator(i);
});
editIcon.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
box.addChild(editIcon);

final blockHeight = 50;
final pad = 10;
final hang = 2.5; //horiziontal overhand of trash can lid
final lid = 5; //lid height of trash can
final handle = 2.5; //handle height of trash can
var trash = new Sprite();
trash.scaleX = 0.5;
trash.scaleY = 0.5;
trash.x = editIcon.x + blockHeight/2;
trash.y = editIcon.y;
trash.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    trash.graphics.clear();
    trash.graphics.beginFill(0x222244,0);
    trash.graphics.drawRect(0,0,blockHeight,blockHeight);
    trash.graphics.beginFill(0xFFFFFF);
    trash.graphics.lineStyle(1,0xFFFFFF);
    trash.graphics.drawRoundRect(pad+hang,pad+lid+handle,blockHeight-2*pad-2*hang,blockHeight-2*pad-lid-handle,hang,hang);
    trash.graphics.moveTo(pad,pad+lid);
    trash.graphics.lineTo(pad,pad+lid-handle);
    trash.graphics.lineTo(blockHeight-pad,pad+lid-handle);
    trash.graphics.lineTo(blockHeight-pad,pad+lid);
    trash.graphics.lineTo(pad,pad+lid);
    trash.graphics.endFill();
    trash.graphics.lineStyle(2,0xFFFFFF);
    trash.graphics.moveTo(5/12*blockHeight,pad+lid-handle);
    trash.graphics.lineTo(5/12*blockHeight,pad+lid-2*handle);
    trash.graphics.lineTo(7/12*blockHeight,pad+lid-2*handle);
    trash.graphics.lineTo(7/12*blockHeight,pad+lid-handle);
    trash.graphics.lineStyle(2,0x444488);
    for(i in 3...6) {
        trash.graphics.moveTo(i/4*(blockHeight-2*pad-2*hang),pad+lid+2*handle);
        trash.graphics.lineTo(i/4*(blockHeight-2*pad-2*hang),blockHeight-pad-lid+handle);
    }
});
trash.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    trash.graphics.clear();
    trash.graphics.beginFill(0x222244,0);
    trash.graphics.drawRect(0,0,blockHeight,blockHeight);
    trash.graphics.beginFill(0xAAAAAA);
    trash.graphics.lineStyle(1,0xAAAAAA);
    trash.graphics.drawRoundRect(pad+hang,pad+lid+handle,blockHeight-2*pad-2*hang,blockHeight-2*pad-lid-handle,hang,hang);
    trash.graphics.moveTo(pad,pad+lid);
    trash.graphics.lineTo(pad,pad+lid-handle);
    trash.graphics.lineTo(blockHeight-pad,pad+lid-handle);
    trash.graphics.lineTo(blockHeight-pad,pad+lid);
    trash.graphics.lineTo(pad,pad+lid);
    trash.graphics.endFill();
    trash.graphics.lineStyle(2,0xAAAAAA);
    trash.graphics.moveTo(5/12*blockHeight,pad+lid-handle);
    trash.graphics.lineTo(5/12*blockHeight,pad+lid-2*handle);
    trash.graphics.lineTo(7/12*blockHeight,pad+lid-2*handle);
    trash.graphics.lineTo(7/12*blockHeight,pad+lid-handle);
    trash.graphics.lineStyle(2,0x6666DD);
    for(i in 3...6) {
        trash.graphics.moveTo(i/4*(blockHeight-2*pad-2*hang),pad+lid+2*handle);
        trash.graphics.lineTo(i/4*(blockHeight-2*pad-2*hang),blockHeight-pad-lid+handle);
    }
});
trash.addEventListener(MouseEvent.CLICK,function(event) {
    event.stopPropagation();
    currentAccount.timers.splice(i,1);
    if(isLoggedIn) {
        Api.api("/save_timers",{timers: currentAccount.timers==null?[]:currentAccount.timers},function(data:String){chosenTimer=0; chooseTimer(); chosenTimer=0;});
    } else {
        chosenTimer = 0;
        chooseTimer();
        chosenTimer = 0;
    }
});
trash.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
box.addChild(trash);