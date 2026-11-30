// Home form method
If (FORM Event.code=On Load)
	Form.statusText:=Replace string(Replace string(Replace string(Localized string("Home_Status"); "{1}"; String(ds.Products.all().length)); "{2}"; String(ds.HACCPInfos.all().length)); "{3}"; String(ds.MonitoringRecords.all().length))
End if
