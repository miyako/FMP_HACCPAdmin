// LoadMonitoring -- (re)loads the monitoring record list into the current form.
//
//	LoadMonitoring($searchText)
//
// Pass "" to show every record.
#DECLARE($searchText : Text)

var $selection : cs.MonitoringRecordsSelection

If (Length($searchText)>0)
	$selection:=ds.MonitoringRecords.query("deviation = :1 || result = :2 || actionContent = :3"; "@"+$searchText+"@"; "@"+$searchText+"@"; "@"+$searchText+"@")
Else
	$selection:=ds.MonitoringRecords.all()
End if

Form.records:=$selection.orderBy("recordDate desc")
Form.currentRecord:=Null
Form.statusText:=Replace string(Localized string("Status_Count"); "{1}"; String($selection.length))
