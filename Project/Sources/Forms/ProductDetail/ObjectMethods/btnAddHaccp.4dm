// btnAddHaccp -- adds a HACCP information row to the product.
//
// The product must be saved first: the HACCP row references it.
If (FORM Event.code=On Clicked)
	var $form : Object
	var $window : Integer
	var $status : Object

	If (Form.entity.isNew())
		ALERT(Localized string("Alert_AddHaccpNewProduct"))
		return
	End if

	$form:={}
	$form.entity:=ds.HACCPInfos.new()
	$form.entity.product:=Form.entity

	$window:=Open form window("HACCPInfoDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("HACCPInfoDetail"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		StampAudit($form.entity; True)
		$status:=$form.entity.save()
		If (Not($status.success))
			ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
		End if
	End if
End if
