// Function: FlagDuplicateFieldsNoGroup
// Purpose: Adds a boolean column “IsDuplicate” for quick duplicate checks.

(mTable as table, keyColumns as list) =>
let
    DuplicateCounts = Table.Group(mTable, keyColumns, {{"Count", each Table.RowCount(_), Int64.Type}}),
    Merged = Table.Join(mTable, keyColumns, DuplicateCounts, keyColumns, JoinKind.LeftOuter),
    WithFlag = Table.AddColumn(Merged, "IsDuplicate", each [Count] > 1)
in
    WithFlag
