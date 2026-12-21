// Synthetic example. Inputs are named tables supplied locally for the demo.
let
    ERPSource = SyntheticERPIssues,
    FleetSource = SyntheticFleetConsumption,
    Mapping = SyntheticCategoryMap,
    Required = {"SyntheticRecordKey", "SyntheticItemKey", "IssueQty"},
    Missing = List.Difference(Required, Table.ColumnNames(ERPSource)),
    CheckedERP = if List.Count(Missing) > 0 then error "ERP sample schema is incomplete." else ERPSource,
    CleanDescription = Table.TransformColumns(CheckedERP, {
        {"ItemDescription", each Text.Upper(Text.Trim(Text.Clean(_))), type text}
    }),
    Mapped = Table.NestedJoin(CleanDescription, {"NormalizedDescription"}, Mapping,
        {"NormalizedDescription"}, "CategoryLookup", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Mapped, "CategoryLookup", {"CategoryKey"}, {"CategoryKey"}),
    MarkUnmapped = Table.ReplaceValue(Expanded, null, "REVIEW", Replacer.ReplaceValue, {"CategoryKey"}),
    Typed = Table.TransformColumnTypes(MarkUnmapped, {{"IssueQty", Int64.Type}}, "en-US")
in
    Typed
