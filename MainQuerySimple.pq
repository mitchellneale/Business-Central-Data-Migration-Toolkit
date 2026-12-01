// Function: MainQuerySimple
// Purpose: A streamlined example of a full data transformation pipeline.   
// Applies all modular functions sequentially to produce a fully cleaned dataset ready for import.

let
    Source = Excel.CurrentWorkbook(){[Name=""]}[Content],
    Step01 = TrimWhitespaceAndCleanCharacters(Source),
    Step02 = RemoveLeadingTrailingPunctuation(Step01),
    Step03 = RemoveSpecialOrInvalidCharacters(Step02),
    Step04 = ReplaceNoneWithNull(Step03),
    Step05 = ReplaceByValue(Step04),
    Step06 = StandardizeTextFormat(Step05),
    Step07 = StandardizeDateFormat(Step06),
    Step08 = FormatPhoneNumber(Step07),
    Step09 = FormatEmailAddress(Step08),
    Step10 = NormalizeAddress(Step09),
    Step11 = ValidateRequiredFields(Step10),
    Step12 = CheckIsNullOrZero(Step11),
    Step13 = CheckCharacterLength(Step12),
    Step14 = ValidateDateRange(Step13),
    Step15 = ValidateCurrencyCode(Step14),
    Step16 = ValidateNumericFields(Step15),
    Step17 = RoundNumericFields(Step16),
    Step18 = ValidateLookupFields(Step17),
    Step19 = FlagDuplicateFields(Step18),
    Step20 = FlagDuplicateFieldsNoGroup(Step19),
    Step21 = RemoveDuplicateFields(Step20),
    Step22 = CheckOutliersOrErrors(Step21),
    FinalStep = Step22
in
    FinalStep