// Function: TrimWhitespaceAndCleanCharacters
// Purpose: Converts all columns in a table to text, then trims whitespace and cleans non-printable characters from each cell.


(tableToClean as table) =>
let
    ConvertAllColumnsToText = Table.TransformColumnTypes(
        tableToClean,
        List.Transform(
            Table.ColumnNames(tableToClean),
            each {_, type text}
        )
    ),

    TrimmedWhitespaceAndCleanedCharacters = Table.TransformColumns(
        ConvertAllColumnsToText,
        List.Transform(
            Table.ColumnNames(ConvertAllColumnsToText),
            each {_, each Text.Clean(Text.Trim(_)), type text}
        )
    )
in
    TrimmedWhitespaceAndCleanedCharacters
