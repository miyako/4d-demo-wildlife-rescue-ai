var $result : Object:=CreateIntake(Form)
If ($result.ok)
	ACCEPT
Else
	ALERT($result.message)
End if
