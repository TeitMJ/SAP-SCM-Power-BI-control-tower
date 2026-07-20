# Power Automate Exception Flow Specification

## Flow: SAP SCM Exception Approval and Governed Action

### Trigger

Use the Power Automate visual in Power BI. Pass only the selected exception context:

- `AutomationCaseID`
- `MaterialID`
- `Plant`
- `Warehouse`
- `ExceptionType`
- `ExceptionScore`
- `ShortageExposure`
- `OverduePOValue`
- `PowerAutomateAction`

### Processing

1. Validate that exactly one actionable case is selected.
2. Read the rule by exception type and derive the approval owner/SLA.
3. Create an approval with a concise business-impact summary.
4. If rejected, write the decision to the audit store and notify the requester.
5. If approved, call the approved SAP BTP API endpoint using a connection reference.
6. Persist the correlation ID, decision, approver, timestamp, response code and retry count.
7. Notify the operational owner and refresh or update the case status.

### Routing

| Exception | Owner | SLA | Approved action |
|---|---|---:|---|
| Critical material shortage | Materials Manager | 2h | Expedite or stock-transfer request |
| Supplier delay | Procurement Lead | 4h | Supplier recovery request |
| EWM backlog | Warehouse Manager | 1h | Capacity / wave-adjustment request |
| Excess inventory | Inventory Manager | 12h | Redeployment proposal |
| Event latency | Integration CoE | 1h | Incident only; no business write-back |

### Guardrails

- Use environment variables and connection references; never embed credentials or production URLs.
- Apply data-loss-prevention policies to Power BI, Teams/Approvals and the approved HTTP/custom connector.
- Include idempotency key `AutomationCaseID` on the BTP request.
- Retry transient failures only; route persistent failures to an incident/dead-letter process.
- Restrict the flow to the report workspace/security group and log every decision.

### Portfolio status

This is an implementation-ready flow design. It intentionally contains no tenant secrets or live SAP write-back endpoint. The report visual can be bound to the fields above once the target Power Platform environment and governed BTP API are available.
