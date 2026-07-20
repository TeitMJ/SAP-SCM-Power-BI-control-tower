# Power Automate Environment Variables

Create these in the target Power Platform solution before building the flow.

| Name | Type | Example value | Purpose |
|---|---|---|---|
| `SAP_BTP_API_BASE_URL` | Text | `https://btp-api.example.com/scm/actions` | Base URL for the governed BTP API or custom connector. |
| `SAP_BTP_DESTINATION_NAME` | Text | `S4HANA_SCM_ACTIONS` | BTP destination used by the API layer. |
| `SAP_AUTOMATION_AUDIT_TABLE` | Text | `sap_scm_automation_audit` | Audit table/list used by the flow. |
| `SAP_AUTOMATION_NOTIFY_TEAM` | Text | `SAP SCM Exception Desk` | Teams channel or group used for notifications. |
| `SAP_AUTOMATION_REQUESTER_EMAIL` | Text | `powerbi-service@tenant.example` | Default requester identity for demo runs. |

Do not store secrets here. Use connection references, Azure Key Vault-backed custom connectors, managed identities or approved tenant secret handling.
