// Function: CheckMultipleOutliers
// Purpose: Flags numeric values that fall outside acceptable ranges defined by a list of rules.

(CheckTable as table, Rules as list) as table =>
let
    AddFlags = Table.AddColumn(CheckTable, "Outlier Flags", each
        let
            OutlierList = List.RemoveNulls(
                List.Transform(Rules, (rule) =>
                    let
                        col = rule[Column],
                        minVal = rule[Min],
                        maxVal = rule[Max],
                        val = try Record.Field(_, col) otherwise null
                    in
                        if val <> null and (val < minVal or val > maxVal) then "Outlier - " & col else null
                )
            )
        in
            if List.Count(OutlierList) > 0 then Text.Combine(OutlierList, "; ") else null
    )
in
    AddFlags