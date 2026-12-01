// Function: RemoveSpecialOrInvalidCharacters  
// Purpose: Removes common special or invalid characters from a text value, such as ampersands, hashes, asterisks, 
// angle brackets, quotes, and slashes.

(inputText as text) as text =>
    Text.Remove(
        inputText,
        {"&", "#", "*", ">", "<", """", "'", "(", ")", "/", "\", "@"}
    )
