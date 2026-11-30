![version](https://img.shields.io/badge/version-21.2%20LTS-E23089)
![platform](https://img.shields.io/static/v1?label=platform&message=mac-arm&color=blue)

# FMP_HACCPAdmin

[日本語](#日本語) | [English](#english)

---

## 日本語

Claris FileMaker のサンプルアプリ「HACCP管理」を 4D に移植したデモです。製品ごとの HACCP（危害要因分析）情報、改善措置、モニタリング記録を ORDA で管理します。

### このデモでわかること

* `.4DCatalog` にリレーションと参照整合（拒否／連鎖削除）を定義し、ORDA のリレーション属性（`$entity.product:=$product` など）で親子レコードを扱う方法
* モーダル詳細ダイアログを「確認」で保存、「キャンセル」でレコード残なしにする標準的な編集フロー（`DIALOG` + `$form.accepted`）
* エンティティセレクションリストボックス（`listboxType: "collection"`）と `This.relation.attr` による列の表示
* 作成日時・作成者スタンプを共通メソッド `StampAudit` で一括管理する方法
* テーブルフォーム（A4 縦）と `PRINT SELECTION` による帳票印刷の構成

### はじめかた

1. 4D 21.2 LTS 以降で `Project/FMP_HACCPAdmin.4DProject` を開きます（21.2 LTS build 21.100691 で動作確認済み）。
2. 初回起動時に `Data/` が作成され、サンプルデータ（製品 4 件、HACCP 情報 7 件、改善措置 21 件、モニタリング記録 6 件）が自動登録されます。データは元の FileMaker サンプルと同じ日本語データです。
3. 起動すると「HACCP管理」ホームウィンドウが開きます。

### デモの進めかた

1. ホームの「製品・HACCP情報登録」→ 製品一覧。検索（製品名／製品番号の部分一致）、新規作成、ダブルクリックで詳細表示。
2. 製品詳細の「HACCP情報」一覧から工程を選んで編集。HACCP 情報詳細で 8 項目（工程・危害要因・発生要因・管理手段・管理基準・モニタリング方法・モニタリング者・不適合の原因）を編集し、改善措置を追加／削除できます。
3. ホームの「モニタリング・改善措置記録」→ 記録一覧。日付・工程・結果・逸脱内容を表示し、新規作成時は対象工程を一覧から選択します。「印刷(PDF)」で A4 縦の「改善措置記録」を PDF に出力します。
4. 製品は HACCP 情報が存在する間削除できません（参照整合「拒否」）。HACCP 情報を削除すると配下の改善措置・記録は確認ダイアログの後、連鎖削除されます。

### しくみ

* 起動は `onStartup` → `Start`（ワーカー 1 でウィンドウ再利用、`DIALOG("Home"; *)` のノンブロッキング起動）。
* 一覧→詳細は `OpenProductDetail` / `OpenHACCPInfoDetail` / `OpenCorrectiveActionDetail` / `OpenMonitoringDetail` の共通パターン。保存は確認時のみ、`StampAudit` が監査項目を更新します。
* 詳細フォームはフォームデータオブジェクトの `Form.entity` にエンティティを載せて `DIALOG` に渡します。

### 既知の制限

* 帳票印刷（印刷(PDF)）はコードがドキュメントどおりに実装されていることを確認済みですが、移植作業環境の印刷レイヤーがすべてのフォームで空の PDF を返すため、出力内容までは検証できていません。

### データを作り直すには

`Data/` フォルダーを削除して再起動すると、空のデータファイルにサンプルデータが再生成されます（`GenerateSampleData` は既存データがある場合は何もしません）。サンプルデータの言語は日本語固定です。

---

## English

A 4D port of the Claris FileMaker sample app "HACCP管理" (HACCP administration). Products, per-product HACCP hazard analysis rows, corrective actions and monitoring records are managed with ORDA.

### What it demonstrates

* Referential integrity (reject / cascade delete) declared in the `.4DCatalog` and used through ORDA relation attributes (`$entity.product:=$product`)
* The standard modal edit flow: save only on confirmation, cancel leaves no record (`DIALOG` + `$form.accepted`)
* Entity-selection list boxes (`listboxType: "collection"`) with columns bound to `This.relation.attr`
* Central created/updated stamps via the shared `StampAudit` method
* Report printing with an A4 portrait table form and `PRINT SELECTION`

### Requirements

* 4D 21.2 LTS or later (verified with 21.2 LTS build 21.100691 on macOS arm64)
* No network access, no components, no extra disk space

### Getting started

1. Open `Project/FMP_HACCPAdmin.4DProject` in 4D.
2. On first launch the data file is created and sample data is seeded automatically (4 products, 7 HACCP rows, 21 corrective actions, 6 monitoring records, all in Japanese).
3. The "HACCP管理" home window opens.

### Running the demo

1. Home → 製品・HACCP情報登録: product list with contains-search, create, double-click to edit.
2. Product detail → HACCP info detail: edit the eight hazard-analysis fields, add/remove corrective actions.
3. Home → モニタリング・改善措置記録: monitoring record list; new records pick their HACCP row from a picker list; 印刷(PDF) writes the A4 report to a PDF file.
4. Deleting a product is blocked while HACCP rows exist; deleting an HACCP row cascades to its actions and records after confirmation.

### How it works

* Startup: `onStartup` → `Start` (worker 1, window reuse by title, non-blocking `DIALOG("Home"; *)`).
* List → detail: `OpenProductDetail` / `OpenHACCPInfoDetail` / `OpenCorrectiveActionDetail` / `OpenMonitoringDetail` share one pattern; `StampAudit` maintains the audit fields.
* Detail forms carry the entity in the form data object (`Form.entity`) passed to `DIALOG`.

### Points of interest

* `Project/Sources/catalog.4DCatalog` -- tables, relations and integrity rules
* `Project/Sources/Methods/GenerateSampleData.4dm` -- the sample data set (mirrors the original FileMaker sample data)
* `Project/Sources/Methods/StampAudit.4dm` -- created/updated stamping
* `Project/Sources/TableForms/4/Print/form.4DForm` -- the A4 report layout

### Printing

The 印刷(PDF) button writes a PDF per monitoring record with the `Print` table form. Three details keep it working:

* The form is 760 pt tall with `markerHeader: 0` / `markerBody: 760`. Without markers the detail area has zero height and every print path (`PRINT SELECTION`, `Print form`, 4D's bundled `print_form_to_file`) silently emits blank pages -- `Print form` returning 0 is the tell. But the form must also be *shorter* than the paper: the print engine offsets the form ~18 pt from the page top and breaks pages at the printable boundary, so an 842 pt (full A4) form pushes its bottom content onto a spill page and adds a blank trailing page to every record.
* Labels are 160 pt wide so the longest French strings ("Méthode de surveillance") fit on one line; narrower labels word-wrap and get clipped to their first word at 18 pt height.
* `PRINT SELECTION(…; *)` suppresses the print dialog because the PDF destination is already set with `SET PRINT OPTION(Destination option; 3; path)`; the destination must be set *before* `OPEN PRINTING JOB`, the path is a platform path (`Document`) so the later `File(path; fk platform path)` must declare the type, and since 20 R4 the spooler writes the file asynchronously after `CLOSE PRINTING JOB`, so the method waits for it to appear.

### Rebuilding the data

Delete the `Data/` folder and relaunch: `GenerateSampleData` re-seeds an empty data file and does nothing when data already exists. The sample data language is Japanese only.

### Known limitations

* Each monitoring record prints as a full A4 page; a record whose deviation/action text is long continues onto an extra page.

---

## Modernisation notes

Ported from the Claris FileMaker sample "HACCP管理" (hdi2/0144). Mapping decisions:

| FileMaker | 4D | Note |
|---|---|---|
| 製造商品 | `Products` | product number unique |
| 製品情報（HACCP） | `HACCPInfos` | 8 hazard-analysis fields |
| 改善措置 | `CorrectiveActions` | cascade-deleted with its HACCP row |
| 改善措置記録 | `MonitoringRecords` | 結果（モニタリング結果）is free text: measurement values plus a pass/fail judgement |
| 年/月/日 + 午前/午後 timestamps | `Date` fields | time of day dropped |

* Table/field identifiers are English for ORDA/LSP reliability.
* The UI is localised with XLIFF in three languages -- English, Japanese and French (`Resources/{en,ja,fr}.lproj/`). English is the XLIFF source language; Japanese is the original sample's language and the runtime fallback. `onStartup` follows the OS language (`Get database localization(User system localization)` → `SET DATABASE LOCALIZATION`), falling back to Japanese. All user-visible strings live in `tools/localisation/strings.json`, which generates the paired XLIFF files; form JSON uses `:xliff:` references and methods use `Localized string`. Sample **data** stays Japanese under every UI language.
* The layouts follow the original FileMaker sample's screenshots in spirit: a title band on each window, search controls on the title row of the list windows, and a Home hub with two cards (heading, description and a "Go >" button each).
* The original FileMaker layouts and sample data were extracted from the `.fmp12` file with [fmptools](https://github.com/evanmiller/fmptools) (`fmp2json`), which dumps every table's columns and records as JSON; the seeded data in `GenerateSampleData` mirrors it. FileMaker itself is not installed on the porting machine.
* The original records carry full timestamps (年/月/日 + 午前/午後); the port stores dates only (`createdAt`/`updatedAt`/`recordDate`).

## References

* [4D ORDA -- Entity selections](https://developer.4d.com/docs/ORDA/entitySelectionClass)
* [4D -- PRINT SELECTION](https://developer.4d.com/docs/commands/print-selection)
* [4D -- SET PRINT OPTION](https://developer.4d.com/docs/commands/set-print-option)
* [fmptools](https://github.com/evanmiller/fmptools) -- used to extract the original FileMaker schema and sample data

## Screenshots

![Home](docs/images/home.png)
![Product list](docs/images/productlist.png)
![Product detail with HACCP rows](docs/images/productdetail-data.png)
![HACCP info detail with corrective actions](docs/images/haccpinfo-data.png)
![Monitoring list](docs/images/monitoringlist.png)
![Monitoring detail](docs/images/monitoringdetail-data.png)
![Printed monitoring report](docs/images/print-report.png)

The UI also runs in English and French (chosen from the OS language at startup):

![Product list (English)](docs/images/productlist-en.png)
![Home (French)](docs/images/home-fr.png)
