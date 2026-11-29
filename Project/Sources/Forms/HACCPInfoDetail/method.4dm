// HACCPInfoDetail form method
If (FORM Event.code=On Load)
	If (Form.entity=Null)
		Form.entity:=ds.HACCPInfos.new()
	End if
	Form.currentAction:=Null
	Form.auditText:=BuildAuditText(Form.entity)
End if
