// PrintMonitoringRecords -- prints monitoring records to a PDF file with the
// A4 portrait table form "Print".
//
//	PrintMonitoringRecords($pdfPath)
//
// Prints the entity selection currently loaded in the list form.
// The table form "Print" must declare detail-area markers (markerHeader /
// markerBody): without them the detail area has zero height and the print
// engine emits blank pages. PRINT SELECTION(*) suppresses the print dialog
// and uses the PDF destination set above.
#DECLARE($pdfPath : Text)

var $selection : cs.MonitoringRecordsSelection

$selection:=Form.records
If ($selection=Null) || ($selection.length=0)
	ALERT(Localized string("Alert_NoRecords"))
	return
End if

USE ENTITY SELECTION($selection)

SET PRINT OPTION(Destination option; 3; $pdfPath)
SET PRINT OPTION(Orientation option; 1)
FORM SET OUTPUT([MonitoringRecords]; "Print")
OPEN PRINTING JOB
PRINT SELECTION([MonitoringRecords]; *)
CLOSE PRINTING JOB

// printing jobs are non-blocking since v20 R4: wait until the spooler has
// actually written the file (it appears asynchronously after CLOSE PRINTING JOB)
// $pdfPath comes from Document (Create document), which is a platform path:
// File() defaults to fk posix path, so the path type must be declared.
var $pdfFile : 4D.File
var $same; $size : Integer
$pdfFile:=File($pdfPath; fk platform path)
$same:=0
While ($same<10)
	$size:=$pdfFile.size
	If ($size>0)
		$same:=$same+1
	End if
	DELAY PROCESS(Current process; 10)
End while
