// btnDeleteAction -- deletes the selected corrective action.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentAction=Null)
		ALERT(Localized string("Alert_SelectAction"))
		return
	End if

	CONFIRM(Localized string("Confirm_DeleteAction"); Localized string("Button_Delete"))
	If (OK=1)
		$status:=Form.currentAction.drop()
		If ($status.success)
			Form.currentAction:=Null
			Form.entity.correctiveActions.refresh()
		Else
			ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
		End if
	End if
End if
