removeChildren();
this.graphics.clear();
trace("isRunning: ",this.isRunning);
//Title Text
var headerText = new TextField();
headerText.x = 0;
headerText.y = 50;
headerText.width = stage.stageWidth;
headerText.defaultTextFormat = defaultTextFormat;
headerText.textColor = 0xFFFFFF;
headerText.text = "Project Pomodoro";
addChild(headerText);

//Login/Log out button
final loginWidth = isLoggedIn?100:75;
var loginText:TextField = new TextField();
loginText.width = loginWidth; loginText.defaultTextFormat = defaultTextFormat; loginText.y = 6;
loginText.text = isLoggedIn?"Log Out":"Log in"; loginText.setTextFormat(new TextFormat(null,24,0xFFFFFF));
var login = makeButton(stage.stageWidth-loginWidth-10,10,loginText);
login.graphics.beginFill(isLoggedIn?0xFF2200:0x0066FF);
login.graphics.drawRect(0,0,loginWidth,loginWidth*(isLoggedIn?0.45:0.6));
login.graphics.endFill();
login.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    login.graphics.clear(); login.graphics.beginFill(0xFFFFFF);
    login.graphics.drawRect(0,0,loginWidth,loginWidth*(isLoggedIn?0.45:0.6));
    login.graphics.endFill();
    loginText.setTextFormat(new TextFormat(null,24,0x000000));
});
login.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    login.graphics.clear(); login.graphics.beginFill(isLoggedIn?0xFF2200:0x0066FF);
    login.graphics.drawRect(0,0,loginWidth,loginWidth*(isLoggedIn?0.45:0.6));
    login.graphics.endFill();
    loginText.setTextFormat(new TextFormat(null,24,0xFFFFFF));
});
login.addEventListener(MouseEvent.CLICK,function(event) {
    isLoggedIn ? initLogout() : initLogin();
});
addChild(login);

//Button "Start Timer"
final buttonWidth = 200;
var runTimerText:TextField = new TextField(); 
runTimerText.width = buttonWidth; runTimerText.defaultTextFormat = defaultTextFormat; runTimerText.y = 12;
runTimerText.text = "Start Timer"; runTimerText.setTextFormat(new TextFormat(null,24));
var runTimer:Sprite = makeButton(0.5*(stage.stageWidth-buttonWidth),250,runTimerText);
runTimer.graphics.beginFill(0xFFFFFF);
runTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
runTimer.graphics.endFill();
runTimer.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    runTimer.graphics.clear(); runTimer.graphics.beginFill(0xFF8800);
    runTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    runTimer.graphics.endFill();
});
runTimer.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    runTimer.graphics.clear(); runTimer.graphics.beginFill(0xFFFFFF);
    runTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    runTimer.graphics.endFill();
});
runTimer.addEventListener(MouseEvent.CLICK,function(event) {
    startTimer();
});
addChild(runTimer);

//Button "Choose Timer"
var chooseTimerText:TextField = new TextField(); 
chooseTimerText.width = buttonWidth; chooseTimerText.defaultTextFormat = defaultTextFormat; chooseTimerText.y = 12;
chooseTimerText.text = "Choose Timer"; chooseTimerText.setTextFormat(new TextFormat(null,24));
var chooseTimer:Sprite = makeButton(0.5*(stage.stageWidth-buttonWidth),250+1*(25+0.3*buttonWidth),chooseTimerText);
chooseTimer.graphics.beginFill(0xFFFFFF);
chooseTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
chooseTimer.graphics.endFill();
chooseTimer.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    chooseTimer.graphics.clear(); chooseTimer.graphics.beginFill(0xFF8800);
    chooseTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    chooseTimer.graphics.endFill();
});
chooseTimer.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    chooseTimer.graphics.clear(); chooseTimer.graphics.beginFill(0xFFFFFF);
    chooseTimer.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    chooseTimer.graphics.endFill();
});
chooseTimer.addEventListener(MouseEvent.CLICK,function(event) {
    this.chooseTimer();
});
addChild(chooseTimer);

//Button "Task Manager"
var taskText:TextField = new TextField(); 
taskText.width = buttonWidth; taskText.defaultTextFormat = defaultTextFormat; taskText.y = 12;
taskText.text = "Task Manager"; taskText.setTextFormat(new TextFormat(null,24));
var task:Sprite = makeButton(0.5*(stage.stageWidth-buttonWidth),250+2*(25+0.3*buttonWidth),taskText);
task.graphics.beginFill(0xFFFFFF);
task.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
task.graphics.endFill();
task.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    task.graphics.clear(); task.graphics.beginFill(0xFF8800);
    task.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    task.graphics.endFill();
});
task.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    task.graphics.clear(); task.graphics.beginFill(0xFFFFFF);
    task.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    task.graphics.endFill();
});
task.addEventListener(MouseEvent.CLICK,function(event) {
    taskManager();
});
addChild(task);

//Button "Settings"
var settingsText:TextField = new TextField(); 
settingsText.width = buttonWidth; settingsText.defaultTextFormat = defaultTextFormat; settingsText.y = 12;
settingsText.text = "Settings"; settingsText.setTextFormat(new TextFormat(null,24));
var settings:Sprite = makeButton(0.5*(stage.stageWidth-buttonWidth),250+3*(25+0.3*buttonWidth),settingsText);
settings.graphics.beginFill(0xFFFFFF);
settings.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
settings.graphics.endFill();
settings.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    settings.graphics.clear(); settings.graphics.beginFill(0xFF8800);
    settings.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    settings.graphics.endFill();
});
settings.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    settings.graphics.clear(); settings.graphics.beginFill(0xFFFFFF);
    settings.graphics.drawRect(0,0,buttonWidth,buttonWidth*0.3);
    settings.graphics.endFill();
});
settings.addEventListener(MouseEvent.CLICK,function(event) {
    this.settings();
});
addChild(settings);

//Bottom Bar for displaying logged in account and currently selected timers
final barHeight = 60;
var bottomBar = new Sprite();
bottomBar.y = stage.stageHeight - barHeight;
bottomBar.graphics.beginFill(0x444488);
bottomBar.graphics.drawRect(0,0,stage.stageWidth,barHeight);
addChild(bottomBar);