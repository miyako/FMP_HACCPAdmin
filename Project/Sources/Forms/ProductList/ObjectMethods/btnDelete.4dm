// btnDelete -- deletes the selected product.
If (FORM Event.code=On Clicked)
	var $status : Object

	If (Form.currentProduct=Null)
		ALERT("製品を選択してください。")
		return
	End if

	If (Form.currentProduct.haccpInfos.length>0)
		ALERT("この製品にはHACCP情報が登録されているため削除できません。先にHACCP情報を削除してください。")
		return
	End if

	If (Not(CONFIRM("この製品を削除しますか？"; "削除する")))
		return
	End if

	$status:=Form.currentProduct.drop()
	If ($status.success)
		LoadProducts(Form.searchText)
	Else
		ALERT("削除に失敗しました: "+$status.errors[0].message)
	End if
End if
