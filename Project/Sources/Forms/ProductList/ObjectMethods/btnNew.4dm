// btnNew -- opens the detail form for a new product and saves it on confirmation.
If (FORM Event.code=On Clicked)
	var $form : Object
	var $window : Integer
	var $status : Object

	$form:={}
	$form.entity:=ds.Products.new()

	$window:=Open form window("ProductDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
	DIALOG("ProductDetail"; $form)
	CLOSE WINDOW($window)

	If ($form.accepted)
		StampAudit($form.entity; True)
		$status:=$form.entity.save()
		If ($status.success)
			LoadProducts(Form.searchText)
		Else
			ALERT("保存に失敗しました: "+$status.errors[0].message)
		End if
	End if
End if
