# SAP Supply Chain Control Tower — Solution Architecture

## Production pattern

```mermaid
flowchart LR
    S4["SAP S/4HANA\nMM • Purchasing • Inventory"] -->|"Released views + business events"| BTP["SAP BTP\nIntegration Suite + Event Mesh"]
    EWM["SAP EWM\nTasks • Waves • Backlog • SLA"] -->|"Events / approved APIs"| BTP
    BTP -->|"Delta / event delivery"| DSP["SAP Datasphere\nGoverned analytical model"]
    DSP -->|"SAP HANA consumption path"| PQ["Power Query\nTypes • quality rules • keys"]
    PQ --> PBI["Power BI semantic model\nDAX • RLS • diagnostics"]
    PBI -->|"Exception context"| PA["Power Automate\nApprovals • Teams • audit log"]
    PA -->|"Approved request only"| API["BTP API layer\nvalidation • idempotency • retry"]
    API --> S4
    API --> EWM
```

## Layer responsibilities

| Layer | Responsibility | Key controls |
|---|---|---|
| S/4HANA / EWM | System of record and operational execution | Authorisation, released interfaces, change logs |
| SAP BTP | Integration, event routing and governed write-back | Retry, dead-letter queue, idempotency, API policy |
| SAP Datasphere | Harmonised business semantics and analytical view | Lineage, freshness, data quality, ownership |
| Power Query / Power BI | Semantic measures, diagnostics and interactive decisions | Gateway, RLS, reconciliation, deployment pipeline |
| Power Automate | Approval orchestration, notifications and audit | DLP, connection references, owner, timeout/escalation |

## Data contract

- Grain: one daily row per material × plant × warehouse.
- Natural dimensions: snapshot date, material, plant, warehouse, supplier.
- Balance measures: only valid at the selected/latest snapshot.
- Flow measures: daily trend values may aggregate across the selected period.
- Currency: fictional USD consolidated reporting currency.
- Freshness: `DataFreshnessMinutes`; event transport: `EventLatencySeconds`.

## Production design notes

- Near-real-time does not mean every layer must be streaming. Use business events for urgent exceptions and delta/replication patterns for analytical state.
- Power Automate must not write directly to SAP database tables. It calls an approved BTP/API service after business approval.
- The portfolio PBIX uses a local fictional extract. Replace only the Power Query source/navigation step when promoting to Datasphere; keep stable field names and the semantic layer.
