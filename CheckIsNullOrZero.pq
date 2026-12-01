// Function: CheckIsNullOrZero
// Purpose: Adds two columns, one listing which fields are null, blank, or zero (for numeric fields),
// and one boolean column summarizing whether any issues exist per row. 

let
    // If not supplied, assume zero is invalid only for numeric fields that are included in 'fields'
    CheckIsNullOrZero = (mTable as table, fields as list, optional zeroInvalidFor as nullable list) =>
    let
        ZeroSet = if zeroInvalidFor = null then fields else zeroInvalidFor,

        WithFlags =
            Table.AddColumn(
                mTable,
                "NullOrZeroFlags",
                each
                    let
                        ProblemList =
                            List.RemoveNulls(
                                List.Transform(
                                    fields,
                                    (field) =>
                                        if Record.HasFields(_, field) then
                                            let
                                                val = Record.Field(_, field),
                                                // Treat null or empty/whitespace text as invalid
                                                isNull = (val = null),
                                                isBlankText =
                                                    (Value.Is(val, type text) and Text.Trim(val) = ""),
                                                // Zero check only if field is in ZeroSet
                                                checkZero = List.Contains(ZeroSet, field),
                                                // zero when numeric = 0 or text parses to 0 (e.g., "0", "0.00")
                                                isZero =
                                                    if checkZero then
                                                        let tryNum = try Number.From(val)
                                                        in if tryNum[HasError] then false else tryNum[Value] = 0
                                                    else false
                                            in
                                                if isNull or isBlankText or isZero then "Invalid: " & field else null
                                        else "Missing: " & field
                                )
                            )
                    in
                        if List.Count(ProblemList) > 0 then Text.Combine(ProblemList, "; ") else null,
                type nullable text
            ),

        WithBoolean =
            Table.AddColumn(
                WithFlags,
                "HasNullOrZero",
                each [NullOrZeroFlags] <> null,
                type logical
            )
    in
        WithBoolean
in
    CheckIsNullOrZero
