// btnDelete -- deletes the selected monitoring record.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentRecord=Null)
		ALERT(Localized string("Alert_SelectRecord"))
		return
	End if

	CONFIRM(Localized string("Confirm_DeleteRecord"); Localized string("Button_Delete"))
	If (OK=1)
		$status:=Form.currentRecord.drop()
		If ($status.success)
			LoadMonitoring(Form.searchText)
		Else
			ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
		End if
	End if
End if
