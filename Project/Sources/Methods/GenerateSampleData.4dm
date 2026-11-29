// GenerateSampleData -- creates the demo data set (fictitious).
//
// Called by On Startup when the database is empty. Also runnable by hand
// (tool4d --startup-method) to rebuild the data after deleting it.
//
// The sample mirrors the original FileMaker app: a carbonated-drink
// bottling line with HACCP plan rows, corrective actions and monitoring
// records.
#DECLARE

var $product : cs.ProductsEntity
var $haccp : cs.HACCPInfosEntity
var $action : cs.CorrectiveActionsEntity
var $record : cs.MonitoringRecordsEntity
var $status : Object

If (ds.Products.all().length>0)
	return
End if

$product:=ds.Products.new()
$product.productNo:="CB-001"
$product.productName:="炭酸飲料水"
StampAudit($product; True)
$status:=$product.save()
If (Not($status.success))
	ALERT("サンプルデータの保存に失敗しました: "+$status.errors[0].message)
	return
End if

// --- HACCP plan row 1: carbonation -----------------------------------------
$haccp:=ds.HACCPInfos.new()
$haccp.product:=$product
$haccp.process:="炭酸ガス注入"
$haccp.hazard:="微生物の残存"
$haccp.occurrenceFactor:="炭酸ガス濃度の低下"
$haccp.controlMeasure:="圧力・液温の管理"
$haccp.controlCriteria:="圧力22kPa以上かつ液温5℃以下"
$haccp.monitoringMethod:="圧力計・温度計による目視点検（1時間ごと）"
$haccp.monitor:="作業責任者"
$haccp.nonconformityCause:="圧力または液温が管理基準を下回った場合"
StampAudit($haccp; True)
$status:=$haccp.save()

$action:=ds.CorrectiveActions.new()
$action.haccpInfo:=$haccp
$action.actionName:="製品の区分け"
$action.actionContent:="基準を外れたロットを区分けし、不良品として表示する"
$action.owner:="青山"
$action.manager:="青山"
StampAudit($action; True)
$status:=$action.save()

$action:=ds.CorrectiveActions.new()
$action.haccpInfo:=$haccp
$action.actionName:="不適合品の処理"
$action.actionContent:="不適合品を廃棄し、処理記録を残す"
$action.owner:="青山"
$action.manager:="青山"
StampAudit($action; True)
$status:=$action.save()

$action:=ds.CorrectiveActions.new()
$action.haccpInfo:=$haccp
$action.actionName:="再開のための修理"
$action.actionContent:="設備を修理・調整し、管理基準を満たすことを確認してから生産を再開する"
$action.owner:="青山"
$action.manager:="青山"
StampAudit($action; True)
$status:=$action.save()

// --- HACCP plan row 2: filling and sealing ---------------------------------
$haccp:=ds.HACCPInfos.new()
$haccp.product:=$product
$haccp.process:="充填・密封"
$haccp.hazard:="微生物の混入"
$haccp.occurrenceFactor:="密封不良"
$haccp.controlMeasure:="密封状態の確認"
$haccp.controlCriteria:="全数外観検査で漏れ・変形がないこと"
$haccp.monitoringMethod:="外観検査と密封試験（2時間ごと）"
$haccp.monitor:="品質管理担当者"
$haccp.nonconformityCause:="密封不良製品が見つかった場合"
StampAudit($haccp; True)
$status:=$haccp.save()

$action:=ds.CorrectiveActions.new()
$action.haccpInfo:=$haccp
$action.actionName:="製品の区分け"
$action.actionContent:="密封不良ロットを区切って保留する"
$action.owner:="青山"
$action.manager:="青山"
StampAudit($action; True)
$status:=$action.save()

// --- HACCP plan row 3: raw material receiving ------------------------------
$haccp:=ds.HACCPInfos.new()
$haccp.product:=$product
$haccp.process:="原料受入"
$haccp.hazard:="異物の混入"
$haccp.occurrenceFactor:="原料の汚損"
$haccp.controlMeasure:="受入検査の実施"
$haccp.controlCriteria:="検査記録があり、規格に適合していること"
$haccp.monitoringMethod:="受入検査記録の確認（ロットごと）"
$haccp.monitor:="受入責任者"
$haccp.nonconformityCause:="規格外の原料が混入した場合"
StampAudit($haccp; True)
$status:=$haccp.save()

// --- monitoring records -----------------------------------------------------
$record:=ds.MonitoringRecords.new()
$record.haccpInfo:=$haccp
$record.recordDate:=Current date-6
$record.result:="適合"
$record.deviation:=""
$record.actionContent:=""
$record.actionOwner:="青山"
$record.actionEvaluation:=""
$record.manager:="青山"
StampAudit($record; True)
$status:=$record.save()

$record:=ds.MonitoringRecords.new()
$record.haccpInfo:=$haccp
$record.recordDate:=Current date-3
$record.result:="不適合"
$record.deviation:="受入検査でラベル表示に不備があった"
$record.actionContent:="当該ロットを返品し、仕入先に再提出を求めた"
$record.actionOwner:="青山"
$record.actionEvaluation:="再発なし。以後の受入検査を強化"
$record.manager:="青山"
StampAudit($record; True)
$status:=$record.save()
