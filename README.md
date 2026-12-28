# HMDA MSA 34580 — Mortgage Credit Risk & Underwriting

End-to-end mortgage credit funnel, underwriting risk, fairness audit, and GLEIF lender reporting project built around **HMDA MSA 34580**, combining Python API enrichment, MySQL schema modeling, and a multi-page Power BI star-schema dashboard.

## Executive Snapshot
- **Total Applications:** 98.6K (98,612 rows in `Fact_Table`)
- **Total Loan Volume:** $42.7B
- **Avg Loan Amount:** $433K
- **Avg Interest Rate:** 6.32%
- **Origination Rate:** 48.2%
- **Denial Rate:** 13.5%
- **Lender Coverage:** 856 GLEIF lender entities

## Data Model & Architecture
The Power BI semantic model is organized as a star schema with **32 self-contained TMDL/DAX measures** grouped across 4 display folders:
1. **Volume & Funnel** — Origination, denial, and conversion rates
2. **Pricing & Risk** — Interest rate, spread, and LTV metrics
3. **Fairness** — Income and HOEPA high-cost exposure
4. **Lender & Geo** — LEI status and tract demographics

### Core Tables
- `Fact_Table` (`1_Fact_table.xlsx`, sheet `msamd_Facttable_Clean`) — 98,612 mortgage application records (`lei(Legal Entity Indentifie)`, `activity_year`, loan/pricing/denial attributes)
- `Product_Dimension` (`3_Product_Dimension.xlsx` / `3_Product_Dimension.csv`) — Loan product classifications (`derived_loan_product_type`) and lender enrichment export (`;` delimiter)
- `Customer_Dimensions_Clean` — Borrower demographic and age profiles
- `Geography Dimension` — Census tract housing and minority-population metrics
- `_Measures` — 32 organized DAX KPIs

## Key Data Quality Finding: LTV Outliers
- **Raw Unfiltered Mean (98,612 rows):** 569.0% (skewed by a 48.6M outlier)
- **Median LTV (Outlier-Immune):** 80.0%
- **Filtered Clean Mean (`0 < LTV <= 200`):** 75.4%

## Report Pages & Drill-Through Flow
1. **Executive Overview** — Core KPI strip, originated vs. denied mix, county volume by FIPS code, and GLEIF LEI status donut
2. **Underwriting & Pricing Risk** — Rate vs. LTV scatter, denial reasons (excluding codes 0 & 10), DTI bands, and loan-type spread/HOEPA table
3. **Borrower & Fairness** — Age brackets, derived sex share, derived race volume/HOEPA %, and `Borrower & Ethnicity Risk Summary` matrix
4. **Lender Master & Geo** — Entity status, county volume & housing age combo, minority population %, and `Lender & County Performance Summary`
5. **Lender & County Drill-Through** — Right-click an LEI or county bar → keep active filters → audit denials, pricing, and tracts → return via Back button

## Repository Scripts & Artifacts
- `scripts/fetch_lender_master_from_fact.py` — Extracts unique LEIs from `1_Fact_table.xlsx`, enriches via CFPB HMDA Filers & GLEIF APIs with caching/retries, and exports semicolon-delimited `3_Product_Dimension.csv`
- `scripts/01_eda_feature_engineering.py` — EDA and outlier/feature engineering pipeline
- `sql/02_hmda_34580_schema.sql` — MySQL relational schema and setup queries
- `docs/HMDA MSA 34580 Mortgage Analytics.pptx` — 11-slide case study deck
````[cite: 1, 2, 3, 5, 6, 7]

### Commit Message Ideas
* `Initial commit: HMDA MSA 34580 Power BI star schema, API scripts, and deck`
* `Add GLEIF/CFPB lender enrichment script and README documentation`[cite: 3, 7]
