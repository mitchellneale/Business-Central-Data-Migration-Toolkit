// Function: StandardizeTextFormat
// Purpose: Dynamically applies a specified text transformation function
// (e.g., Text.Upper, Text.Lower, Text.Proper) to all text or nullable text columns in a table.

(tableToTransform as table, transformFunction as function) as table =>
let
    // Get all text or nullable text columns dynamically
    TextColumns = List.Select(
        Table.ColumnNames(tableToTransform),
        each Type.Is(Value.Type(Table.Column(tableToTransform, _){0}), type text)
            or Type.Is(Value.Type(Table.Column(tableToTransform, _){0}), type nullable text)
    ),

    // Apply the chosen transformation (Upper, Lower, Proper)
    StandardizedTextFormat = Table.TransformColumns(
        tableToTransform,
        List.Transform(TextColumns, each {_, transformFunction, type text})
    )
in
    StandardizedTextFormat
