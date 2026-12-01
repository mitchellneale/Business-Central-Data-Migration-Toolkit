// Function: MainQueryVerbose
// Purpose: A fully commented version of the transformation sequence,
// showing how each Power Query function fits into the migration process.

let
    // Step 0: Define your source table from the current workbook
    Source = Excel.CurrentWorkbook(){[Name=""]}[Content],

    // Step 1 - Trim whitespace and clean unwanted characters from all columns
    Step1 = TrimWhitespaceAndCleanCharacters(Source),

    // Step 2 - Remove leading and trailing punctuation from text fields
    Step2 = RemoveLeadingTrailingPunctuation(Step1),

    // Step 3 - Remove special or invalid characters (e.g., non-printable symbols)
    Step3 = RemoveSpecialOrInvalidCharacters(Step2),

    // Step 4 - Replace occurrences of "None", null, empty, etc. with null for consistency
    Step4 = ReplaceNoneWithNull(Step3),

    // Step 5 - Replace specific text values based on predefined rules (e.g., fix typos)
    Step5 = ReplaceByValue(Step4),

    // Step 6 - Standardize text format (e.g. proper case, uppercase/lowercase)
    Step6 = StandardizeTextFormat(Step5),

    // Step 7 - Standardize date formats across all date columns
    Step7 = StandardizeDateFormat(Step6),

    // Step 8 - Format phone numbers into a consistent pattern
    Step8 = FormatPhoneNumber(Step7),

    // Step 9 - Format email addresses (e.g., lowercase, remove spaces)
    Step9 = FormatEmailAddress(Step8),

    // Step 10 - Normalize address fields (e.g., remove extra spaces, fix abbreviations)
    Step10 = NormalizeAddress(Step9),

    // Step 11 - Validate that all required fields are populated
    Step11 = ValidateRequiredFields(Step10),

    // Step 12 - Check for null or zero values in critical numeric fields
    Step12 = CheckNullOrZero(Step11),

    // Step 13 - Check character length constraints for specific fields
    Step13 = CheckCharacterLength(Step12),

    // Step 14 - Validate date ranges (e.g., ensure dates are within acceptable limits)
    Step14 = ValidateDateRange(Step13),

    // Step 15 - Validate currency codes against allowed values
    Step15 = ValidateCurrencyCode(Step14),

    // Step 16 - Validate numeric fields to correct decimal places
    Step16 = ValidateNumericFields(Step15),

    // Step 17 - Validate lookup fields against reference tables
    Step17 = ValidateLookupFields(Step16),

    // Step 18 - Flag duplicate records based on key fields
    Step18 = FlagDuplicateFields(Step17),

    // Step 19 - Flag duplicate fields (no grouping)
    Step19 = FlagDuplicateFieldsNoGroup(Step18),

    // Step 20 - Remove duplicates but keep one unique entry
    Step20 = RemoveDuplicateFields(Step19),

    // Step 21 - Check for outliers or data errors in numeric fields
    Step21 = CheckOutliersOrErrors(Step20),

    // Final output after all transformations and validations
    FinalStep = Step21

in
    FinalStep