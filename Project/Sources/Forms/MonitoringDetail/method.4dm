// MonitoringDetail form method
If (FORM Event.code=On Load)
	If (Form.entity=Null)
		Form.entity:=ds.MonitoringRecords.new()
	End if
	// the picker writes the chosen HACCP row into Form.currentHaccp, which the
	// caller reads back through the data object it passed to DIALOG
	Form.haccpInfos:=ds.HACCPInfos.all().orderBy("product.productName asc; process asc")
	If (Form.entity.haccpInfo#Null)
		Form.currentHaccp:=Form.entity.haccpInfo
	End if
	Form.auditText:=BuildAuditText(Form.entity)
End if
