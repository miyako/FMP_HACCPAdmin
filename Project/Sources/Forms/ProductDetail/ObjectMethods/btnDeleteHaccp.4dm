// btnDeleteHaccp -- deletes the selected HACCP information row.
// The delete cascades to its corrective actions and monitoring records.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentHaccp=Null)
		ALERT("HACCP情報を選択してください。")
		return
	End if

	If (Not(CONFIRM("このHACCP情報を削除しますか？\n関連する改善措置と記録も削除されます。"; "削除する")))
		return
	End if

	$status:=Form.currentHaccp.drop()
	If ($status.success)
		Form.currentHaccp:=Null
		// refresh the portal list box
		Form.entity.haccpInfos.refresh()
	Else
		ALERT("削除に失敗しました: "+$status.errors[0].message)
	End if
End if
