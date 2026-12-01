# Business Central Data Migration Toolkit

## Description

A library of reusable Power Query (`.pq`) functions designed to support data migration and cleanup from legacy ERP systems, such as Microsoft Dynamics NAV, into Microsoft Dynamics 365 Business Central (BC). The functions support data transformation and validation for multi-table imports using Configuration Packages for tables such as Customers, Ship-to Addresses, and Vendors.

---

## Objective

To accelerate Business Central data migration with modular Power Query utilities that handle:

- Cleaning and trimming text
- Validating formats and field lengths
- Flagging or correcting common import issues
- Automating repeatable transformations
- Mapping and validating lookup fields

These functions clean and validate source data before import, helping to minimize manual cleanup and reduce errors during migration.

---

## Technologies

- **Power Query M Language** – primary tool for data transformation
- **Excel (Power Query Editor)** – staging and shaping source data
- **Power BI Desktop** – alternative platform for data staging and transformation
- **Dynamics 365 Business Central** – target system for data migration
- **Configuration Packages** – import method for migrating master data into Business Central
- **SQL Server Management Studio (SSMS)** – export method for extracting master data from NAV
- **VS Code and Git CLI** – code editing and version control

---

## Function Index

| Function Name | Purpose |
|---|---|
| `TrimWhitespaceAndCleanCharacters.pq` | Strips leading/trailing spaces and invisible characters |
| `RemoveSpecialOrInvalidCharacters.pq` | Removes ampersands, quotes, and other specified symbols |
| `CheckCharacterLength.pq` | Flags fields exceeding specified character limits |
| `StandardizeTextFormat.pq` | Converts text to Upper, Lower, or Proper case |
| `ValidateNumericFields.pq` | Validates numeric field formats and flags conversion issues |
| `ValidateRequiredFields.pq` | Checks whether required fields like `Name` or `Posting Group` are populated |
| `FlagDuplicateFields.pq` | Flags duplicate values in key fields (e.g. `No.`) |
| `RemoveDuplicateFields.pq` | Removes duplicate records from the dataset |
| `ValidateLookupFields.pq` | Confirms values exist in a reference/lookup table |
| `StandardizeDateFormat.pq` | Converts and validates date columns |
| `ValidateDateRange.pq` | Flags invalid or out-of-bounds date entries |
| `ReplaceNoneWithNull.pq` | Converts "None" to null in nullable fields |
| `ReplaceValueInColumn.pq` | Replaces values in specified fields (e.g. "United States" → "US") |
| `RoundNumericFields.pq` | Rounds numeric fields to consistent decimal places |
| `FormatPhoneNumber.pq` | Re-formats 10-digit US phone numbers as `XXX-XXX-XXXX` |
| `RemoveLeadingTrailingPunctuation.pq` | Strips periods, commas, etc. from field edges |
| `MainQuerySimple.pq` | Example of a clean, compact transformation sequence |
| `MainQueryVerbose.pq` | Same transformation sequence, with comments for clarity and readability |

---

## Usage Guide

Each function is designed to be modular and reusable. Functions can be added to the Power Query Editor as needed during the data transformation process.

### Step-by-Step Migration Workflow

1. **Extract Data**
   - Use **SQL Server Management Studio (SSMS)** to query and export data tables from a legacy ERP system (e.g., NAV).
   - Save the results as a `.txt` or `.csv` file.

2. **Import into Excel**
   - In Excel, go to the **Data** tab → *Get Data from Text/CSV*.
   - Load the file and open the **Power Query Editor**.

3. **Apply Power Query Functions**
   - Open the *Advanced Editor* in Power Query.
   - Add the required `.pq` functions from this repository as individual queries.
   - Apply the functions as needed to transform and validate the data, for example:
     - Trim whitespace
     - Validate character limits
     - Standardize text formats
     - Validate required fields

4. **Export Clean Data**
   - Click **Close & Load** to return the cleaned data to Excel.
   - Copy the cleaned data into the **Business Central Configuration Package** worksheet.

5. **Import into Business Central**
   - Use *Configuration Packages* in Business Central to import the cleaned data.
   - Validate the imported records and resolve any remaining errors before applying the package.