// Function: ValidateNumericFields
// Purpose: Checks specified fields for null or non-numeric values.

let
    ValidateNumericFields = (mTable as table, numericFields as list) =>
    let
        // Convert specified columns to numbers safely
        WithConvertedNumbers =
            Table.TransformColumns(
                mTable,
                List.Transform(numericFields, each { _, each try Number.From(_) otherwise null, type nullable number })
            ),

        // Add validation flags for non-numeric or missing values
        AddNumericFlags =
            Table.AddColumn(
                WithConvertedNumbers,
                "InvalidNumericFlags",
                each
                    let
                        InvalidList =
                            List.RemoveNulls(
                                List.Transform(
                                    numericFields,
                                    (col) =>
                                        if Record.HasFields(_, col) then
                                            let val = Record.Field(_, col) in
                                                if val = null then "Invalid: " & col else null
                                        else "Missing: " & col
                                )
                            )
                    in
                        if List.Count(InvalidList) > 0 then Text.Combine(InvalidList, "; ") else null,
                type nullable text
            ),

        // Add convenience boolean for quick filtering
        WithBoolean =
            Table.AddColumn(
                AddNumericFlags,
                "HasInvalidNumeric",
                each [InvalidNumericFlags] <> null,
                type logical
            )
    in
        WithBoolean
in
    ValidateNumericFields
