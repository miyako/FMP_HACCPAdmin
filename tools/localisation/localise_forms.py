#!/usr/bin/env python3
"""One-shot localisation + layout pass for the FMP_HACCPAdmin forms.

Replaces Japanese literals with :xliff: IDs (see tools/localisation/strings.json)
and restacks the forms to match the original FileMaker sample's look in spirit:
a title band on every window, the search controls on the title row of the list
windows, and the Home hub laid out as two cards with Go > buttons.
Run from the database folder: python3 tools/localisation/localise_forms.py
"""
import json

X = ":xliff:"

def T(s):  # localise form JSON text values
    return X + s

def load(path):
    with open(path, encoding="utf-8-sig") as f:
        return json.load(f)

def save(path, d):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(d, f, ensure_ascii=False, indent=2)
        f.write("\n")

def objs(form):
    for page in form["pages"]:
        if isinstance(page, dict) and page.get("objects"):
            yield page["objects"]

def page_objects(form):
    """The single page that holds the form's objects."""
    return [o for o in objs(form) if o][-1]

def shift(objects, dy):
    for o in objects.values():
        if "top" in o:
            o["top"] += dy

def add_title(objects, text_id, width=300):
    objects["titleText"] = {
        "type": "text", "class": "header",
        "top": 14, "left": 20, "width": width, "height": 24,
        "text": T(text_id),
    }

def set_headers(objects, mapping):
    for name, o in objects.items():
        if o.get("type") == "listbox":
            for col in o.get("columns", []):
                hdr = col.get("header") or {}
                if hdr.get("name") in mapping:
                    hdr["text"] = T(mapping[hdr["name"]])
                    col["header"] = hdr

# ---------------------------------------------------------------- Home
p = "Project/Sources/Forms/Home/form.4DForm"
f = load(p)
f["windowTitle"] = T("App_Title")
f["windowMinHeight"] = f["windowMaxHeight"] = 360
home = page_objects(f)
home.clear()
home.update({
    "titleText": {"type": "text", "class": "title", "top": 20, "left": 20,
                  "width": 440, "height": 40, "text": T("App_Title")},
    "userText": {"type": "text", "top": 64, "left": 20, "width": 440, "height": 18,
                 "fontSize": 12, "stroke": "#666666", "text": T("Home_Login")},
    "card1Title": {"type": "text", "class": "cardTitle", "top": 100, "left": 40,
                   "width": 300, "height": 22, "text": T("Title_Products")},
    "card1Desc": {"type": "text", "class": "cardDesc", "top": 126, "left": 40,
                  "width": 300, "height": 56, "text": T("Home_CardProducts_Desc")},
    "btnGo1": {"type": "button", "class": "primary", "style": "flat", "top": 134,
               "left": 360, "width": 90, "height": 32, "text": T("Button_Go"),
               "method": "ObjectMethods/btnProducts.4dm", "events": ["onClick"]},
    "rule1": {"type": "line", "top": 196, "left": 40, "width": 410, "height": 1,
              "stroke": "#d9d9d9", "lineCap": "square"},
    "card2Title": {"type": "text", "class": "cardTitle", "top": 212, "left": 40,
                   "width": 300, "height": 22, "text": T("Title_Monitoring")},
    "card2Desc": {"type": "text", "class": "cardDesc", "top": 238, "left": 40,
                  "width": 300, "height": 72, "text": T("Home_CardMonitoring_Desc")},
    "btnGo2": {"type": "button", "class": "primary", "style": "flat", "top": 262,
               "left": 360, "width": 90, "height": 32, "text": T("Button_Go"),
               "method": "ObjectMethods/btnMonitoring.4dm", "events": ["onClick"]},
    "btnClose": {"type": "button", "top": 314, "left": 20, "width": 100, "height": 28,
                 "text": T("Button_Close"), "method": "ObjectMethods/btnClose.4dm",
                 "events": ["onClick"]},
    "statusText": {"type": "input", "class": "status", "top": 318, "left": 130,
                   "width": 330, "height": 20, "dataSource": "Form.statusText",
                   "enterable": False, "focusable": False},
})
save(p, f)

# ------------------------------------------------------- list windows
def relist(path, title_id, placeholder_id, headers):
    f = load(path)
    f["windowTitle"] = T(title_id)
    for o in objs(f):
        o.pop("lblSearch", None)
        add_title(o, title_id)
        o["inpSearch"]["placeholder"] = T(placeholder_id)
        set_headers(o, headers)
    save(path, f)

p = "Project/Sources/Forms/ProductList/form.4DForm"
f = load(p)
f["windowTitle"] = T("Title_Products")
o = page_objects(f)
o.pop("lblSearch")
add_title(o, "Title_Products")
o["inpSearch"].update({"left": 340, "top": 18, "width": 160, "height": 24,
                       "placeholder": T("Search_Products")})
o["btnSearch"].update({"left": 508, "top": 16, "width": 60, "height": 24,
                       "text": T("Button_Search")})
o["btnShowAll"].update({"left": 572, "top": 16, "width": 60, "height": 24,
                        "text": T("Button_ShowAll")})
set_headers(o, {"hdrNo": "Field_ProductNo", "hdrName": "Field_ProductName",
                "hdrCount": "Field_HaccpCount"})
for btn, key in [("btnNew", "Button_New"), ("btnShow", "Button_Show"),
                 ("btnDelete", "Button_Delete"), ("btnClose", "Button_Close")]:
    o[btn]["text"] = T(key)
save(p, f)

p = "Project/Sources/Forms/MonitoringList/form.4DForm"
f = load(p)
f["windowTitle"] = T("Title_Monitoring")
o = page_objects(f)
o.pop("lblSearch")
add_title(o, "Title_Monitoring")
o["inpSearch"].update({"left": 400, "top": 18, "width": 180, "height": 24,
                       "placeholder": T("Search_Records")})
o["btnSearch"].update({"left": 588, "top": 16, "width": 60, "height": 24,
                       "text": T("Button_Search")})
o["btnShowAll"].update({"left": 652, "top": 16, "width": 60, "height": 24,
                        "text": T("Button_ShowAll")})
set_headers(o, {"hdrDate": "Field_Date", "hdrProcess": "Field_Process",
                "hdrResult": "Field_Result", "hdrDeviation": "Field_Deviation"})
for btn, key in [("btnNew", "Button_New"), ("btnShow", "Button_Show"),
                 ("btnDelete", "Button_Delete"), ("btnPrint", "Button_Print"),
                 ("btnClose", "Button_Close")]:
    o[btn]["text"] = T(key)
save(p, f)

# ----------------------------------------------------- detail windows
def detail(path, title_id, texts, headers, dy=32):
    f = load(path)
    f["windowTitle"] = T(title_id)
    for o in objs(f):
        shift(o, dy)
        add_title(o, title_id)
        for name, key in texts.items():
            if name in o:
                o[name]["text"] = T(key)
        set_headers(o, headers)
    f["windowMinHeight"] = f["windowMaxHeight"] = f["windowMinHeight"] + dy
    save(path, f)

detail("Project/Sources/Forms/ProductDetail/form.4DForm", "Title_ProductDetail",
       {"lblNo": "Field_ProductNo", "lblName": "Field_ProductName",
        "sectionHaccp": "Section_HaccpInfo",
        "btnAddHaccp": "Button_Add", "btnEditHaccp": "Button_Edit",
        "btnDeleteHaccp": "Button_Delete", "btnCancel": "Button_Cancel",
        "btnAccept": "Button_Accept"},
       {"hdrProcess": "Field_Process", "hdrHazard": "Field_Hazard",
        "hdrCriteria": "Field_Criteria"})

detail("Project/Sources/Forms/HACCPInfoDetail/form.4DForm", "Title_HACCPInfo",
       {"lblProcess": "Field_Process", "lblHazard": "Field_Hazard",
        "lblOccurrence": "Field_Occurrence", "lblControlMeasure": "Field_ControlMeasure",
        "lblCriteria": "Field_Criteria", "lblMonitoringMethod": "Field_MonitoringMethod",
        "lblMonitor": "Field_Monitor", "lblNonconformity": "Field_NonconformityCause",
        "sectionActions": "Section_Actions",
        "btnAddAction": "Button_Add", "btnEditAction": "Button_Edit",
        "btnDeleteAction": "Button_Delete", "btnCancel": "Button_Cancel",
        "btnAccept": "Button_Accept"},
       {"hdrActionName": "Field_ActionName", "hdrActionContent": "Field_ActionContent",
        "hdrOwner": "Field_Owner", "hdrManager": "Field_Manager"})

detail("Project/Sources/Forms/MonitoringDetail/form.4DForm", "Title_Monitoring",
       {"sectionTarget": "Section_Target", "lblDate": "Field_Date",
        "lblResult": "Field_Result", "lblDeviation": "Field_Deviation",
        "lblActionContent": "Field_ActionContent", "lblActionOwner": "Field_ActionOwner",
        "lblEvaluation": "Field_Evaluation", "lblManager": "Field_ManagerName",
        "btnCancel": "Button_Cancel", "btnAccept": "Button_Accept"},
       {"hdrProduct": "Field_ProductName", "hdrProcess": "Field_Process",
        "hdrCriteria": "Field_Criteria"})

detail("Project/Sources/Forms/CorrectiveActionDetail/form.4DForm", "Title_CorrectiveAction",
       {"lblActionName": "Field_ActionName", "lblActionContent": "Field_ActionContent",
        "lblOwner": "Field_Owner", "lblManager": "Field_Manager",
        "btnCancel": "Button_Cancel", "btnAccept": "Button_Accept"},
       {})

# ---------------------------------------------------------- print form
p = "Project/Sources/TableForms/4/Print/form.4DForm"
f = load(p)
o = page_objects(f)
texts = {"printTitle": "Print_Title", "lblDate": "Field_Date", "lblProcess": "Field_Process",
         "lblCriteria": "Field_Criteria", "lblMethod": "Field_MonitoringMethod",
         "lblDeviation": "Field_Deviation", "lblActionContent": "Field_ActionContent",
         "lblActionOwner": "Field_ActionOwner", "lblEvaluation": "Field_Evaluation",
         "lblManager": "Field_ManagerName", "lblResult": "Field_Result"}
for name, key in texts.items():
    if name in o:
        o[name]["text"] = T(key)
save(p, f)

print("forms localised")
