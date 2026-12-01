// Function: ValidateCurrencyCode
// Purpose: Flags each row as "OK" or "Invalid" based on whether the currency
// code in the specified column is in the provided list of valid codes.

let
ValidateCurrencyCode = (
    CurrencyTable as table,
    ColumnName as text,
    ValidCodes as list
) as table =>
let
    AddCurrencyFlag =
        Table.AddColumn(
            CurrencyTable,
            ColumnName & " - Validity",
            each 
                let
                    val = Text.Upper(Record.Field(_, ColumnName))
                in
                    if List.Contains(ValidCodes, val) then "OK" else "Invalid",
            type text
        )
in
    AddCurrencyFlag
in
ValidateCurrencyCode
