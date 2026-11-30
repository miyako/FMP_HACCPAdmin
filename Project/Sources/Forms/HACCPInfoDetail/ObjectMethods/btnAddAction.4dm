// btnAddAction -- adds a corrective action to the HACCP information row.
//
// The HACCP row must be saved first: the corrective action references it.
If (FORM Event.code=On Clicked)
	var $form : Object
	var $window : Integer
	var $status : Object

	If (Form.entity.isNew())
		ALERT(Localized string("Alert_AddActionNewHaccp"))
		return
	End if

	$form:={}
	$form.entity:=ds.CorrectiveActions.new()
	$form.entity.haccpInfo:=Form.entity

	$window:=Open form window("CorrectiveActionDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("CorrectiveActionDetail"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		StampAudit($form.entity; True)
		$status:=$form.entity.save()
		If (Not($status.success))
			ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
		End if
	End if
End if
