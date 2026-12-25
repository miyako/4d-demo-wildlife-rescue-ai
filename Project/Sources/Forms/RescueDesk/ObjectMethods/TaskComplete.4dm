If (Form.selectedTask=Null)
	ALERT("Select an open care task first.")
	return
End if
var $result : Object:=CompleteCareTask(Form.selectedTask.ID; "Shift carer")
Form.statusMessage:=$result.message
If ($result.ok)
	Form.selectedTask:=Null
	LoadDeskForm(Form)
Else
	ALERT($result.message)
End if
