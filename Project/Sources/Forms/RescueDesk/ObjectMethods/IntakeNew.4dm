var $draft : Object:=New object("name"; ""; "species"; ""; "foundLocation"; ""; "conditionNote"; "")
var $window : Integer:=Open form window("NewIntake"; Plain form window)
SET WINDOW RECT(300; 120; 900; 640; $window)
var $dialogResult : Variant:=DIALOG("NewIntake"; $draft)
LoadDeskForm(Form)
Form.statusMessage:="Intake queue refreshed."
