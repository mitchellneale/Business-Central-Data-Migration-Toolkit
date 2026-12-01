// Function: ValidateLookupFields
// Purpose: Flags fields that are missing or contain values not found in reference lookup tables
// Usage: takes a list of rules: [Column = "ColName", ReferenceTable = table, ReferenceKey = "Key"]
// Optional: allowNulls = true lets nulls pass as valid

let
    ValidateLookupFields = (aTable as table, rules as list, optional allowNulls as nullable logical) =>
    let
        // Default: nulls are NOT allowed
        AllowNulls = if allowNulls = null then false else allowNulls,

        // Precompute buffered reference lists (case-insensitive) once per rule
        PrecomputedRules =
            List.Transform(
                rules,
                (r as record) =>
                    let
                        col = r[Column],
                        refTbl = r[ReferenceTable],
                        refKey = r[ReferenceKey],
                        refValsRaw = List.RemoveNulls(Table.Column(refTbl, refKey)),
                        // Normalize to uppercase text for stable comparisons across types/text
                        refVals = List.Buffer(List.Transform(refValsRaw, each Text.Upper(Text.From(_))))
                    in
                        [Column = col, RefList = refVals]
            ),

        // Add flags per row
        AddInvalidLookupFlags =
            Table.AddColumn(
                aTable,
                "InvalidLookupFlags",
                each
                    let
                        Problems =
                            List.RemoveNulls(
                                List.Transform(
                                    PrecomputedRules,
                                    (pr as record) =>
                                        let
                                            col = pr[Column],
                                            refList = pr[RefList]
                                        in
                                            if not Record.HasFields(_, col) then
                                                "Missing - " & col
                                            else
                                                let
                                                    v = Record.Field(_, col)
                                                in
                                                    if v = null then
                                                        if AllowNulls then null else "Missing - " & col
                                                    else
                                                        let
                                                            compVal = Text.Upper(Text.From(v))
                                                        in
                                                            if List.Contains(refList, compVal) then null else "Invalid - " & col
                                )
                            )
                    in
                        if List.Count(Problems) > 0 then Text.Combine(Problems, "; ") else null,
                type nullable text
            ),

        // Convenience boolean
        WithHasInvalidLookup =
            Table.AddColumn(
                AddInvalidLookupFlags,
                "HasInvalidLookup",
                each [InvalidLookupFlags] <> null,
                type logical
            )

    in
        WithHasInvalidLookup
in
    ValidateLookupFields

