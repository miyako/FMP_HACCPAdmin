// OpenMonitoringDetail -- shows the selected monitoring record in the detail
// dialog and saves it on confirmation.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object

If (Form.currentRecord=Null)
	ALERT(Localized string("Alert_SelectRecord"))
	return
End if

$form:={}
$form.entity:=Form.currentRecord

$window:=Open form window("MonitoringDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("MonitoringDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; False)
	$status:=$form.entity.save()
	If ($status.success)
		LoadMonitoring(Form.searchText)
	Else
		ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
	End if
End if
