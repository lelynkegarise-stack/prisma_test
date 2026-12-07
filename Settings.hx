//Title Text
var headerText = new TextField();
headerText.x = 0;
headerText.y = 50;
headerText.width = stage.stageWidth;
headerText.defaultTextFormat = defaultTextFormat;
headerText.textColor = 0xFFFFFF;
headerText.text = "Settings";
addChild(headerText);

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

final settingWidth = 650;
final betweenMargin = 15;
final saveButtonWidth = 200;

var scrollView = new ScrollView();
scrollView.styleString = "background: #222244; border: 2px solid #222244";
scrollView.verticalScrollPolicy = ALWAYS;
scrollView.horizontalScrollPolicy = NEVER;
scrollView.x = stage.stageWidth/2 - settingWidth/2;
scrollView.y = 175;
scrollView.width = settingWidth;
scrollView.height = stage.stageHeight - 175 - betweenMargin;
var component = new Component();
addChild(scrollView);

var noiseCancelBox = new HBox();
noiseCancelBox.x = 0;
noiseCancelBox.y = 0;
noiseCancelBox.graphics.beginFill(0x444488);
noiseCancelBox.graphics.drawRoundRect(0,0,settingWidth,52,5,5);
var noiseCancelText = new TextField();
noiseCancelText.x = 0;
noiseCancelText.width = 0.5*settingWidth;
noiseCancelText.defaultTextFormat = defaultTextFormat;
noiseCancelText.textColor = 0xFFFFFF;
noiseCancelText.text = "Default Noise Cancellation";
noiseCancelText.setTextFormat(new TextFormat(null,24));
var noiseCancelSlider = new HorizontalSlider();
noiseCancelSlider.x = 0.5*settingWidth + betweenMargin;
noiseCancelSlider.width = 0.5*settingWidth - betweenMargin-72;
noiseCancelSlider.min = 0;
noiseCancelSlider.max = 100;
noiseCancelSlider.step = 1;
noiseCancelSlider.pos = currentAccount.settings[0];
var sliderValueText = new TextField();
sliderValueText.x = 0.5*settingWidth + noiseCancelSlider.width + betweenMargin;
sliderValueText.width = 72;
sliderValueText.defaultTextFormat = defaultTextFormat;
sliderValueText.textColor = 0xFFFFFF;
sliderValueText.text = '${noiseCancelSlider.pos}';
sliderValueText.setTextFormat(new TextFormat(null,24));
noiseCancelSlider.onChange = function(event) {
    sliderValueText.text = '${noiseCancelSlider.pos}';
    sliderValueText.setTextFormat(new TextFormat(null,24));
};
noiseCancelBox.addChild(noiseCancelText);
noiseCancelBox.addChild(noiseCancelSlider);
noiseCancelBox.addChild(sliderValueText);
component.addChild(noiseCancelBox);

//*
var bg1Box = new VBox();
bg1Box.x = 0;
bg1Box.y = 1*(52+betweenMargin);
bg1Box.graphics.beginFill(0x444488);
bg1Box.graphics.drawRoundRect(0,0,settingWidth,4*(52+betweenMargin)-betweenMargin,5,5);
var focusModeText = new TextField();
focusModeText.x = 0;
focusModeText.width = settingWidth;
focusModeText.defaultTextFormat = defaultTextFormat;
focusModeText.textColor = 0xFFFFFF;
focusModeText.text = "Focus Mode Background Color";
focusModeText.setTextFormat(new TextFormat(null,24));

var contentContainer1 = new HBox();
contentContainer1.x = 0;
contentContainer1.y = 0;
contentContainer1.width = settingWidth;
contentContainer1.height = 3*(52+betweenMargin)-betweenMargin;

var rgbContainer1 = new VBox();
rgbContainer1.x = 0;
rgbContainer1.y = 0;
rgbContainer1.width = settingWidth-144;
rgbContainer1.height = 3*(52+betweenMargin)-betweenMargin;

var bg1RedBox = new HBox();
bg1RedBox.x = 0;
bg1RedBox.y = 52+betweenMargin;
bg1RedBox.width = settingWidth-144;
var bg1RedText = new TextField();
bg1RedText.x = 0;
bg1RedText.width = 100;
bg1RedText.defaultTextFormat = defaultTextFormat;
bg1RedText.textColor = 0xFFFFFF;
bg1RedText.text = "Red:";
bg1RedText.setTextFormat(new TextFormat(null,24));
var bg1RedSlider = new HorizontalSlider();
bg1RedSlider.findComponent("range-value").backgroundColor = 0xFF0000;
bg1RedSlider.x = 100 + betweenMargin;
bg1RedSlider.width = 0.5*settingWidth - betweenMargin;
bg1RedSlider.min = 0;
bg1RedSlider.max = 255;
bg1RedSlider.step = 1;
bg1RedSlider.pos = Math.floor(currentAccount.settings[1]/65536); //Extract red component

var bg1GreenBox = new HBox();
bg1GreenBox.x = 0;
bg1GreenBox.y = 2*(52+betweenMargin);
bg1GreenBox.width = settingWidth-144;
var bg1GreenText = new TextField();
bg1GreenText.x = 0;
bg1GreenText.width = 100;
bg1GreenText.defaultTextFormat = defaultTextFormat;
bg1GreenText.textColor = 0xFFFFFF;
bg1GreenText.text = "Green:";
bg1GreenText.setTextFormat(new TextFormat(null,24));
var bg1GreenSlider = new HorizontalSlider();
bg1GreenSlider.findComponent("range-value").backgroundColor = 0x00FF00;
bg1GreenSlider.x = 100 + betweenMargin;
bg1GreenSlider.width = 0.5*settingWidth - betweenMargin;
bg1GreenSlider.min = 0;
bg1GreenSlider.max = 255;
bg1GreenSlider.step = 1;
bg1GreenSlider.pos = Math.floor((currentAccount.settings[1] % 65536) / 256); //Extract green component

var bg1BlueBox = new HBox();
bg1BlueBox.x = 0;
bg1BlueBox.y = 3*(52+betweenMargin);
bg1BlueBox.width = settingWidth-144;
var bg1BlueText = new TextField();
bg1BlueText.x = 0;
bg1BlueText.width = 100;
bg1BlueText.defaultTextFormat = defaultTextFormat;
bg1BlueText.textColor = 0xFFFFFF;
bg1BlueText.text = "Blue:";
bg1BlueText.setTextFormat(new TextFormat(null,24));
var bg1BlueSlider = new HorizontalSlider();
bg1BlueSlider.findComponent("range-value").backgroundColor = 0x0000FF;
bg1BlueSlider.x = 100 + betweenMargin;
bg1BlueSlider.width = 0.5*settingWidth - betweenMargin;
bg1BlueSlider.min = 0;
bg1BlueSlider.max = 255;
bg1BlueSlider.step = 1;
bg1BlueSlider.pos = Math.floor(currentAccount.settings[1] % 256); //Extract blue component

var colorPreviewBox1 = new VBox();
colorPreviewBox1.x = settingWidth - 144 - betweenMargin;
colorPreviewBox1.y = 52;
colorPreviewBox1.width = 144;
colorPreviewBox1.height = 3*(52+betweenMargin)-betweenMargin;
colorPreviewBox1.backgroundColor = currentAccount.settings[1];
bg1RedSlider.onChange = function(event) {
    colorPreviewBox1.graphics.clear();
    colorPreviewBox1.graphics.beginFill((Std.int(bg1RedSlider.pos) << 16) + (Std.int(bg1GreenSlider.pos) << 8) + Std.int(bg1BlueSlider.pos));
    colorPreviewBox1.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox1.graphics.endFill();
};
bg1GreenSlider.onChange = function(event) {
    colorPreviewBox1.graphics.clear();
    colorPreviewBox1.graphics.beginFill((Std.int(bg1RedSlider.pos) << 16) + (Std.int(bg1GreenSlider.pos) << 8) + Std.int(bg1BlueSlider.pos));
    colorPreviewBox1.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox1.graphics.endFill();
};
bg1BlueSlider.onChange = function(event) {
    colorPreviewBox1.graphics.clear();
    colorPreviewBox1.graphics.beginFill((Std.int(bg1RedSlider.pos) << 16) + (Std.int(bg1GreenSlider.pos) << 8) + Std.int(bg1BlueSlider.pos));
    colorPreviewBox1.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox1.graphics.endFill();
};

bg1Box.addChild(focusModeText);
bg1RedBox.addChild(bg1RedText);
bg1RedBox.addChild(bg1RedSlider);
rgbContainer1.addChild(bg1RedBox);
bg1GreenBox.addChild(bg1GreenText);
bg1GreenBox.addChild(bg1GreenSlider);
rgbContainer1.addChild(bg1GreenBox);
bg1BlueBox.addChild(bg1BlueText);
bg1BlueBox.addChild(bg1BlueSlider);
rgbContainer1.addChild(bg1BlueBox);
contentContainer1.addChild(rgbContainer1);
contentContainer1.addChild(colorPreviewBox1);
bg1Box.addChild(contentContainer1);
component.addChild(bg1Box);
//*/


//*
var bg2Box = new VBox();
bg2Box.x = 0;
bg2Box.y = bg1Box.y+4*(52+betweenMargin)+betweenMargin;
bg2Box.graphics.beginFill(0x444488);
bg2Box.graphics.drawRoundRect(0,0,settingWidth,4*(52+betweenMargin)-betweenMargin,5,5);
var focusModeText = new TextField();
focusModeText.x = 0;
focusModeText.width = settingWidth;
focusModeText.defaultTextFormat = defaultTextFormat;
focusModeText.textColor = 0xFFFFFF;
focusModeText.text = "Short Break Background Color";
focusModeText.setTextFormat(new TextFormat(null,24));

var contentContainer2 = new HBox();
contentContainer2.x = 0;
contentContainer2.y = 0;
contentContainer2.width = settingWidth;
contentContainer2.height = 3*(52+betweenMargin)-betweenMargin;

var rgbContainer2 = new VBox();
rgbContainer2.x = 0;
rgbContainer2.y = 0;
rgbContainer2.width = settingWidth-144;
rgbContainer2.height = 3*(52+betweenMargin)-betweenMargin;

var bg2RedBox = new HBox();
bg2RedBox.x = 0;
bg2RedBox.y = 52+betweenMargin;
bg2RedBox.width = settingWidth-144;
var bg2RedText = new TextField();
bg2RedText.x = 0;
bg2RedText.width = 100;
bg2RedText.defaultTextFormat = defaultTextFormat;
bg2RedText.textColor = 0xFFFFFF;
bg2RedText.text = "Red:";
bg2RedText.setTextFormat(new TextFormat(null,24));
var bg2RedSlider = new HorizontalSlider();
bg2RedSlider.findComponent("range-value").backgroundColor = 0xFF0000;
bg2RedSlider.x = 100 + betweenMargin;
bg2RedSlider.width = 0.5*settingWidth - betweenMargin;
bg2RedSlider.min = 0;
bg2RedSlider.max = 255;
bg2RedSlider.step = 1;
bg2RedSlider.pos = Math.floor(currentAccount.settings[2]/65536); //Extract red component

var bg2GreenBox = new HBox();
bg2GreenBox.x = 0;
bg2GreenBox.y = 2*(52+betweenMargin);
bg2GreenBox.width = settingWidth-144;
var bg2GreenText = new TextField();
bg2GreenText.x = 0;
bg2GreenText.width = 100;
bg2GreenText.defaultTextFormat = defaultTextFormat;
bg2GreenText.textColor = 0xFFFFFF;
bg2GreenText.text = "Green:";
bg2GreenText.setTextFormat(new TextFormat(null,24));
var bg2GreenSlider = new HorizontalSlider();
bg2GreenSlider.findComponent("range-value").backgroundColor = 0x00FF00;
bg2GreenSlider.x = 100 + betweenMargin;
bg2GreenSlider.width = 0.5*settingWidth - betweenMargin;
bg2GreenSlider.min = 0;
bg2GreenSlider.max = 255;
bg2GreenSlider.step = 1;
bg2GreenSlider.pos = Math.floor((currentAccount.settings[2] % 65536) / 256); //Extract green component

var bg2BlueBox = new HBox();
bg2BlueBox.x = 0;
bg2BlueBox.y = 3*(52+betweenMargin);
bg2BlueBox.width = settingWidth-144;
var bg2BlueText = new TextField();
bg2BlueText.x = 0;
bg2BlueText.width = 100;
bg2BlueText.defaultTextFormat = defaultTextFormat;
bg2BlueText.textColor = 0xFFFFFF;
bg2BlueText.text = "Blue:";
bg2BlueText.setTextFormat(new TextFormat(null,24));
var bg2BlueSlider = new HorizontalSlider();
bg2BlueSlider.findComponent("range-value").backgroundColor = 0x0000FF;
bg2BlueSlider.x = 100 + betweenMargin;
bg2BlueSlider.width = 0.5*settingWidth - betweenMargin;
bg2BlueSlider.min = 0;
bg2BlueSlider.max = 255;
bg2BlueSlider.step = 1;
bg2BlueSlider.pos = Math.floor(currentAccount.settings[2] % 256); //Extract blue component

var colorPreviewBox2 = new VBox();
colorPreviewBox2.x = settingWidth - 144 - betweenMargin;
colorPreviewBox2.y = 52;
colorPreviewBox2.width = 144;
colorPreviewBox2.height = 3*(52+betweenMargin)-betweenMargin;
colorPreviewBox2.backgroundColor = currentAccount.settings[2];

bg2RedSlider.onChange = function(event) {
    colorPreviewBox2.graphics.clear();
    colorPreviewBox2.graphics.beginFill((Std.int(bg2RedSlider.pos) << 16) + (Std.int(bg2GreenSlider.pos) << 8) + Std.int(bg2BlueSlider.pos));
    colorPreviewBox2.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox2.graphics.endFill();
};
bg2GreenSlider.onChange = function(event) {
    colorPreviewBox2.graphics.clear();
    colorPreviewBox2.graphics.beginFill((Std.int(bg2RedSlider.pos) << 16) + (Std.int(bg2GreenSlider.pos) << 8) + Std.int(bg2BlueSlider.pos));
    colorPreviewBox2.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox2.graphics.endFill();
};
bg2BlueSlider.onChange = function(event) {
    colorPreviewBox2.graphics.clear();
    colorPreviewBox2.graphics.beginFill((Std.int(bg2RedSlider.pos) << 16) + (Std.int(bg2GreenSlider.pos) << 8) + Std.int(bg2BlueSlider.pos));
    colorPreviewBox2.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox2.graphics.endFill();
};

bg2Box.addChild(focusModeText);
bg2RedBox.addChild(bg2RedText);
bg2RedBox.addChild(bg2RedSlider);
rgbContainer2.addChild(bg2RedBox);
bg2GreenBox.addChild(bg2GreenText);
bg2GreenBox.addChild(bg2GreenSlider);
rgbContainer2.addChild(bg2GreenBox);
bg2BlueBox.addChild(bg2BlueText);
bg2BlueBox.addChild(bg2BlueSlider);
rgbContainer2.addChild(bg2BlueBox);
contentContainer2.addChild(rgbContainer2);
contentContainer2.addChild(colorPreviewBox2);
bg2Box.addChild(contentContainer2);
component.addChild(bg2Box);
//*/

//*

var bg3Box = new VBox();
bg3Box.x = 0;
bg3Box.y = bg2Box.y+4*(52+betweenMargin)+betweenMargin;
bg3Box.graphics.beginFill(0x444488);
bg3Box.graphics.drawRoundRect(0,0,settingWidth,4*(52+betweenMargin)-betweenMargin,5,5);
var focusModeText = new TextField();
focusModeText.x = 0;
focusModeText.width = settingWidth;
focusModeText.defaultTextFormat = defaultTextFormat;
focusModeText.textColor = 0xFFFFFF;
focusModeText.text = "Long Break Background Color";
focusModeText.setTextFormat(new TextFormat(null,24));

var contentContainer3 = new HBox();
contentContainer3.x = 0;
contentContainer3.y = 0;
contentContainer3.width = settingWidth;
contentContainer3.height = 3*(52+betweenMargin)-betweenMargin;

var rgbContainer3 = new VBox();
rgbContainer3.x = 0;
rgbContainer3.y = 0;
rgbContainer3.width = settingWidth-144;
rgbContainer3.height = 3*(52+betweenMargin)-betweenMargin;

var bg3RedBox = new HBox();
bg3RedBox.x = 0;
bg3RedBox.y = 52+betweenMargin;
bg3RedBox.width = settingWidth-144;
var bg3RedText = new TextField();
bg3RedText.x = 0;
bg3RedText.width = 100;
bg3RedText.defaultTextFormat = defaultTextFormat;
bg3RedText.textColor = 0xFFFFFF;
bg3RedText.text = "Red:";
bg3RedText.setTextFormat(new TextFormat(null,24));
var bg3RedSlider = new HorizontalSlider();
bg3RedSlider.findComponent("range-value").backgroundColor = 0xFF0000;
bg3RedSlider.x = 100 + betweenMargin;
bg3RedSlider.width = 0.5*settingWidth - betweenMargin;
bg3RedSlider.min = 0;
bg3RedSlider.max = 255;
bg3RedSlider.step = 1;
bg3RedSlider.pos = Math.floor(currentAccount.settings[3]/65536); //Extract red component

var bg3GreenBox = new HBox();
bg3GreenBox.x = 0;
bg3GreenBox.y = 2*(52+betweenMargin);
bg3GreenBox.width = settingWidth-144;
var bg3GreenText = new TextField();
bg3GreenText.x = 0;
bg3GreenText.width = 100;
bg3GreenText.defaultTextFormat = defaultTextFormat;
bg3GreenText.textColor = 0xFFFFFF;
bg3GreenText.text = "Green:";
bg3GreenText.setTextFormat(new TextFormat(null,24));
var bg3GreenSlider = new HorizontalSlider();
bg3GreenSlider.findComponent("range-value").backgroundColor = 0x00FF00;
bg3GreenSlider.x = 100 + betweenMargin;
bg3GreenSlider.width = 0.5*settingWidth - betweenMargin;
bg3GreenSlider.min = 0;
bg3GreenSlider.max = 255;
bg3GreenSlider.step = 1;
bg3GreenSlider.pos = Math.floor((currentAccount.settings[3] % 65536) / 256); //Extract green component

var bg3BlueBox = new HBox();
bg3BlueBox.x = 0;
bg3BlueBox.y = 3*(52+betweenMargin);
bg3BlueBox.width = settingWidth-144;
var bg3BlueText = new TextField();
bg3BlueText.x = 0;
bg3BlueText.width = 100;
bg3BlueText.defaultTextFormat = defaultTextFormat;
bg3BlueText.textColor = 0xFFFFFF;
bg3BlueText.text = "Blue:";
bg3BlueText.setTextFormat(new TextFormat(null,24));
var bg3BlueSlider = new HorizontalSlider();
bg3BlueSlider.findComponent("range-value").backgroundColor = 0x0000FF;
bg3BlueSlider.x = 100 + betweenMargin;
bg3BlueSlider.width = 0.5*settingWidth - betweenMargin;
bg3BlueSlider.min = 0;
bg3BlueSlider.max = 255;
bg3BlueSlider.step = 1;
bg3BlueSlider.pos = Math.floor(currentAccount.settings[3] % 256); //Extract blue component

var colorPreviewBox3 = new VBox();
colorPreviewBox3.x = settingWidth - 144 - betweenMargin;
colorPreviewBox3.y = 52;
colorPreviewBox3.width = 144;
colorPreviewBox3.height = 3*(52+betweenMargin)-betweenMargin;
colorPreviewBox3.backgroundColor = currentAccount.settings[3];

bg3RedSlider.onChange = function(event) {
    colorPreviewBox3.graphics.clear();
    colorPreviewBox3.graphics.beginFill((Std.int(bg3RedSlider.pos) << 16) + (Std.int(bg3GreenSlider.pos) << 8) + Std.int(bg3BlueSlider.pos));
    colorPreviewBox3.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox3.graphics.endFill();
};
bg3GreenSlider.onChange = function(event) {
    colorPreviewBox3.graphics.clear();
    colorPreviewBox3.graphics.beginFill((Std.int(bg3RedSlider.pos) << 16) + (Std.int(bg3GreenSlider.pos) << 8) + Std.int(bg3BlueSlider.pos));
    colorPreviewBox3.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox3.graphics.endFill();
};
bg3BlueSlider.onChange = function(event) {
    colorPreviewBox3.graphics.clear();
    colorPreviewBox3.graphics.beginFill((Std.int(bg3RedSlider.pos) << 16) + (Std.int(bg3GreenSlider.pos) << 8) + Std.int(bg3BlueSlider.pos));
    colorPreviewBox3.graphics.drawRect(0,0,144,3*(52+betweenMargin)-betweenMargin);
    colorPreviewBox3.graphics.endFill();
};

bg3Box.addChild(focusModeText);
bg3RedBox.addChild(bg3RedText);
bg3RedBox.addChild(bg3RedSlider);
rgbContainer3.addChild(bg3RedBox);
bg3GreenBox.addChild(bg3GreenText);
bg3GreenBox.addChild(bg3GreenSlider);
rgbContainer3.addChild(bg3GreenBox);
bg3BlueBox.addChild(bg3BlueText);
bg3BlueBox.addChild(bg3BlueSlider);
rgbContainer3.addChild(bg3BlueBox);
contentContainer3.addChild(rgbContainer3);
contentContainer3.addChild(colorPreviewBox3);
bg3Box.addChild(contentContainer3);
component.addChild(bg3Box);
//*/

var messageText:TextField = new TextField();
messageText.width = settingWidth;
messageText.defaultTextFormat = defaultTextFormat;
messageText.textColor = 0x222244;
messageText.y = bg3Box.y + 5 * (52 + betweenMargin) + betweenMargin;
var saveButtonText:TextField = new TextField();
saveButtonText.width = saveButtonWidth;
saveButtonText.defaultTextFormat = defaultTextFormat;
saveButtonText.textColor = 0xFFFFFF;
saveButtonText.text = "Save Settings";
saveButtonText.setTextFormat(new TextFormat(null,24));
var saveButton = makeButton(0,bg3Box.y+4*(52+betweenMargin)+betweenMargin,saveButtonText);
saveButton.graphics.beginFill(0x444488);
saveButton.graphics.drawRect(0,0,saveButtonWidth,52);
saveButton.graphics.endFill();
saveButton.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    saveButton.graphics.clear(); saveButton.graphics.beginFill(0xFF8800);
    saveButton.graphics.drawRect(0,0,saveButtonWidth,52);
    saveButton.graphics.endFill();
});
saveButton.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    saveButton.graphics.clear(); saveButton.graphics.beginFill(0x444488);
    saveButton.graphics.drawRect(0,0,saveButtonWidth,52);
    saveButton.graphics.endFill();
});
function fadeOut(i:Int) {
    if(i==101) {
        messageText.alpha = 1; 
        messageText.text = "";
        return;
    }
    Timer.delay(function(){messageText.alpha=(100-i)/100; fadeOut(i+1);},20);
}
saveButton.addEventListener(MouseEvent.CLICK,function(event) {
    var newSettings = [Std.int(noiseCancelSlider.pos), (Std.int(bg1RedSlider.pos) << 16) + (Std.int(bg1GreenSlider.pos) << 8) + Std.int(bg1BlueSlider.pos), (Std.int(bg2RedSlider.pos) << 16) + (Std.int(bg2GreenSlider.pos) << 8) + Std.int(bg2BlueSlider.pos), (Std.int(bg3RedSlider.pos) << 16) + (Std.int(bg3GreenSlider.pos) << 8) + Std.int(bg3BlueSlider.pos)];
    if(!isLoggedIn) {
        defaultAccount.settings = newSettings;
        messageText.textColor = 0x00CC00;
        messageText.text = "Local settings saved successfully";
        messageText.setTextFormat(new TextFormat(null,24));
        fadeOut(0);
        return;
    }
    Api.api("/save_settings",{settings: newSettings},function(data:String) {
        var parsedData = Json.parse(data);
        if(parsedData.success) {
            messageText.textColor = 0x00CC00;
            messageText.text = "Settings saved successfully";
            messageText.setTextFormat(new TextFormat(null,24));
        } else {
            messageText.textColor = 0xDD0000;
            messageText.text = 'Error saving settings: ${parsedData.error}';
            messageText.setTextFormat(new TextFormat(null,24));
        }
        fadeOut(0);
    });

});
component.addChild(saveButton);
component.addChild(messageText);

//Final container adjustments
component.width = settingWidth;
component.height = 2*(52)+betweenMargin+4*(4*(52+betweenMargin)-betweenMargin);
scrollView.contentHeight = component.height;
scrollView.contentWidth = component.width;
scrollView.contents.addChild(component);
scrollView.contents.paddingLeft = stage.stageWidth/2 - settingWidth/2;
addChild(scrollView);