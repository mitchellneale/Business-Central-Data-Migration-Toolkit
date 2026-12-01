// Function: ReplaceValueInColumn
// Purpose: Replaces all instances of a specified value in a specified column with a new value.

(ReplaceTable as table, ColumnName as text, OldValue as any, NewValue as any) as table =>
let
    UpdatedTable = Table.ReplaceValue(ReplaceTable, OldValue, NewValue, Replacer.ReplaceValue, {ColumnName})
in
    UpdatedTable
