//%attributes = {"invisible":true}
// addRecord -- creates one monitoring record.
#DECLARE($haccpInfo : cs.HACCPInfosEntity; $date : Date; $result : Text; $deviation : Text; $content : Text; $owner : Text; $evaluation : Text; $manager : Text)

var $record : cs.MonitoringRecordsEntity
var $status : Object

$record:=ds.MonitoringRecords.new()
$record.haccpInfo:=$haccpInfo
$record.recordDate:=$date
$record.result:=$result
$record.deviation:=$deviation
$record.actionContent:=$content
$record.actionOwner:=$owner
$record.actionEvaluation:=$evaluation
$record.manager:=$manager
$record.createdAt:=!2025-03-11!
$record.createdBy:="admin"
$record.updatedAt:=!2025-03-11!
$record.updatedBy:="admin"
$status:=$record.save()
If (Not($status.success))
	ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
End if
