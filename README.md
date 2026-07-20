# SAP SCM / MM / EWM Supply Chain Control Tower

This portfolio project is a fictional, decision-oriented Power BI control tower for a multi-region industrial manufacturer. It demonstrates how SAP S/4HANA MM, Purchasing and Inventory data can be combined with SAP EWM execution signals, SAP BTP events, SAP Datasphere modelling and Power Automate workflows.

## What business problems the report solves

1. **Shortages are detected too late.** The report ranks stockout exposure using days of supply, shortage quantity, unit cost and exception severity so planners can protect production before a line stops.
2. **Excess stock and shortages coexist.** Inventory and excess-value views identify working capital that can be redeployed between plants rather than purchased again.
3. **Supplier delay is disconnected from business impact.** OTIF, lead-time variance, overdue purchase-order value and shortage exposure are presented together for supplier recovery decisions.
4. **Warehouse backlog is diagnosed after SLA failure.** EWM task SLA, overdue warehouse tasks, picking/putaway backlog, wave delay, pick accuracy and dock-to-stock time expose the operational constraint.
5. **Exception handling is manual.** Power Automate scenarios create governed approvals and notifications, while approved write-back is routed through an SAP BTP API layer.
6. **Events and analytics are fragmented.** The target pattern uses S/4HANA/EWM events through SAP Integration Suite and Event Mesh, models governed data in SAP Datasphere, and serves Power BI through an approved HANA consumption path.

## What the data represents

The primary table contains **7,320 fictional daily snapshots** covering **1 May–30 June 2026**. Its grain is exactly one row per:

`Snapshot date × material × plant × warehouse`

There are 30 materials and four plant/warehouse combinations. Each snapshot combines inventory, demand, purchase-order, supplier, EWM, automation and event-latency measures. All organisations, transactions, suppliers, events and outcomes are synthetic.

## What the report measures

| KPI | Business definition | Decision supported |
|---|---|---|
| Inventory Value | Latest-snapshot on-hand quantity × unit cost | Working-capital exposure |
| Shortage Exposure | Latest-snapshot shortage quantity × unit cost | Production-risk prioritisation |
| Critical Materials | Distinct materials at Critical stockout risk | Planner work queue |
| Critical Exceptions | Latest-snapshot material/plant records with Critical stockout risk | Exception escalation |
| Supplier OTIF | On-time deliveries ÷ deliveries due | Supplier recovery and sourcing |
| Overdue PO Value | Value of open purchase-order quantity past due | Expedite prioritisation |
| EWM Task SLA | Completed tasks within SLA ÷ completed tasks | Warehouse service health |
| Pick Accuracy | Task-weighted picking accuracy | Quality and rework risk |
| Automation Coverage | Automated, approved or in-approval cases ÷ eligible cases | Manual-effort reduction |
| Event Latency | Average BTP event transit time in seconds | Integration reliability |

Latest-snapshot KPIs deliberately prevent balance and backlog measures from being summed across dates. Trend measures preserve the date context so operating changes remain visible.

### Validated latest snapshot — 30 June 2026

- Inventory value: **12,867,453.97**
- Shortage exposure: **870,705.24**
- Overdue PO value: **877,121.25**
- Supplier OTIF: **92.97%**
- EWM task SLA: **95.30%**
- Critical stockout-risk exceptions: **4**
- Automation coverage: **100% of 5 eligible cases**

These figures are synthetic and are included so a reviewer can reconcile the PBIX cards against the source workbook and CSV.

## Report pages

- **01 Control Tower** — executive health, critical exceptions, shortage trend and plant drivers.
- **02 MM Procurement** — supplier OTIF, overdue PO exposure, lead-time variance and supplier recovery.
- **03 EWM Execution** — task SLA, overdue tasks, backlog, pick accuracy and dock-to-stock performance.
- **04 Automation Hub** — Power Automate eligibility, approval status, BTP event latency and governed actions.

## Live Power BI demo

The fictional report is published through Power BI Service and can be explored in a browser:

**[Open the live SAP SCM control tower](https://app.powerbi.com/view?r=eyJrIjoiNWRiOWI0YTAtMWZmZC00NzJkLWEzYjQtNzg2ODg3N2U5NGI5IiwidCI6ImE0ZGI4ZDY1LTE0NDItNDMyNC05NWM4LTRjNDc0NmY1NjcxNiJ9)**

This is a Power BI **Publish to web** link. Anyone with the URL can view the synthetic portfolio report without signing in.

## Target architecture

`SAP S/4HANA MM + SAP EWM → BTP Integration Suite / Event Mesh → SAP Datasphere → Power Query / Power BI → Power Automate → approved BTP API write-back`

The included workbook/CSV simulates the final SAP Datasphere analytical view. It is not a live SAP connection. In production, credentials remain in approved gateways/connections and are never embedded in the report, documentation or flow definitions.

## Power Automate scenarios

- Critical shortage: approval request to the Materials Manager, then a governed BTP API request for expedite or stock transfer.
- Supplier delay: supplier-recovery approval and procurement notification.
- EWM backlog: capacity-action approval for the Warehouse Manager.
- Excess inventory: inter-plant redeployment review.
- Event latency: integration incident only; no SAP business write-back.

The build pack includes a Power Automate implementation folder with a flow blueprint, SAP BTP request schema, example payload, audit-table design, environment variables and Power BI Service binding steps. This is tenant-safe by design: it contains no secrets, live SAP URLs or embedded credentials.

## Files

- `SAP_SCM_EWM_Control_Tower.pbix` — interactive Power BI report.
- `SAP_SCM_EWM_Fictional_Control_Tower_Data.xlsx` — styled source model, data dictionary and validation.
- `SAP_SCM_CONTROL_VIEW.csv` — portable analytical-view extract used by Power Query.
- `SAP_SCM_Control_Tower_Background.png` — premium 16:9 report canvas background.
- `SAP_SCM_Control_Tower_Preview.png` — captured executive-page preview.
- `SAP_SCM_Control_Tower_Build_Pack.zip` — Power Query M, DAX, theme, automation implementation assets and architecture documentation.

## Refresh and deployment

For a portfolio demo, refresh from the included CSV. For production, replace the file source step with an SAP HANA/Datasphere connector, validate the navigation object and query folding, configure an on-premises data gateway where required, apply least-privilege security and test refresh in the target Power BI workspace. A public URL is intentionally not created until the completed report has been reviewed and publishing is explicitly authorised.
