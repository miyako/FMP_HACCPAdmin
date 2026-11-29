// OpenCorrectiveActionDetail -- shows the selected corrective action in the
// detail dialog and saves it on confirmation.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object

If (Form.currentAction=Null)
	ALERT("改善措置を選択してください。")
	return
End if

$form:={}
$form.entity:=Form.currentAction

$window:=Open form window("CorrectiveActionDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("CorrectiveActionDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; False)
	$status:=$form.entity.save()
	If (Not($status.success))
		ALERT("保存に失敗しました: "+$status.errors[0].message)
	End if
End if
