// btnDeleteHaccp -- deletes the selected HACCP information row.
// The delete cascades to its corrective actions and monitoring records.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentHaccp=Null)
		ALERT(Localized string("Alert_SelectHaccp"))
		return
	End if

	CONFIRM(Localized string("Confirm_DeleteHaccp"); Localized string("Button_Delete"))
	If (OK=1)
		$status:=Form.currentHaccp.drop()
		If ($status.success)
			Form.currentHaccp:=Null
			// refresh the portal list box
			Form.entity.haccpInfos.refresh()
		Else
			ALERT(Localized string("Alert_DeleteFailed")+$status.errors[0].message)
		End if
	End if
End if
