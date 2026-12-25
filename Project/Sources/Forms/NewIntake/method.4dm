Case of
: (FORM Event.code=On Load)
	If (Value type(Form.name)#Is text)
		Form.name:=""
	End if
	If (Value type(Form.species)#Is text)
		Form.species:=""
	End if
	If (Value type(Form.foundLocation)#Is text)
		Form.foundLocation:=""
	End if
	If (Value type(Form.conditionNote)#Is text)
		Form.conditionNote:=""
	End if
End case
