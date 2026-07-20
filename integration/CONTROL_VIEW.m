let
    Source = Csv.Document(
        File.Contents("C:\\Users\\Princess\\Documents\\Codex\\2026-07-19\\tatenda-portfolio-plugin-tatenda-portfolio-personal-2\\outputs\\SAP_SCM_CONTROL_VIEW.csv"),
        [Delimiter = ",", Columns = 65, Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"SnapshotDate", type date}, {"SnapshotTimestamp", type datetime},
            {"MaterialID", type text}, {"MaterialDescription", type text}, {"MaterialGroup", type text},
            {"ABCClass", type text}, {"Plant", type text}, {"PlantName", type text},
            {"Warehouse", type text}, {"StorageLocation", type text}, {"Region", type text},
            {"Country", type text}, {"SupplierID", type text}, {"SupplierName", type text},
            {"SupplierCountry", type text}, {"SupplierTier", type text}, {"SupplierRisk", type text},
            {"MRPController", type text}, {"ProcurementType", type text}, {"UnitOfMeasure", type text},
            {"Currency", type text}, {"UnitCost", Currency.Type}, {"OnHandQty", Int64.Type},
            {"QualityQty", Int64.Type}, {"BlockedQty", Int64.Type}, {"SafetyStock", Int64.Type},
            {"ReorderPoint", Int64.Type}, {"AvgDailyDemand", type number}, {"Demand30D", type number},
            {"InTransitQty", Int64.Type}, {"DaysOfSupply", type number}, {"InventoryValue", Currency.Type},
            {"ShortageQty", type number}, {"ShortageExposure", Currency.Type}, {"ExcessQty", type number},
            {"ExcessInventoryValue", Currency.Type}, {"OpenPOQty", Int64.Type}, {"OverduePOQty", Int64.Type},
            {"OpenPOValue", Currency.Type}, {"OverduePOValue", Currency.Type}, {"DeliveriesDue", Int64.Type},
            {"DeliveriesOnTime", Int64.Type}, {"SupplierOTIFPct", Percentage.Type},
            {"PlannedLeadTimeDays", Int64.Type}, {"ActualLeadTimeDays", Int64.Type},
            {"LeadTimeVarianceDays", Int64.Type}, {"OpenWarehouseTasks", Int64.Type},
            {"CompletedTasks", Int64.Type}, {"TasksWithinSLA", Int64.Type},
            {"OverdueWarehouseTasks", Int64.Type}, {"PickAccuracyPct", Percentage.Type},
            {"DockToStockHours", type number}, {"PutawayBacklog", Int64.Type},
            {"PickingBacklog", Int64.Type}, {"WaveDelayHours", type number},
            {"StockoutRisk", type text}, {"ExceptionScore", Int64.Type}, {"ExceptionType", type text},
            {"AutomationEligible", type logical}, {"AutomationStatus", type text},
            {"AutomationCaseID", type text}, {"PowerAutomateAction", type text},
            {"BTPEventType", type text}, {"EventLatencySeconds", Int64.Type},
            {"DataFreshnessMinutes", Int64.Type}
        }
    ),
    AddSnapshotKey = Table.AddColumn(Typed, "SnapshotKey", each Date.ToText([SnapshotDate], "yyyyMMdd"), type text),
    AddRecordKey = Table.AddColumn(
        AddSnapshotKey,
        "RecordKey",
        each [MaterialID] & "|" & [Plant] & "|" & [Warehouse] & "|" & [SnapshotKey],
        type text
    ),
    AddRiskSort = Table.AddColumn(
        AddRecordKey,
        "RiskSort",
        each if [StockoutRisk] = "Critical" then 1 else if [StockoutRisk] = "High" then 2 else if [StockoutRisk] = "Medium" then 3 else 4,
        Int64.Type
    )
in
    AddRiskSort
