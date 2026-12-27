# Healthcare Cybersecurity Vulnerability Analysis

A MySQL and Power BI project that analyzes 1,514 healthcare-related CVE (Common Vulnerabilities and Exposures) records to show which security weaknesses are most common and most severe.

## Business problem
Healthcare organizations run many connected medical devices and systems, and security teams have limited time to patch them. This project helps answer three questions: how severe are the known vulnerabilities, how are they exploited, and which weaknesses appear most often?

## Data
`healthcare_cybersecurity_10k_utf8.csv` holds 1,514 unique CVE records, found using 20 healthcare keywords such as "hospital", "patient", "OpenEMR" and "DICOM". (The "10k" in the file name is not the row count.)

Fields: CVE ID, keyword, published and last modified dates, status, description, severity, CVSS score, attack vector, weakness (CWE) and reference.

## Files
| File | What it is |
|---|---|
| `healthcare_cybersecurity_10k_utf8.csv` | Raw data |
| `healthcare_cleaned_sql.sql` | Data quality checks, cleaned view and summary queries |
| `healthcare_cleaned_dashboard.pbix` | Power BI dashboard |

## Data cleaning in MySQL
- Checked for missing values, duplicate CVE IDs, invalid dates and scores outside 0 to 10
- Built the `vulnerability_cleaned` view, which trims text, converts text dates to `DATE` and converts CVSS scores to numbers
- Left out 18 records with no severity or score (stored as `N/A`), leaving **1,496 records** for analysis

## Power BI dashboard
- Card: total vulnerabilities
- Donut chart: severity
- Bar charts: attack vector and keyword
- Line chart: vulnerabilities by year published
- Pie chart: current status
- Table: CVE details with CVSS score
- Slicer: severity, year, attack vector, status and keyword

## Key findings
Based on the 1,496 scored records:

| Severity | Records | Share | Average CVSS score |
|---|---|---|---|
| Critical | 151 | 10.1% | 9.75 |
| High | 492 | 32.9% | 7.94 |
| Medium | 719 | 48.1% | 5.60 |
| Low | 134 | 9.0% | 2.99 |

- **Severity:** 43% of records are High or Critical. The average CVSS score is 6.56.
- **Attack vector:** 85.4% can be exploited over a network.
- **Weaknesses:** SQL injection (CWE-89) is the most common, with 304 records (20.3%), followed by cross-site scripting (CWE-79) with 245 (16.4%).
- **Trend:** the yearly count rose from 58 in 2020 to 268 in 2025. The data ends on 20 April 2026, with 159 records already that year.
- **Highest score:** 45 records have the maximum CVSS score of 10.0.

## What this means for a security team
- Start with network-facing systems, as most of these vulnerabilities can be exploited remotely.
- Check web applications for SQL injection and cross-site scripting, which make up over a third of the records.
- Use severity and CVSS score together to decide what to patch first.

## Limitations
- Records were matched by keyword, so some may not be about healthcare systems.
- A CVSS score measures severity, not whether a vulnerability is being actively exploited.

## Tools
MySQL (views, date and type conversion, aggregation) and Power BI (DAX, slicers)
