# HMDA-MSA-34580-Mortgage-Credit-Risk-Underwriting
End-to-end mortgage credit risk, underwriting, fairness audit, and GLEIF lender analytics for HMDA MSA 34580 using Python, MySQL, and Power BI (32 TMDL measures).
hmda-msa-34580-mortgage-credit-risk/
├── README.md
├── scripts/
│   ├── fetch_lender_master_from_fact.py
│   ├── fetch_lender_master.py
│   ├── fetch_gleif_all_details.py
│   └── 01_eda_feature_engineering.py
├── sql/
│   └── 02_hmda_34580_schema.sql
├── data/
│   ├── 1_Fact_table.xlsx
│   ├── 3_Product_Dimension.xlsx
│   └── 3_Product_Dimension.csv
├── powerbi/
│   └── HMDA_MSA_34580_Risk_Dashboard.pbix
└── docs/
    └── HMDA MSA 34580 Mortgage Analytics.pptx
