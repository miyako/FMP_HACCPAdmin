// StampAudit -- stamps the audit fields of an entity.
//
//	StampAudit($entity; $isCreate)
//
// $isCreate TRUE sets the creation fields, otherwise the modification fields.
#DECLARE($entity : 4D.Entity; $isCreate : Boolean)

var $today : Date
var $user : Text

$today:=Current date
$user:=Current user

If ($isCreate)
	$entity.createdAt:=$today
	$entity.createdBy:=$user
End if

$entity.updatedAt:=$today
$entity.updatedBy:=$user
