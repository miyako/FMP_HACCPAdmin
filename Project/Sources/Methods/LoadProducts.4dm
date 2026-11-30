// LoadProducts -- (re)loads the product list into the current form.
//
//	LoadProducts($searchText)
//
// Pass "" to show every product.
#DECLARE($searchText : Text)

var $selection : cs.ProductsSelection

If (Length($searchText)>0)
	$selection:=ds.Products.query("productName = :1 || productNo = :2"; "@"+$searchText+"@"; "@"+$searchText+"@")
Else
	$selection:=ds.Products.all()
End if

Form.products:=$selection.orderBy("productNo")
Form.currentProduct:=Null
Form.statusText:=Replace string(Localized string("Status_Count"); "{1}"; String($selection.length))
