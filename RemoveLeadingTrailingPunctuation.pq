// Function: RemoveLeadingTrailingPunctuation  
// Purpose: Removes leading and trailing punctuation characters (such as “!”, “.”, “,”, “;”, “:”, “?” and “-”) from a specific column in a table.

(TextTable as table, ColumnName as text) as table =>
let
    CleanedTable = Table.TransformColumns(TextTable, {{ColumnName, each Text.Trim(_, {"!", ".", ",", ";", ":", "?", "-"}), type text}})
in
    CleanedTable
