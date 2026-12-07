function intToPriority(i:Int):String {
    switch(i) {
        case 1: return "High";
        case 2: return "Medium";
        case 3: return "Low";
    }
    return "Error";
}
function intToDifficulty(i:Int):String {
    switch(i) {
        case 1: return "Easy";
        case 2: return "Medium";
        case 3: return "Medium";
    }
    return "Error";
}
function intToDate(i:Int):String { //First 3 lines are AI Generated with ChatGPT because I was too lazy to learn the Date lib
    var date = Date.fromString("2027-01-01 00:00:00");
    date = Date.fromTime(date.getTime() + (i * 24 * 60 * 60 * 1000));
    var dateStr = date.toString().substr(0, 10);
    var returnStr = "";
    switch(Std.parseInt(dateStr.substring(5,7))) {
        case 1: returnStr += "Jan. ";
        case 2: returnStr += "Feb. ";
        case 3: returnStr += "Mar. ";
        case 4: returnStr += "Apr. ";
        case 5: returnStr += "May ";
        case 6: returnStr += "June ";
        case 7: returnStr += "July ";
        case 8: returnStr += "Aug. ";
        case 9: returnStr += "Sep. ";
        case 10: returnStr += "Oct. ";
        case 11: returnStr += "Nov. ";
        case 12: returnStr += "Dec. ";
    }
    returnStr += Std.string(Std.parseInt(dateStr.substring(8)))+", "+dateStr.substring(0,4);
    return returnStr;
}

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
headerText.text = "Task Manager";
addChild(headerText);

//Scrollview container
final edgeMarginX = 75;
final outerPadding = 15;
final edgeMarginY = 135;
final editorRoom = 50;
final buttonRoom = 75;
var scrollView = new ScrollView();
scrollView.styleString = "background: #444488; border: 2px solid #444488"; //if it's commented out, it's for debug purposes
scrollView.x = edgeMarginX;
scrollView.y = edgeMarginY+editorRoom;
scrollView.width = stage.stageWidth - 2 * edgeMarginX;
scrollView.contentWidth = scrollView.width+outerPadding;
scrollView.height = stage.stageHeight - edgeMarginY - editorRoom - buttonRoom;
scrollView.verticalScrollPolicy = ALWAYS;
scrollView.horizontalScrollPolicy = NEVER;
var container = new VBox();
container.width = scrollView.width;
container.verticalSpacing = 0;
addChild(scrollView);
scrollView.contents.addChild(container);

var currentTasks = currentAccount.tasks.copy();
for(i in 0...currentTasks.length) {
    currentTasks[i] = Task.copy(currentTasks[i]);
}
final cellHeight = 50;
function renderTasks() {
    var scrollPos = scrollView.vscrollPos;
    container.removeAllComponents();
    //Declaring the width of each column
    final iconPad = 10; //for checkmark, x-mark, and trash can
    final isDoneWidth = 100;
    final priorityWidth = 150;
    final difficultyWidth = 150;
    final dateWidth = 240;
    final actionsWidth = 120;
    final nameWidth = scrollView.width - isDoneWidth - priorityWidth - difficultyWidth - dateWidth - actionsWidth - outerPadding; //Name is the largest, so let's define it last
    var tableHeader = new HBox();
    tableHeader.width = scrollView.width;
    tableHeader.height = cellHeight;
    tableHeader.horizontalSpacing = 0;
    tableHeader.styleString = "background: #6666DD";
    {
        var isDone = new Component();
        isDone.width = isDoneWidth;
        isDone.height = cellHeight;
        isDone.styleString = "border: 1px solid #FFFFFF";
        var isDoneField = new TextField();
        isDoneField.defaultTextFormat = defaultTextFormat;
        isDoneField.text = "Done?";
        isDoneField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        isDoneField.width = isDone.width;
        isDoneField.height = cellHeight;
        isDone.addChild(isDoneField);
        var name = new Component();
        name.width = nameWidth;
        name.height = cellHeight;
        name.styleString = "border: 1px solid #FFFFFF";
        var nameField = new TextField();
        nameField.defaultTextFormat = defaultTextFormat;
        nameField.text = "Task Name";
        nameField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        nameField.width = name.width;
        nameField.height = cellHeight;
        name.addChild(nameField);
        var priority = new Component();
        priority.width = priorityWidth;
        priority.height = cellHeight;
        priority.styleString = "border: 1px solid #FFFFFF";
        var priorityField = new TextField();
        priorityField.defaultTextFormat = defaultTextFormat;
        priorityField.text = "Priority";
        priorityField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        priorityField.width = priority.width;
        priorityField.height = cellHeight;
        priority.addChild(priorityField);
        var difficulty = new Component();
        difficulty.width = difficultyWidth;
        difficulty.height = cellHeight;
        difficulty.styleString = "border: 1px solid #FFFFFF";
        var difficultyField = new TextField();
        difficultyField.defaultTextFormat = defaultTextFormat;
        difficultyField.text = "Difficulty";
        difficultyField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        difficultyField.width = difficulty.width;
        difficultyField.height = cellHeight;
        difficulty.addChild(difficultyField);
        var date = new Component();
        date.width = dateWidth;
        date.height = cellHeight;
        date.styleString = "border: 1px solid #FFFFFF";
        var dateField = new TextField();
        dateField.defaultTextFormat = defaultTextFormat;
        dateField.text = "Date";
        dateField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        dateField.width = date.width;
        dateField.height = cellHeight;
        date.addChild(dateField);
        var actions = new Component();
        actions.width = actionsWidth;
        actions.height = cellHeight;
        actions.styleString = "border: 1px solid #FFFFFF";
        var actionsField = new TextField();
        actionsField.defaultTextFormat = defaultTextFormat;
        actionsField.text = "Actions";
        actionsField.setTextFormat(new TextFormat(null,24,0xFFFFFF,true));
        actionsField.width = actions.width;
        actionsField.height = cellHeight;
        actions.addChild(actionsField);

        tableHeader.addComponent(isDone);
        tableHeader.addComponent(name);
        tableHeader.addComponent(priority);
        tableHeader.addComponent(difficulty);
        tableHeader.addComponent(date);
        tableHeader.addComponent(actions);
    }
    container.addComponent(tableHeader);
    for(i in 0...currentTasks.length) {
        var tableRow = new HBox();
        tableRow.width = scrollView.width;
        tableRow.height = cellHeight;
        tableRow.y = (i+1)*cellHeight;
        tableRow.horizontalSpacing = 0;
        var task = currentTasks[i];
        var isDone = new Component();
        isDone.width = isDoneWidth;
        isDone.height = cellHeight;
        isDone.styleString = "border: 1px solid #FFFFFF";
        var checkbox = new Sprite();
        checkbox.x = (isDone.width-cellHeight)/2;
        checkbox.addEventListener(MouseEvent.ROLL_OUT,function(event) {
            checkbox.graphics.clear();
            if(task.attributes[0]==1) {
                checkbox.graphics.beginFill(0x228811);
                checkbox.graphics.drawRect(iconPad/2,iconPad/2,cellHeight-0.75*iconPad,cellHeight-0.75*iconPad);
                checkbox.graphics.endFill();
                checkbox.graphics.lineStyle(3,0xFFFFFF);
                checkbox.graphics.moveTo(cellHeight-iconPad,iconPad);
                checkbox.graphics.lineTo(iconPad+0.25*(cellHeight-iconPad),cellHeight-iconPad);
                checkbox.graphics.lineTo(iconPad,cellHeight-2.5*iconPad);
            } else {
                checkbox.graphics.beginFill(0x882211);
                checkbox.graphics.drawRect(iconPad/2,iconPad/2,cellHeight-0.75*iconPad,cellHeight-0.75*iconPad);
                checkbox.graphics.endFill();
                checkbox.graphics.lineStyle(3,0xFFFFFF);
                checkbox.graphics.moveTo(cellHeight-iconPad,iconPad);
                checkbox.graphics.lineTo(iconPad,cellHeight-iconPad);
                checkbox.graphics.moveTo(iconPad,iconPad);
                checkbox.graphics.lineTo(cellHeight-iconPad,cellHeight-iconPad);
            }
        });
        checkbox.addEventListener(MouseEvent.ROLL_OVER,function(event) {
            checkbox.graphics.clear();
            if(task.attributes[0]==1) {
                checkbox.graphics.beginFill(0x44AA22);
                checkbox.graphics.drawRect(iconPad/2,iconPad/2,cellHeight-0.75*iconPad,cellHeight-0.75*iconPad);
                checkbox.graphics.endFill();
                checkbox.graphics.lineStyle(3,0xFFFFFF);
                checkbox.graphics.moveTo(cellHeight-iconPad,iconPad);
                checkbox.graphics.lineTo(iconPad+0.25*(cellHeight-iconPad),cellHeight-iconPad);
                checkbox.graphics.lineTo(iconPad,cellHeight-2.5*iconPad);
            } else {
                checkbox.graphics.beginFill(0xAA4411);
                checkbox.graphics.drawRect(iconPad/2,iconPad/2,cellHeight-0.75*iconPad,cellHeight-0.75*iconPad);
                checkbox.graphics.endFill();
                checkbox.graphics.lineStyle(3,0xFFFFFF);
                checkbox.graphics.moveTo(cellHeight-iconPad,iconPad);
                checkbox.graphics.lineTo(iconPad,cellHeight-iconPad);
                checkbox.graphics.moveTo(iconPad,iconPad);
                checkbox.graphics.lineTo(cellHeight-iconPad,cellHeight-iconPad);
            }
        });
        checkbox.addEventListener(MouseEvent.CLICK,function(event) {
            currentTasks[i].attributes[0] = 1 - currentTasks[i].attributes[0]; //1 if 0, 0 if 1
            renderTasks();
        });
        checkbox.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
        isDone.addChild(checkbox);
        //Add a checkbox that when clicked toggle between a checkmark with green bg and an x-mark with red bg
        var name = new Component();
        name.width = nameWidth;
        name.height = cellHeight;
        name.styleString = "border: 1px solid #FFFFFF";
        var nameField = new TextField();
        nameField.defaultTextFormat = defaultTextFormat;
        nameField.text = task.name;
        nameField.setTextFormat(new TextFormat(null,24,0xFFFFFF));
        nameField.width = name.width;
        nameField.height = cellHeight;
        name.addChild(nameField);
        var priority = new Component();
        priority.width = priorityWidth;
        priority.height = cellHeight;
        priority.styleString = "border: 1px solid #FFFFFF";
        var priorityField = new TextField();
        priorityField.defaultTextFormat = defaultTextFormat;
        priorityField.text = intToPriority(task.attributes[1]);
        priorityField.setTextFormat(new TextFormat(null,24,0xFFFFFF));
        priorityField.width = priority.width;
        priorityField.height = cellHeight;
        priority.addChild(priorityField);
        var difficulty = new Component();
        difficulty.width = difficultyWidth;
        difficulty.height = cellHeight;
        difficulty.styleString = "border: 1px solid #FFFFFF";
        var difficultyField = new TextField();
        difficultyField.defaultTextFormat = defaultTextFormat;
        difficultyField.text = intToDifficulty(task.attributes[2]);
        difficultyField.setTextFormat(new TextFormat(null,24,0xFFFFFF));
        difficultyField.width = difficulty.width;
        difficultyField.height = cellHeight;
        difficulty.addChild(difficultyField);
        var date = new Component();
        date.width = dateWidth;
        date.height = cellHeight;
        date.styleString = "border: 1px solid #FFFFFF";
        var dateField = new TextField();
        dateField.defaultTextFormat = defaultTextFormat;
        dateField.text = intToDate(task.attributes[3]);
        dateField.setTextFormat(new TextFormat(null,24,0xFFFFFF));
        dateField.width = date.width;
        dateField.height = cellHeight;
        date.addChild(dateField);
        var actions = new Component();
        actions.width = actionsWidth;
        actions.height = cellHeight;
        actions.styleString = "border: 1px solid #FFFFFF";
        //* //All this code is bad practice cause I should rework all the constants, but whatevever. I don't got no time
        final blockHeight = 50;
        final pad = 10;
        final hang = 2.5; //horiziontal overhand of trash can lid
        final lid = 5; //lid height of trash can
        //*/
        final handle = 2.5; //handle height of trash can
        var trash = new Sprite();
        trash.scaleX = 0.85;
        trash.scaleY = 0.85;
        trash.x = (actionsWidth-cellHeight)/2;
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
            trash.graphics.beginFill(0x444488,0);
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
            trash.graphics.lineStyle(2,0x444488);
            for(i in 3...6) {
                trash.graphics.moveTo(i/4*(blockHeight-2*pad-2*hang),pad+lid+2*handle);
                trash.graphics.lineTo(i/4*(blockHeight-2*pad-2*hang),blockHeight-pad-lid+handle);
            }
        });
        trash.addEventListener(MouseEvent.CLICK,function(event) {
            currentTasks.splice(i,1);
            renderTasks();
        });
        trash.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));
        actions.addChild(trash);
        //Add a trash can logo here

        tableRow.addComponent(isDone);
        tableRow.addComponent(name);
        tableRow.addComponent(priority);
        tableRow.addComponent(difficulty);
        tableRow.addComponent(date);
        tableRow.addComponent(actions);
        container.addComponent(tableRow);
    }

    container.height = (currentTasks.length+1) * cellHeight;
    scrollView.contentHeight = container.height;
    scrollView.vscrollPos = scrollPos;
}

final placeholder = "Task Name";
final error1 = "Tasks did not save";
var taskName = new TextField();
taskName.x = edgeMarginX;
taskName.y = stage.stageHeight-buttonRoom;
taskName.width = scrollView.width/5;
taskName.height = cellHeight;
taskName.type = TextFieldType.INPUT;
taskName.defaultTextFormat = new TextFormat("Arial",24,0x000000,null,null,null,null,null,TextFormatAlign.LEFT);
taskName.border = true; taskName.background = true;
taskName.borderColor = 0x000000; taskName.backgroundColor = 0xFFFFFF;
taskName.addEventListener(FocusEvent.FOCUS_IN, function(event) {
    if (taskName.text == placeholder || taskName.text == error1) {
        taskName.text = "";
        taskName.textColor = 0x000000;
    }
});
taskName.addEventListener(FocusEvent.FOCUS_OUT, function(event) {
    if (taskName.text == "") {
        taskName.text = placeholder;
        taskName.textColor = 0x888888;
    }
});
taskName.dispatchEvent(new FocusEvent(FocusEvent.FOCUS_OUT));
addChild(taskName);

var save = new TextField();
save.x = edgeMarginX+4*scrollView.width/5;
save.y = stage.stageHeight-buttonRoom;
save.height = cellHeight;
save.text = "Save & Exit";
save.setTextFormat(new TextFormat("Arial",24,0x000000,null,null,null,null,null,TextFormatAlign.LEFT));
save.width = save.textWidth+5; //+5 is to account of openfl's default padding.
save.background = true;
save.addEventListener(MouseEvent.ROLL_OUT,function(event) {
    save.backgroundColor = 0xFFFFFF;
});
save.addEventListener(MouseEvent.ROLL_OVER,function(event) {
    save.backgroundColor = 0xFF8800;
});
save.addEventListener(MouseEvent.CLICK,function(event) {
    currentAccount.tasks = currentTasks;
    if(isLoggedIn) {
        Api.api("/save_tasks",{tasks: currentAccount.tasks},function(data:String){generateStartMenu();},function(data:String){taskName.text = error1; taskName.textColor = 0xFF0000;});
    } else {
        generateStartMenu();
    }
});
save.dispatchEvent(new MouseEvent(MouseEvent.ROLL_OUT));

addChild(save);

renderTasks();