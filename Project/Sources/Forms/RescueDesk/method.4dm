Case of
: (FORM Event.code=On Load)
	If (Value type(Form.statusMessage)#Is text)
		Form.statusMessage:="Ready for the next handover."
	End if
	LoadDeskForm(Form)
End case
