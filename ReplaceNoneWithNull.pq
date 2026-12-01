// Function: ReplaceNoneWithNull
// Purpose: Replaces all instances of the value "None" in a specified column with null values.

(ReplaceTable as table, ColumnName as text, OldValue as any, NewValue as any) as table =>
let
    UpdatedTable = Table.ReplaceValue(ReplaceTable, OldValue, NewValue, Replacer.ReplaceValue, {ColumnName})
in
    UpdatedTable
