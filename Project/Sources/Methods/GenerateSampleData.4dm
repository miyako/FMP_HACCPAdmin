// GenerateSampleData -- seeds the demo data set.
//
// Called by On Startup when the database is empty. Also runnable by hand
// (tool4d --startup-method) to rebuild the data after deleting it.
//
// The data is the original FileMaker sample ("HACCP管理", hdi2/0144),
// extracted from the .fmp12 file with fmptools (fmp2json): 4 products,
// 7 HACCP plan rows, 21 corrective actions and 6 monitoring records.
// FileMaker timestamps were simplified to dates.
#DECLARE

var $products : Collection
var $productIds : Collection
var $p : Object
var $haccp : cs.HACCPInfosEntity
var $haccpIds : Collection
var $status : Object

If (ds.Products.all().length>0)
	return
End if

// --- products ----------------------------------------------------------------
$products:=New collection()
$productIds:=New collection()
$products.push(New object("no"; "1"; "name"; "炭酸飲料水"; "created"; !2025-03-11!))
$products.push(New object("no"; "2"; "name"; "ミネラルウォーター"; "created"; !2025-03-11!))
$products.push(New object("no"; "3"; "name"; "カステラ"; "created"; !2025-03-13!))
$products.push(New object("no"; "4"; "name"; "仕出し弁当"; "created"; !2025-03-13!))

For each ($p; $products)
	var $product : cs.ProductsEntity
	$product:=ds.Products.new()
	$product.productNo:=$p.no
	$product.productName:=$p.name
	$product.createdAt:=$p.created
	$product.createdBy:="admin"
	$product.updatedAt:=$p.created
	$product.updatedBy:="admin"
	$status:=$product.save()
	If (Not($status.success))
		ALERT(Localized string("Alert_SeedFailed")+$status.errors[0].message)
		return
	End if
	$productIds.push($product)
End for each

// --- HACCP plan rows (order: product index, then original row order) ---------
$haccpIds:=New collection()

// 炭酸飲料水 -- 炭酸ガス注入
$haccp:=addHaccp($productIds[0]; "炭酸ガス注入"; "微生物の残存"; "炭酸ガス注入不足による微生物静菌効果の減少"; "炭酸ガスの圧力と液温を適切に管理する"; "炭酸ガスの圧力が22kPA以上かつ液温が5℃以下であること。"; "モニタリング者が圧力計及び温度計で管理基準を満たしているか確認する"; "家洲"; "炭酸ガスの圧力yが22ｋＰＡ未満、又は液温が5℃を超えた"; !2025-03-11!)
// 炭酸飲料水 -- 搬送
$haccpIds.push($haccp)
$haccp:=addHaccp($productIds[0]; "搬送"; "微生物の増殖"; "常温で搬送することによる微生物の増殖"; "搬送中の温度を適切に管理する"; "温度が10℃未満であること"; "温度計で管理基準を満たしているか確認する"; "青山"; "温度が10℃以上となっていた。"; !2025-03-11!)
$haccpIds.push($haccp)
// ミネラルウォーター -- 搬送
$haccp:=addHaccp($productIds[1]; "搬送"; "微生物の増殖"; "常温で搬送することによる微生物の増殖"; "搬送中の温度を適切に管理する"; "温度が10℃未満であること"; "温度計で管理基準を満たしているか確認する"; "廣井"; "温度が10℃以上となっていた。"; !2025-03-11!)
$haccpIds.push($haccp)
// ミネラルウォーター -- 保管
$haccp:=addHaccp($productIds[1]; "保管"; "微生物の増殖"; "常温で保管することによる微生物の増殖"; "保管中の温度を適切に管理する"; "製品を冷蔵庫内で保管している。また、冷蔵庫の開閉時には冷蔵庫内の温度を確認する"; "温度計で管理基準を満たしているか確認する"; "廣井"; "温度が10℃以上となっていた。"; !2025-03-11!)
$haccpIds.push($haccp)
// カステラ -- 焼成
$haccp:=addHaccp($productIds[2]; "焼成"; "病原微生物の残存"; "加熱温度と時間の不足により病原微生物が残存する"; "適切な加熱温度・時間で管理する"; "焼成装置内を180℃以上、50分間以上に保つ"; "装置内が180℃以上になったことを目視確認し、開始・終了（50分後）時間を確認し記録する"; "青山"; "焼成装置内で 180℃以上加熱できなかった。もしくは、50 分以上加熱できなかった。"; !2025-03-13!)
$haccpIds.push($haccp)
// 仕出し弁当 -- 加熱（揚げ物）
$haccp:=addHaccp($productIds[3]; "加熱（揚げ物）"; "病原微生物の残存"; "加熱温度と時間の不足により病原微生物が残存する"; "適正な加熱温度・時間で管理する"; "フライヤーの油温　170℃以上　2 分以上"; "油温、加熱時間を計測する"; "家洲"; "フライヤーの油温　170℃以上で 2 分以上の加熱ができなかった"; !2025-03-13!)
$haccpIds.push($haccp)
// 仕出し弁当 -- 冷却
$haccp:=addHaccp($productIds[3]; "冷却"; "病原微生物の増殖"; "冷却不足により病原微生物（耐熱芽胞菌）が増殖する"; "急速に冷却する"; "真空冷却機に入れ 60 分以内に中心温度を 5℃以下にする"; "真空冷却機のタイマーが 60 分に設定され、冷却終了後中心温度が 5℃以下になっていることを確認する"; "青山"; "真空冷却機のタイマーが 60 分に設定されていなかった、又は冷却終了後中心温度が5℃を超えていた"; !2025-03-13!)
$haccpIds.push($haccp)

// --- corrective actions (21, grouped per HACCP row) --------------------------
addAction($haccpIds[0]; "製品の区分け"; "管理基準を満たしていない製品を区分けする"; "家洲"; "青山")
addAction($haccpIds[0]; "不適合品の処理"; "該当製品を廃棄する"; "家洲"; "青山")
addAction($haccpIds[0]; "再開のための修理"; "原因を特定し、正常に圧入できるよう修理する"; "家洲"; "青山")
addAction($haccpIds[1]; "不適合製品の廃棄"; "対象の製品をすべて廃棄する。"; "青山"; "廣井")
addAction($haccpIds[1]; "業者への連絡"; "搬送業者へ連絡し、不適合原因を確認する。"; "青山"; "廣井")
addAction($haccpIds[2]; "業者への連絡"; "搬送業者へ連絡し、不適合原因を確認する。"; "廣井"; "家洲")
addAction($haccpIds[2]; "不適合製品の廃棄"; "対象の製品をすべて廃棄する。"; "廣井"; "家洲")
addAction($haccpIds[3]; "責任者への報告"; "責任者に基準を超えていたことを報告する。"; "廣井"; "青山")
addAction($haccpIds[3]; "製品の取り出し"; "冷蔵庫内の製品を全て取り出す。"; "廣井"; "青山")
addAction($haccpIds[3]; "対象製品の廃棄"; "対象製品の廃棄を行う。"; "廣井"; "青山")
addAction($haccpIds[3]; "原因の特定"; "不適合原因の調査を行う。"; "廣井"; "青山")
addAction($haccpIds[4]; "製品の区分け"; "ラインを止め焼成できなかった製品を区分けする"; "青山"; "家洲")
addAction($haccpIds[4]; "再開のための修理"; "正常に焼成できるように機器を修理・復旧させる"; "青山"; "家洲")
addAction($haccpIds[4]; "機器の校正"; "温度計、タイマーの校正"; "青山"; "家洲")
addAction($haccpIds[4]; "不適合品の処理"; "不適合品は廃棄する"; "青山"; "家洲")
addAction($haccpIds[5]; "製品の区分け"; "加熱できなかった製品を分ける"; "家洲"; "青山")
addAction($haccpIds[5]; "不適合品の処理"; "廃棄"; "家洲"; "青山")
addAction($haccpIds[5]; "再開のための修理"; "原因を特定し、正常に加熱できるよう復旧させる"; "家洲"; "青山")
addAction($haccpIds[6]; "製品の区分け"; "冷却できなかった製品を分ける"; "青山"; "家洲")
addAction($haccpIds[6]; "不適合品の処理"; "廃棄"; "青山"; "家洲")
addAction($haccpIds[6]; "再開のための修理"; "原因を特定し、正常に加熱できるよう復旧させる"; "青山"; "家洲")

// --- monitoring records (6, original dates and free-text results) ------------
addRecord($haccpIds[0]; !2025-03-11!; "圧力：23kPA\n液温：3℃\n管理基準を満たしており、問題なし。"; ""; ""; ""; ""; "")
addRecord($haccpIds[1]; !2025-03-11!; "温度：5℃\n管理基準を満たしており、問題なし。"; ""; ""; ""; ""; "")
addRecord($haccpIds[2]; !2025-03-11!; "温度：24℃\n管理基準を満たしていないため、改善措置記録を作成。\nまた、対象商品は廃棄するため2025年3月11日の保管工程のモニタリングは不要となる。"; "搬送中の温度が24℃となっていた。"; "業者への連絡を行い、対象商品の納入を中止し廃棄を行った。\n原因は業者側のミス（冷蔵設定の入れ忘れ）であった。"; "廣井"; "措置内容に問題なし。\n商品の廃棄にかかった費用と製品の費用は搬送業者に請求済み。"; "家洲")
addRecord($haccpIds[4]; !2025-03-11!; "装置内の温度が190℃であることを確認。\n開始時刻が10：10、終了時刻が11：05であり50分以上保っていたことを確認。\n管理基準を満たしており、問題なし。"; ""; ""; ""; ""; "")
addRecord($haccpIds[5]; !2025-03-11!; "フライヤーの油温：180℃\n加熱時間：3分\n管理基準を満たしており、問題なし。"; ""; ""; ""; ""; "")
addRecord($haccpIds[6]; !2025-03-11!; "真空冷却器のタイマーが75分となっていた。\n管理基準を満たしていないため、改善措置記録を作成。"; "真空冷却器のタイマーが60分ではなく75分に設定されており、急速な冷却を行えていなかった。"; "冷却を行えていなかった製品を区分けし、廃棄を行った。\n真空冷却器の設定を確認したところ、3月10日に真空冷却器の再起動を実施した際にタイマー設定がデフォルトの75分のままになっており、担当者が時間を設定し直していなかった。"; "青山"; "措置内容に問題なし。\n真空冷却器の再起動時のマニュアルにタイマーを設定する手順が記載されていなかったため、マニュアルに追記。"; "家洲")
