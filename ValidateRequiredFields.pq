// Function: ValidateRequiredFieldsArePopulated
// Purpose: Validate a semicolon-delimited flag of required fields that are null or missing

let
    ValidateRequiredFieldsArePopulated = (mTable as table, requiredFields as list) =>
    let
        // Build a semicolon-delimited flag of required fields that are null or missing
        AddMissingFlags = 
            Table.AddColumn(
                mTable,
                "MissingRequiredFlags",
                each
                    let
                        MissingList =
                            List.RemoveNulls(
                                List.Transform(
                                    requiredFields,
                                    (col) =>
                                        if Record.HasFields(_, col) then
                                            let v = Record.Field(_, col)
                                            in if v = null then "Missing: " & col else null
                                        else "Missing: " & col
                                )
                            )
                    in
                        if List.Count(MissingList) > 0
                        then Text.Combine(MissingList, "; ")
                        else null,
                type nullable text
            ),

        // Convenience boolean for quick filtering/reporting
        AddBoolean =
            Table.AddColumn(
                AddMissingFlags,
                "HasMissingRequired",
                each [MissingRequiredFlags] <> null,
                type logical
            )
    in
        AddBoolean
in
    ValidateRequiredFieldsArePopulated
