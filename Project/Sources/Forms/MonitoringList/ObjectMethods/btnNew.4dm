// btnNew -- opens the detail form for a new monitoring record and saves it
// on confirmation.
If (FORM Event.code=On Clicked)
	var $form : Object
	var $window : Integer
	var $status : Object

	$form:={}
	$form.entity:=ds.MonitoringRecords.new()

	$window:=Open form window("MonitoringDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("MonitoringDetail"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		If ($form.currentHaccp=Null)
			ALERT(Localized string("Alert_SelectTarget"))
			return
		End if
		$form.entity.haccpInfo:=$form.currentHaccp
		StampAudit($form.entity; True)
		$status:=$form.entity.save()
		If ($status.success)
			LoadMonitoring(Form.searchText)
		Else
			ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
		End if
	End if
End if
