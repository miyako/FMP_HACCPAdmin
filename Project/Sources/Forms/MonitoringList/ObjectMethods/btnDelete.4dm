// btnDelete -- deletes the selected monitoring record.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentRecord=Null)
		ALERT("記録を選択してください。")
		return
	End if

	If (Not(CONFIRM("この記録を削除しますか？"; "削除する")))
		return
	End if

	$status:=Form.currentRecord.drop()
	If ($status.success)
		LoadMonitoring(Form.searchText)
	Else
		ALERT("削除に失敗しました: "+$status.errors[0].message)
	End if
End if
