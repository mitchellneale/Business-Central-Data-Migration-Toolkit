// Function: NormalizeAddress
// Purpose: Normalizes address strings into standard format.

(AddressTable as table, AddressColumn as text) as table =>
let
    AddNormalizedAddress = Table.AddColumn(AddressTable, "Normalized Address", each
        let
            raw = Text.Trim(Record.Field(_, AddressColumn)),
            noExtraSpaces = Text.Combine(List.Select(Text.Split(raw, " "), each _ <> ""), " "),
            // Split into components (basic assumption: Street, City, State, Postal)
            parts = Text.Split(noExtraSpaces, ","),
            street = if List.Count(parts) > 0 then Text.Trim(parts{0}) else null,
            city = if List.Count(parts) > 1 then Text.Trim(parts{1}) else null,
            state = if List.Count(parts) > 2 then Text.Upper(Text.Trim(parts{2})) else null,
            postal = if List.Count(parts) > 3 then Text.Trim(parts{3}) else null,
            normalized = street & ", " & city & ", " & state & " " & postal
        in
            normalized
    )
in
    AddNormalizedAddress