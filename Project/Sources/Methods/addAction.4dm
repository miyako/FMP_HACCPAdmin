//%attributes = {"invisible":true}
// addAction -- creates one corrective action.
#DECLARE($haccpInfo : cs.HACCPInfosEntity; $name : Text; $content : Text; $owner : Text; $manager : Text)

var $action : cs.CorrectiveActionsEntity
var $status : Object

$action:=ds.CorrectiveActions.new()
$action.haccpInfo:=$haccpInfo
$action.actionName:=$name
$action.actionContent:=$content
$action.owner:=$owner
$action.manager:=$manager
$action.createdAt:=!2025-03-11!
$action.createdBy:="admin"
$action.updatedAt:=!2025-03-11!
$action.updatedBy:="admin"
$status:=$action.save()
If (Not($status.success))
	ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
End if
