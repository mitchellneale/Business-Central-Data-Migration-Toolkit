// Function: CheckCharacterLength
// Purpose: Adds a boolean column to flag any record whose specified text field exceeds the maximum allowed character length.

let
    CheckCharacterLength = (inputTable as table, columnName as text, maxLength as number) as table =>
    let
        newColumnName = columnName & " Over Limit?",
        FlaggedCharacterLength = Table.AddColumn(
            inputTable,
            newColumnName,
            (row) => Text.Length(Record.Field(row, columnName)) > maxLength,
            type logical
        )
    in
        FlaggedCharacterLength
in
    CheckCharacterLength