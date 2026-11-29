// CorrectiveActionDetail form method
If (FORM Event.code=On Load)
	If (Form.entity=Null)
		Form.entity:=ds.CorrectiveActions.new()
	End if
End if
