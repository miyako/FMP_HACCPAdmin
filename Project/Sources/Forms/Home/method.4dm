// Home form method
If (FORM Event.code=On Load)
	Form.statusText:="製品: "+String(ds.Products.all().length)+"件 / HACCP情報: "+String(ds.HACCPInfos.all().length)+"件 / 記録: "+String(ds.MonitoringRecords.all().length)+"件"
End if
