# SAP SCM Automation Audit Table

Use Dataverse for production governance. A SharePoint list is acceptable for a lightweight portfolio demo.

## Table name

`sap_scm_automation_audit`

## Columns

| Column | Type | Required | Notes |
|---|---|---:|---|
| AutomationCaseID | Text | Yes | Primary business key from Power BI. |
| MaterialID | Text | Yes | Selected material. |
| Plant | Text | Yes | Selected plant. |
| Warehouse | Text | Yes | Selected EWM warehouse. |
| ExceptionType | Choice | Yes | Shortage, supplier delay, EWM backlog, excess inventory or event latency. |
| ExceptionScore | Decimal | Yes | Prioritisation score passed from the report. |
| RequestedAction | Text | Yes | Action suggested by the report. |
| Decision | Choice | Yes | Approved, Rejected, Failed, Incident Only. |
| Approver | Text | Yes | Approval owner who responded. |
| DecisionTimeUtc | DateTime | Yes | Approval or rejection timestamp. |
| ApprovalComments | Multiline text | No | Comments entered by approver. |
| BTPStatusCode | Number | No | HTTP/custom connector status code. |
| BTPCorrelationID | Text | No | Correlation ID returned by BTP API. |
| RetryCount | Number | Yes | Number of transient retries attempted. |
| AutomationStatus | Choice | Yes | Approval Pending, SLA Escalated, Action Completed, Rejected or Failed. |
| ErrorMessage | Multiline text | No | Last failure message when applicable. |

## Governance notes

- Retain the audit table for at least the same period as the related supply-chain exception history.
- Restrict edit access to the flow service account and platform administrators.
- Report consumers should have read-only access only where audit visibility is approved.
