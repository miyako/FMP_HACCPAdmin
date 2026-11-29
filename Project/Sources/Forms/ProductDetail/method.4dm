// ProductDetail form method
If (FORM Event.code=On Load)
	If (Form.entity=Null)
		Form.entity:=ds.Products.new()
	End if
	Form.currentHaccp:=Null
	Form.auditText:=BuildAuditText(Form.entity)
End if
