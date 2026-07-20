# Power BI Service Binding

## Before binding

1. Publish `SAP_SCM_EWM_Control_Tower.pbix` to the approved Power BI workspace.
2. Open the report in Power BI Service.
3. Go to page `04 AUTOMATION HUB`.
4. Select a single actionable exception row or filter context before running the flow.

## Fields already designed for the visual

Bind these fields to the Power Automate visual:

- `AutomationCaseID`
- `MaterialID`
- `Plant`
- `Warehouse`
- `ExceptionType`
- `ExceptionScore`
- `ShortageExposure`
- `OverduePOValue`
- `PowerAutomateAction`

## Flow creation sequence

1. In the Power Automate visual, choose `More options`.
2. Choose `Edit`.
3. Create an instant cloud flow using the Power BI trigger.
4. Rebuild the actions from `power_automate_flow_blueprint.json`.
5. Add the approval, audit write, Teams notification and governed SAP BTP API call.
6. Save the flow.
7. Return to the report and assign the saved flow to the visual.
8. Test with one selected case from the latest snapshot date, `2026-06-30`.

## Demo-safe test

For a portfolio demo without a live SAP endpoint, replace the BTP HTTP/custom-connector call with a Compose action that returns:

```json
{
  "statusCode": 202,
  "correlationId": "DEMO-CORR-20260630-001",
  "message": "Accepted by demo BTP action simulator."
}
```

This proves the approval, routing and audit path without writing to SAP.
