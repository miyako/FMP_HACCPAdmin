//%attributes = {"invisible":true}
// addHaccp -- creates one HACCP plan row and returns its entity.
#DECLARE($product : cs.ProductsEntity; $process : Text; $hazard : Text; $occurrence : Text; $measure : Text; $criteria : Text; $method : Text; $monitor : Text; $cause : Text; $stamp : Date) -> $out : cs.HACCPInfosEntity

var $status : Object

$out:=ds.HACCPInfos.new()
$out.product:=$product
$out.process:=$process
$out.hazard:=$hazard
$out.occurrenceFactor:=$occurrence
$out.controlMeasure:=$measure
$out.controlCriteria:=$criteria
$out.monitoringMethod:=$method
$out.monitor:=$monitor
$out.nonconformityCause:=$cause
$out.createdAt:=$stamp
$out.createdBy:="admin"
$out.updatedAt:=$stamp
$out.updatedBy:="admin"
$status:=$out.save()
If (Not($status.success))
	ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
End if
