// Function: StandardizeDateFormat
// Purpose: Converts specified columns to nullable date type and flags rows with missing or invalid date values.

let
    StandardizeDateFormat = (mTable as table, dateFields as list) =>
    let
        // Convert specified columns to date type safely
        WithConvertedDates = Table.TransformColumns(
            mTable,
            List.Transform(dateFields, each {_, each try Date.From(_) otherwise null, type nullable date})
        ),

        // Add validation flags for missing or invalid dates
        AddDateFlags = Table.AddColumn(WithConvertedDates, "InvalidDateFlags", each
            let
                MissingList = List.RemoveNulls(
                    List.Transform(dateFields, (col) =>
                        if Record.HasFields(_, col) then
                            let val = Record.Field(_, col)
                            in if val = null then "Invalid " & col else null
                        else
                            "Missing " & col
                    )
                )
            in
                if List.Count(MissingList) > 0 then Text.Combine(MissingList, ", ") else null
        )
    in
        AddDateFlags
in
    StandardizeDateFormat
