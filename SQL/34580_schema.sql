CREATE DATABASE IF NOT EXISTS USA_HMDA_34580;
USE USA_HMDA_34580;
                                     
SELECT * FROM `1_fact_table` LIMIT 100;

SELECT * FROM `2_customer_dimensions` LIMIT 100;
          
SELECT * FROM `3_product_dimension` LIMIT 100;
            
SELECT * FROM `4_geography_dimensions` LIMIT 100;

-- Show column names, data types, nulls
DESCRIBE `1_fact_table`;                                  
DESCRIBE `2_customer_dimensions`;                         
DESCRIBE `3_product_dimension`;                           
DESCRIBE `4_geography_dimensions`;                       
 
SELECT COUNT(*) AS fact_rows FROM `1_fact_table`;         
SELECT COUNT(*) AS customer_rows FROM `2_customer_dimensions`; 
SELECT COUNT(*) AS product_rows FROM `3_product_dimension`;   
SELECT COUNT(*) AS geography_rows FROM `4_geography_dimensions`;      

SELECT DATABASE();
SHOW COLUMNS FROM `2_customer_dimensions`;

-- Total application & Sum and Average loan amount also interest rate from Fact Table
SELECT                                                   
    COUNT(*) AS total_loans,                               
    SUM(loan_amount) AS total_loan_amount,                 
    AVG(loan_amount) AS avg_loan_amount,                  
    AVG(interest_rate) AS avg_interest_rate                
FROM `1_fact_table`;

-- Start min/max/avg range check
SELECT                                                   
    MIN(loan_amount) AS min_loan,                        
    MAX(loan_amount) AS max_loan,                        
    AVG(loan_amount) AS avg_loan,                        
    MIN(income) AS min_income,                           
    MAX(income) AS max_income,                           
    AVG(income) AS avg_income                             
FROM `1_fact_table`;

-- Start NULL/missing value audit
SELECT                                                     
    SUM(loan_amount IS NULL) AS null_loan_amount,         
    SUM(interest_rate IS NULL) AS null_interest_rate,     
    SUM(property_value IS NULL) AS null_property_value,   
    SUM(income IS NULL) AS null_income                    
FROM `1_fact_table`;

-- Unique Values
SELECT DISTINCT loan_type FROM `1_fact_table`;
SELECT DISTINCT loan_purpose FROM `1_fact_table`;           
SELECT DISTINCT hoepa_status FROM `1_fact_table`;           
SELECT DISTINCT hq_region FROM `3_product_dimension`;

-- Group by action_taken and count records Aggregate per action
SELECT action_taken, COUNT(*) AS total_loans              
FROM `1_fact_table` GROUP BY action_taken;                

-- Group by loan_type and count records(loan type)
SELECT loan_type, COUNT(*) AS total_loans                 
FROM `1_fact_table` GROUP BY loan_type;                  
 
-- Group by activity_year and count records
SELECT activity_year, COUNT(*) AS total_loans              
FROM `1_fact_table` GROUP BY activity_year;               
 -- Count customers by derived_race
SELECT derived_race, COUNT(*) AS total_customers         
FROM `2_customer_dimensions` GROUP BY derived_race;
       
-- Count customers by derived_sex
SELECT derived_sex, COUNT(*) AS total_customers           
FROM `2_customer_dimensions` GROUP BY derived_sex;        
-- Count lenders by HQ country
SELECT hq_country, COUNT(*) AS total_lenders              
FROM `3_product_dimension` GROUP BY hq_country ORDER BY total_lenders DESC; 
-- Count census tracts by state
SELECT state_code, COUNT(*) AS total_tracts               
FROM `4_geography_dimensions` GROUP BY state_code ORDER BY total_tracts DESC; 

-- Average tract population, median income, minority population
SELECT                                                    
    state_code,                                           
    AVG(tract_population) AS avg_population,              
    AVG(ffiec_msa_md_median_family_income) AS avg_median_income, 
    AVG(tract_minority_population_percent) AS avg_minority_population
FROM `4_geography_dimensions`                             
GROUP BY state_code                                       
ORDER BY avg_median_income DESC;                          
-- Filter loans above 500,000 (first 50)
SELECT `Customer_Id`, lei, loan_amount, action_taken      
FROM `1_fact_table` WHERE loan_amount > 500000 LIMIT 50;  
-- Filter action_taken = 1 loans
SELECT `Customer_Id`, lei, loan_purpose, action_taken    
FROM `1_fact_table` WHERE action_taken = 1 LIMIT 50;      
-- Filter active entities
SELECT lei, lender_name, hq_city, hq_country              
FROM `3_product_dimension` WHERE entity_status = 'ACTIVE' LIMIT 50; 
 -- Top 20 largest loans
SELECT `Customer_Id`, lei, loan_amount                   
FROM `1_fact_table` ORDER BY loan_amount DESC LIMIT 20;  
-- Bottom 20 lowest property values
SELECT `Customer_Id`, lei, property_value                
FROM `1_fact_table` ORDER BY property_value ASC LIMIT 20; 