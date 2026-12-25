var $handover : Object:=GetHandoverData()
var $window : Integer:=Open form window("Handover"; Plain form window)
SET WINDOW RECT(100; 70; 1060; 760; $window)
var $dialogResult : Variant:=DIALOG("Handover"; $handover)
