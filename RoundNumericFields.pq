// Function: RoundNumericFields
// Purpose: Rounds numeric values in a column to a set number of decimal places.

(RoundedTable as table, ColumnName as text, DecimalPlaces as number) as table =>
let
    RoundedTable = Table.TransformColumns(RoundedTable, {{ColumnName, each Number.Round(_, DecimalPlaces), type number}})
in
    RoundedTable