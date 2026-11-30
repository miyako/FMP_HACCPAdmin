// btnDelete -- deletes the selected product.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentProduct=Null)
		ALERT(Localized string("Alert_SelectProduct"))
		return
	End if

	If (Form.currentProduct.haccpInfos.length>0)
		ALERT(Localized string("Alert_ProductHasHaccp"))
		return
	End if

	CONFIRM(Localized string("Confirm_DeleteProduct"); Localized string("Button_Delete"))
	If (OK=1)
		$status:=Form.currentProduct.drop()
		If ($status.success)
			LoadProducts(Form.searchText)
		Else
			ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
		End if
	End if
End if
