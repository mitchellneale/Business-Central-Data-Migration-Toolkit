// Function: FormatPhoneNumber  
// Purpose: Cleans and formats phone numbers by removing extensions and non-digit characters, and standardizing them into a readable format.

(PhoneTable as table, PhoneColumn as text) as table =>  
let  
    AddFormattedPhone = Table.AddColumn(PhoneTable, "Formatted_Phone", each  
        let  
            raw = Text.Upper(Record.Field(_, PhoneColumn)),  
            noExt = Text.BeforeDelimiter(raw, "EXT", 1),  
            digits = Text.Select(noExt, {"0".."9"}),  
            formatted =  
                if Text.Length(digits) = 10 then  
                    Text.Middle(digits, 0, 3) & "-" & Text.Middle(digits, 3, 3) & "-" & Text.End(digits, 4)  
                else if Text.Length(digits) > 10 then  
                    Text.Start(digits, Text.Length(digits) - 10) & "-" &  
                    Text.Middle(digits, Text.Length(digits) - 10, 3) & "-" &  
                    Text.Middle(digits, Text.Length(digits) - 7, 3) & "-" &  
                    Text.End(digits, 4)  
                else digits  
        in  
            formatted  
    )  
in  
    AddFormattedPhone
