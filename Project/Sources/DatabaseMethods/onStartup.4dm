SET DATABASE LOCALIZATION("en")
SeedDemoData()

var $data : Object:=New object("statusMessage"; "Ready for the next handover.")
var $window : Integer:=Open form window("RescueDesk"; Plain form window)
SET WINDOW RECT(50; 40; 1280; 860; $window)
var $dialogResult : Variant:=DIALOG("RescueDesk"; $data; *)
