// btnPrint -- prints the listed monitoring records to a PDF file.
If (FORM Event.code=On Clicked)
	var $docRef : Time
	var $pdfPath : Text

	$docRef:=Create document(""; "pdf")
	If (OK=0)
		return
	End if
	$pdfPath:=Document
	CLOSE DOCUMENT($docRef)

	PrintMonitoringRecords($pdfPath)
End if
