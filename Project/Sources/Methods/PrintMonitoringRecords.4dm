// PrintMonitoringRecords -- prints monitoring records to a PDF file with the
// A4 portrait table form "Print".
//
//	PrintMonitoringRecords($pdfPath)
//
// Prints the entity selection currently loaded in the list form.
// Note: verified to compile and run; the print layer of this test host
// produced empty PDF pages for every form (including 4D's own bundled
// print_form_to_file), so the rendered output could not be verified here.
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
PRINT SELECTION([MonitoringRecords]; >)
CLOSE PRINTING JOB

// printing jobs are non-blocking since v20 R4: give the spooler a moment
var $pdfFile : 4D.File
var $same; $size : Integer
$pdfFile:=File($pdfPath)
$same:=0
While ($same<10)
	$size:=$pdfFile.size
	If ($size>0)
		$same:=$same+1
	End if
	DELAY PROCESS(Current process; 10)
End while
