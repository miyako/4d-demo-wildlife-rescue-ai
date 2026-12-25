If (Form.selectedIntake=Null)
	ALERT("Select an intake first.")
	return
End if
var $result : Object:=AssignIntakeToEnclosure(Form.selectedIntake.ID; Form.enc2Code)
If ($result.ok)
	Form.statusMessage:=$result.message
	Form.selectedIntake:=Null
	LoadDeskForm(Form)
Else
	Form.statusMessage:=$result.message
	ALERT($result.message)
End if
