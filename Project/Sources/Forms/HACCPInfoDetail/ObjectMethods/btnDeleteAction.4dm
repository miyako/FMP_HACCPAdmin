// btnDeleteAction -- deletes the selected corrective action.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentAction=Null)
		ALERT("改善措置を選択してください。")
		return
	End if

	If (Not(CONFIRM("この改善措置を削除しますか？"; "削除する")))
		return
	End if

	$status:=Form.currentAction.drop()
	If ($status.success)
		Form.currentAction:=Null
		Form.entity.correctiveActions.refresh()
	Else
		ALERT("削除に失敗しました: "+$status.errors[0].message)
	End if
End if
