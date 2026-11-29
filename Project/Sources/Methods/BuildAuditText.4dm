// BuildAuditText -- one-line audit summary for a detail form.
//
//	$text:=BuildAuditText($entity)
#DECLARE($entity : 4D.Entity) -> $text : Text

var $created; $updated : Text

$created:="—"
$updated:="—"

If ($entity.createdAt#Null)
	$created:=String($entity.createdAt)
End if
If ($entity.createdBy#Null)
	$created+=" ("+$entity.createdBy+")"
End if

If ($entity.updatedAt#Null)
	$updated:=String($entity.updatedAt)
End if
If ($entity.updatedBy#Null)
	$updated+=" ("+$entity.updatedBy+")"
End if

$text:="作成: "+$created+" / 修正: "+$updated
