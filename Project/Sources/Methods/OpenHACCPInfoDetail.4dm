// OpenHACCPInfoDetail -- shows the selected HACCP information row in the
// detail dialog and saves it on confirmation.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object

If (Form.currentHaccp=Null)
	ALERT(Localized string("Alert_SelectHaccp"))
	return
End if

$form:={}
$form.entity:=Form.currentHaccp

$window:=Open form window("HACCPInfoDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("HACCPInfoDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; False)
	$status:=$form.entity.save()
	If (Not($status.success))
		ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
	End if
End if
