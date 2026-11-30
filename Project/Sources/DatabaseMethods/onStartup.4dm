// On Startup database method -- follows the OS language (ja/en/fr, the
// original sample's Japanese is the fallback) and opens the first window.
var $language : Text

$language:=Get database localization(User system localization)
Case of
	: ($language="ja@")
		SET DATABASE LOCALIZATION("ja")
	: ($language="fr@")
		SET DATABASE LOCALIZATION("fr")
	: ($language="en@")
		SET DATABASE LOCALIZATION("en")
	Else
		SET DATABASE LOCALIZATION("ja")
End case
Start
