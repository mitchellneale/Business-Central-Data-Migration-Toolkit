// Function: RemoveDuplicateFields
// Purpose: Flags duplicate rows and labels them as "Kept" or "Removed".

(mTable as table, keyColumns as list) as table =>
let
    // Count occurrences for each key
    DuplicateCounts = Table.Group(mTable, keyColumns, {{"Count", each Table.RowCount(_), Int64.Type}}),

    // Join back to original table
    Merged = Table.Join(mTable, keyColumns, DuplicateCounts, keyColumns, JoinKind.LeftOuter),

    // Add flag for duplicates
    WithFlag = Table.AddColumn(Merged, "IsDuplicate", each [Count] > 1),

    // Add flag for "Kept" vs. "Removed"
    AddStatus = Table.AddColumn(WithFlag, "DuplicateStatus", each if [IsDuplicate] then "Removed" else "Kept")
in
    AddStatus
