// btnShowAll -- clears the search and shows every monitoring record.
If (FORM Event.code=On Clicked)
	Form.searchText:=""
	LoadMonitoring("")
End if
