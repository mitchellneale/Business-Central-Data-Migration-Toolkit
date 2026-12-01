// Function: FlagDuplicateFields
// Purpose: Groups data by one or more key columns (e.g., “No.”) and adds a DuplicateCount column.

(mTable as table, keyColumns as list) =>
let
    Grouped = Table.Group(mTable, keyColumns, {
        {"AllRows", each _, type table},
        {"DuplicateCount", each Table.RowCount(_), Int64.Type}
    }),
    Expanded = Table.ExpandTableColumn(Grouped, "AllRows", Table.ColumnNames(mTable))
in
    Expanded