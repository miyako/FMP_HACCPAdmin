// OpenProductDetail -- shows an existing product in the detail dialog and
// saves it on confirmation. Shared by 表示 and the list box double click.
#DECLARE

var $form : Object
var $window : Integer
var $status : Object

If (Form.currentProduct=Null)
	ALERT(Localized string("Alert_SelectProduct"))
	return
End if

$form:={}
$form.entity:=Form.currentProduct

$window:=Open form window("ProductDetail"; Movable form dialog box; Horizontally centered; Vertically centered)
DIALOG("ProductDetail"; $form)
CLOSE WINDOW($window)

If ($form.accepted)
	StampAudit($form.entity; False)
	$status:=$form.entity.save()
	If ($status.success)
		LoadProducts(Form.searchText)
	Else
		ALERT(Localized string("Alert_SaveFailed")+$status.errors[0].message)
	End if
End if
