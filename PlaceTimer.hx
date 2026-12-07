var headerText = new TextField();
headerText.x = 0;
headerText.y = 50;
headerText.width = stage.stageWidth;
headerText.defaultTextFormat = defaultTextFormat;
headerText.textColor = 0xFFFFFF;
headerText.setTextFormat(new TextFormat(null,null,null,true));
switch(timer.timerType) {
    case FOCUS:
        setBackground(currentAccount.settings[1]);
        headerText.text = names[1];
    case SHORT_BREAK:
        setBackground(currentAccount.settings[2]);
        headerText.text = names[2];
    case LONG_BREAK:
        setBackground(currentAccount.settings[3]);
        headerText.text = names[3];
}
addChild(headerText);

var textField = new TextField(); //Create the text field that holds the timer
textField.defaultTextFormat = defaultTextFormat;
timer.addEventListener("tick", function(event:Event) {
    trace(timer.time);
    var temp = timer.timerString();
    if(timer.isHidden) {
        var chars=temp.split("");
        for(i in 0...chars.length) {
            if(chars[i]!=":") {chars[i]=" - ";}
        }
        temp = chars.join("");
    }
    textField.text = temp;
});
final width = Math.max(200,textField.textWidth);
final height = 100;
textField.width = width;
textField.height = height;

timer.x = 0.5*(stage.stageWidth - width);
timer.y = 0.5*(stage.stageHeight - height);
timer.graphics.beginFill(0xFFFFFF); //Draw the rectangle holding the timer
timer.graphics.drawRect(0,0, width, height);
timer.graphics.endFill();

final iconDim = 25;
final iconPad = 5;
var pause = new Sprite();
pause.y = height-iconDim;
pause.graphics.beginFill(0x000000);
pause.graphics.drawRect(iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
pause.graphics.drawRect(iconDim-2*iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
pause.graphics.endFill();
pause.addEventListener(MouseEvent.ROLL_OUT, function(event) {
    pause.graphics.clear();
    pause.graphics.beginFill(0xFFFFFF);
    pause.graphics.drawRect(0,0,iconDim,iconDim);
    pause.graphics.beginFill(0x000000);
    if(timer.isRunning) {
        pause.graphics.drawRect(iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
        pause.graphics.drawRect(iconDim-2*iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
    } else {
        pause.graphics.moveTo(iconPad,iconPad);
        pause.graphics.lineTo(iconPad,iconDim-iconPad);
        pause.graphics.lineTo(iconDim-iconPad,iconDim/2);
        pause.graphics.lineTo(iconPad,iconPad);
    }
    pause.graphics.endFill();
});
pause.addEventListener(MouseEvent.ROLL_OVER, function(event) {
    pause.graphics.clear();
    pause.graphics.beginFill(0xFFFFFF);
    pause.graphics.drawRect(0,0,iconDim,iconDim);
    pause.graphics.beginFill(0xFF8800);
    if(timer.isRunning) {
        pause.graphics.drawRect(iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
        pause.graphics.drawRect(iconDim-2*iconPad,iconPad,(iconDim-2*iconPad)/3,iconDim-2*iconPad);
    } else {
        pause.graphics.moveTo(iconPad,iconPad);
        pause.graphics.lineTo(iconPad,iconDim-iconPad);
        pause.graphics.lineTo(iconDim-iconPad,iconDim/2);
        pause.graphics.lineTo(iconPad,iconPad);
    }
    pause.graphics.endFill();
});
pause.addEventListener(MouseEvent.CLICK, function(event) {
    if(timer.isRunning) {
        timer.pauseTimer();
    } else {
        timer.startTimer(new Event("tick"));
    }
    pause.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OVER));
});

var hide = new Sprite();
var getQuadTop = (x:Float) -> {return iconDim/(6*Math.pow(iconDim/2-iconPad,2))*(x-iconDim+iconPad)*(x-iconPad)+iconDim/2;}
var getQuadBottom = (x:Float) -> {return -iconDim/(6*Math.pow(iconDim/2-iconPad,2))*(x-iconDim+iconPad)*(x-iconPad)+iconDim/2;}
hide.x = 2*iconDim;
hide.y = height - iconDim;
hide.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    hide.graphics.clear();
    hide.graphics.beginFill(0xFFFFFF);
    hide.graphics.drawRect(0,0,iconDim,iconDim);
    hide.graphics.beginFill(0x000000);
    hide.graphics.drawCircle(iconDim/2,iconDim/2,iconDim/16);
    hide.graphics.endFill();
    hide.graphics.lineStyle(2,0x000000);
    hide.graphics.moveTo(iconPad,iconDim/2);
    for(i in 1...11) {
        var x = iconPad+(iconDim-2*iconPad)*(i/10);
        hide.graphics.lineTo(x,getQuadTop(x));
    }
    for(i in 1...11) {
        var x = iconPad+(iconDim-2*iconPad)*((10-i)/10);
        hide.graphics.lineTo(x,getQuadBottom(x));
    }
    if(!timer.isHidden) {
        hide.graphics.moveTo(iconPad,2*iconDim/3);
        hide.graphics.lineTo(iconDim-iconPad,iconDim/3);
    }
});
hide.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    hide.graphics.clear();
    hide.graphics.beginFill(0xFFFFFF);
    hide.graphics.drawRect(0,0,iconDim,iconDim);
    hide.graphics.beginFill(0xFF8800);
    hide.graphics.drawCircle(iconDim/2,iconDim/2,iconDim/16);
    hide.graphics.endFill();
    hide.graphics.lineStyle(2,0xFF8800);
    hide.graphics.moveTo(iconPad,iconDim/2);
    for(i in 1...11) {
        var x = iconPad+(iconDim-2*iconPad)*(i/10);
        hide.graphics.lineTo(x,getQuadTop(x));
    }
    for(i in 1...11) {
        var x = iconPad+(iconDim-2*iconPad)*((10-i)/10);
        hide.graphics.lineTo(x,getQuadBottom(x));
    }
    if(!timer.isHidden) {
        hide.graphics.moveTo(iconPad,2*iconDim/3);
        hide.graphics.lineTo(iconDim-iconPad,iconDim/3);
    }
});
hide.addEventListener(MouseEvent.CLICK,function(event) {
    timer.isHidden = !timer.isHidden;
    hide.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OVER));
    timer.dispatchEvent(new Event("tick"));
});
hide.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));

final pad2 = 1.5;
//The below lambdas are for tracing a circle path
var getY = (theta:Float) -> {return iconDim/2 - (iconDim/2-iconPad-pad2)*Math.cos(theta);}
var getX = (theta:Float) -> {return iconDim/2 + (iconDim/2-iconPad-pad2)*Math.sin(theta);}
var reset = new Sprite();
reset.x = iconDim;
reset.y = height-iconDim;
reset.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    trace("roll out");
    reset.graphics.clear();
    reset.graphics.beginFill(0xFFFFFF);
    reset.graphics.drawRect(0,0,iconDim,iconDim);
    reset.graphics.endFill();
    reset.graphics.lineStyle(2,0x000000);
    reset.graphics.moveTo(iconDim/2+pad2,iconPad);
    reset.graphics.lineTo(iconDim/2,iconPad+pad2);
    reset.graphics.lineTo(iconDim/2+pad2,iconPad+2*pad2);
    reset.graphics.moveTo(iconDim/2+pad2,iconPad+pad2); //Now we are back to the center of the chevron
    for(i in 0...8) {
        var deg=Math.PI*(20*i)/180;
        reset.graphics.lineTo(getX(deg),getY(deg));
    }
    reset.graphics.moveTo(iconDim/2-pad2,iconDim-iconPad);
    reset.graphics.lineTo(iconDim/2,iconDim-iconPad-pad2);
    reset.graphics.lineTo(iconDim/2-pad2,iconDim-iconPad-2*pad2);
    reset.graphics.moveTo(iconDim/2-pad2,iconDim-iconPad-pad2); //Now we are back to the center of the chevron
    for(i in 0...8) {
        var deg=Math.PI*(20*i+180)/180;
        reset.graphics.lineTo(getX(deg),getY(deg));
    }
});
reset.addEventListener(MouseEvent.ROLL_OVER, function(event) {
    trace("roll over");
    reset.graphics.clear();
    reset.graphics.beginFill(0xFFFFFF);
    reset.graphics.drawRect(0,0,iconDim,iconDim);
    reset.graphics.endFill();
    reset.graphics.lineStyle(2,0xFF8800);
    reset.graphics.moveTo(iconDim/2+pad2,iconPad);
    reset.graphics.lineTo(iconDim/2,iconPad+pad2);
    reset.graphics.lineTo(iconDim/2+pad2,iconPad+2*pad2);
    reset.graphics.moveTo(iconDim/2+pad2,iconPad+pad2); //Now we are back to the center of the chevron
    for(i in 0...8) {
        var deg=Math.PI*(20*i)/180;
        reset.graphics.lineTo(getX(deg),getY(deg));
    }
    reset.graphics.moveTo(iconDim/2-pad2,iconDim-iconPad);
    reset.graphics.lineTo(iconDim/2,iconDim-iconPad-pad2);
    reset.graphics.lineTo(iconDim/2-pad2,iconDim-iconPad-2*pad2);
    reset.graphics.moveTo(iconDim/2-pad2,iconDim-iconPad-pad2); //Now we are back to the center of the chevron
    for(i in 0...8) {
        var deg=Math.PI*(20*i+180)/180;
        reset.graphics.lineTo(getX(deg),getY(deg));
    }
});
reset.addEventListener(MouseEvent.CLICK,function(event) {
    trace("clicked");
    var temp = timer.isRunning;
    timer.pauseTimer();
    timer.time = timer.originalTime;
    timer.dispatchEvent(new Event("tick"));
    if(temp) {
        timer.startTimer(new Event("tick"));
    }
    timer.isHidden = true;
    hide.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
    hide.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
    
});
reset.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));


timer.startTimer(new Event("tick"));
timer.addChild(textField);
timer.addChild(pause);
timer.addChild(reset);
timer.addChild(hide);
addChild(timer);