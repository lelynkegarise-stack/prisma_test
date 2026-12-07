removeChildren();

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
headerText.y = 25;
headerText.width = stage.stageWidth;
headerText.defaultTextFormat = defaultTextFormat;
headerText.textColor = 0xFFFFFF;
headerText.text = "Log in to Existing Account";
addChild(headerText);

final textWidth = 400;
var box = new Sprite(); box.x = 0.5*(stage.stageWidth-textWidth)-10; box.y = 0.5*(stage.stageHeight-1.25*textWidth);
box.graphics.beginFill(0xFFFFFF);
box.graphics.drawRect(0,0,textWidth+20,1.25*textWidth);
box.graphics.endFill();
addChild(box);

var username = new TextField();
username.x = 10;
username.y = 25;
username.width = textWidth;
username.defaultTextFormat = defaultTextFormat;
username.text = "Username:";
username.setTextFormat(new TextFormat(null,24,null,null,null,null,null,null,TextFormatAlign.LEFT));
box.addChild(username);

var usernameField = new TextField();
usernameField.border = true;
usernameField.borderColor = 0x000000;
usernameField.x = 10;
usernameField.y = 25+1*(10+24);
usernameField.width = textWidth;
usernameField.height = 30;
usernameField.defaultTextFormat = new TextFormat("Arial",24,0x000000,null,null,null,null,null,TextFormatAlign.LEFT);
usernameField.type = TextFieldType.INPUT;
box.addChild(usernameField);

var password = new TextField();
password.x = 10;
password.y = 25+3*(10+24);
password.width = textWidth;
password.defaultTextFormat = defaultTextFormat;
password.text = "Password:";
password.setTextFormat(new TextFormat(null,24,null,null,null,null,null,null,TextFormatAlign.LEFT));
box.addChild(password);

var passwordField = new TextField();
passwordField.border = true;
passwordField.borderColor = 0x000000;
passwordField.x = 10;
passwordField.y = 25+4*(10+24);
passwordField.width = textWidth;
passwordField.height = 30;
passwordField.defaultTextFormat = new TextFormat("Arial",24,0x000000,null,null,null,null,null,TextFormatAlign.LEFT);
passwordField.type = TextFieldType.INPUT;
box.addChild(passwordField);

var forgotPassword = new TextField();
forgotPassword.x = 10+0.5*(textWidth-100);
forgotPassword.y = 25+6*(10+24);
forgotPassword.width = 100;
forgotPassword.height = 21;
forgotPassword.defaultTextFormat = new TextFormat("Arial",12,0x00A0FF,null,null,true,null,null,TextFormatAlign.CENTER);
forgotPassword.text = "Forgot Login?";
forgotPassword.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    forgotPassword.setTextFormat(new TextFormat("Arial",12,0x8840FF,null,null,true,null,null,TextFormatAlign.CENTER));
});
forgotPassword.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    forgotPassword.setTextFormat(new TextFormat("Arial",12,0x00A0FF,null,null,true,null,null,TextFormatAlign.CENTER));
});
box.addChild(forgotPassword);

var fail = new TextField();
fail.x = 10+0.5*(textWidth-200);
fail.y = 25+8*(10+24);
fail.width = 200;
fail.height = 21;
fail.defaultTextFormat = new TextFormat("Arial",12,0xFFFFFF,null,null,null,null,null,TextFormatAlign.CENTER);
fail.text = "Invalid Login Credentials";
fail.addEventListener("loginFail", function(event) {
    fail.setTextFormat(new TextFormat("Arial",12,0xFF0000,null,null,null,null,null,TextFormatAlign.CENTER));
});
box.addChild(fail);

//Login/Log out button
final loginWidth = 75;
var loginText:TextField = new TextField();
loginText.width = loginWidth; loginText.defaultTextFormat = defaultTextFormat; loginText.y = 6;
loginText.text = "Log in"; loginText.setTextFormat(new TextFormat(null,24,0xFFFFFF));
var login = makeButton(10,1.25*textWidth-10-loginWidth*0.6,loginText);
login.graphics.beginFill(0x0066FF);
login.graphics.drawRect(0,0,loginWidth,loginWidth*(0.6));
login.graphics.endFill();
login.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    login.graphics.clear(); login.graphics.beginFill(0xFF00FF);
    login.graphics.drawRect(0,0,loginWidth,loginWidth*(0.6));
    login.graphics.endFill();
});
login.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    login.graphics.clear(); login.graphics.beginFill(0x0066FF);
    login.graphics.drawRect(0,0,loginWidth,loginWidth*(0.6));
    login.graphics.endFill();
});
login.addEventListener(MouseEvent.CLICK,function(event) {
    trace("login button clicked");
    var onData = function(data:String) {
        trace("data: "+data);
        var isSuccess = Json.parse(data);
        if(isSuccess.success) {
            isLoggedIn = usernameField.text!="pomodoro_guest";
            chosenTimer = 0;
            trace("login success");
            generateStartMenu();
        } else {
            fail.dispatchEvent(new Event("loginFail"));
        }
    }
    var onError = function(data:String) {
        trace("database error:"+data); 
        fail.dispatchEvent(new Event("loginFail"));
    };
    Api.api("/login",{username: usernameField.text,password: passwordField.text},onData,onError);
});
box.addChild(login);
