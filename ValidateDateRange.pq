// Function: ValidateDateRange
// Purpose: Flags dates that are missing or outside a defined range.

let
    ValidateDateRange = (DateTable as table, DateColumn as text, MinDate as date, MaxDate as date) as table =>
    let
        AddDateFlag = Table.AddColumn(DateTable, DateColumn & " - Validity", each
            let
                val = try Date.From(Record.Field(_, DateColumn)) otherwise null
            in
                if val = null then "Missing"
                else if val < MinDate or val > MaxDate then "Out-of-Range"
                else "OK"
        )
    in
        AddDateFlag
in
    ValidateDateRange