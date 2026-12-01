// Function: FormatEmailAddress  
// Purpose: Cleans and extracts the email address from messy input by removing extra characters and normalizing format.

(EmailTable as table, EmailColumn as text) as table =>  
let  
    AddCleanEmail = Table.AddColumn(EmailTable, "Clean Email", each  
        let  
            raw = Text.Trim(Record.Field(_, EmailColumn)),           // Remove leading/trailing spaces  
            noSpaces = Text.Remove(raw, {" "}),                      // Remove all spaces  
            beforeComma = Text.BeforeDelimiter(noSpaces, ",", 1),   // Take text before first comma  
            emailOnly = Text.BeforeDelimiter(beforeComma, ";", 1),  // Handle semicolon if present  
            finalEmail = Text.Lower(emailOnly)                      // Normalize to lowercase  
        in  
            finalEmail  
    )  
in  
    AddCleanEmail
