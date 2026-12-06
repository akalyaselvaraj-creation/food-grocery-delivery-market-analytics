-- ============================================================
-- GoMart Analytics Project - SQL Queries
-- Analyst: AKALYA
-- Date: 05-07-2026
-- Database: GoMart_Competitor_Analytics
-- ============================================================

-- ============================================================
-- DATABASE CREATION & TABLE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS GoMart_Analytics;
USE GoMart_Analytics;

-- Table 1: Company Profile
CREATE TABLE Company_Profile (
    Company_ID VARCHAR(10) PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL,
    Parent_Company VARCHAR(100),
    Founded_Year INT,
    Headquarters VARCHAR(100),
    CEO VARCHAR(100),
    Founders VARCHAR(200),
    Platform_Type VARCHAR(100),
    Primary_Focus VARCHAR(100),
    Delivery_Model VARCHAR(100),
    City_Coverage_Count VARCHAR(50),
    Tier_Coverage VARCHAR(100),
    Company_Type VARCHAR(50),
    Revenue_FY25 VARCHAR(50),
    Number_of_Employees VARCHAR(50),
    Website VARCHAR(100),
    App_Name_PlayStore VARCHAR(100),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100)
);

-- Table 2: Pricing Comparison
CREATE TABLE Pricing_Comparison (
    Pricing_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_ID VARCHAR(10),
    Company_Name VARCHAR(50),
    Service_Type VARCHAR(50),
    Standard_Delivery_Fee_Rs DECIMAL(10,2),
    Minimum_Order_Value_Rs DECIMAL(10,2),
    Platform_Fee_Rs DECIMAL(10,2),
    Small_Order_Fee_Rs DECIMAL(10,2),
    Small_Order_Threshold_Rs DECIMAL(10,2),
    Surge_Fee_Range_Rs VARCHAR(20),
    Rain_Fee_Rs VARCHAR(20),
    Subscription_Plan_Name VARCHAR(100),
    Subscription_Monthly_Cost_Rs DECIMAL(10,2),
    Subscription_Annual_Cost_Rs DECIMAL(10,2),
    Delivery_Fee_With_Subscription_Rs DECIMAL(10,2),
    Free_Delivery_Distance_Km VARCHAR(20),
    Free_Delivery_Min_Order_Rs DECIMAL(10,2),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 3: Customer Ratings
CREATE TABLE Customer_Ratings (
    Company_ID VARCHAR(10) PRIMARY KEY,
    Company_Name VARCHAR(50),
    Play_Store_Rating DECIMAL(3,1),
    Play_Store_Total_Reviews VARCHAR(20),
    App_Store_Rating DECIMAL(3,1),
    App_Store_Total_Reviews VARCHAR(20),
    Combined_Average_Rating DECIMAL(3,2),
    Rating_Trend_Direction VARCHAR(20),
    Top_Positive_Theme VARCHAR(200),
    Top_Negative_Theme VARCHAR(200),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 4: Delivery Time Analysis
CREATE TABLE Delivery_Time_Analysis (
    Delivery_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_ID VARCHAR(10),
    Company_Name VARCHAR(50),
    Service_Type VARCHAR(50),
    Advertised_Delivery_Time_Min VARCHAR(20),
    Advertised_Time_Minimum_Min INT,
    Advertised_Time_Maximum_Min INT,
    Promise_vs_Reality_Score INT,
    Delivery_Satisfaction_Pct INT,
    Common_Complaint_Keywords VARCHAR(200),
    Sample_Positive_Review VARCHAR(300),
    Sample_Negative_Review VARCHAR(300),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 5: Market Share
CREATE TABLE Market_Share (
    Company_ID VARCHAR(10) PRIMARY KEY,
    Company_Name VARCHAR(50),
    Google_Trends_Score_12M_Avg INT,
    Play_Store_Review_Count VARCHAR(20),
    Reported_Order_Volume VARCHAR(100),
    LinkedIn_Followers VARCHAR(20),
    Estimated_Market_Share_Pct VARCHAR(50),
    Market_Position VARCHAR(50),
    Segment VARCHAR(50),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 6: Product Category Depth
CREATE TABLE Product_Category_Depth (
    Category_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_ID VARCHAR(10),
    Company_Name VARCHAR(50),
    Category_Name VARCHAR(100),
    Sub_Category_Count VARCHAR(10),
    Total_SKU_Estimate VARCHAR(20),
    Category_Available_YN CHAR(1),
    Unique_Exclusive_Category CHAR(1),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    Source VARCHAR(100),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 7: Effective Cost Calculation
CREATE TABLE Effective_Cost_Calc (
    Cost_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_ID VARCHAR(10),
    Company_Name VARCHAR(50),
    Orders_Per_Month INT,
    Monthly_Cost_Without_Sub_Rs DECIMAL(10,2),
    Monthly_Cost_With_Sub_Rs DECIMAL(10,2),
    Effective_Cost_Per_Order_No_Sub_Rs DECIMAL(10,2),
    Effective_Cost_Per_Order_With_Sub_Rs DECIMAL(10,2),
    Monthly_Savings_With_Sub_Rs DECIMAL(10,2),
    Breakeven_Order_Count INT,
    Calculation_Notes VARCHAR(200),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 8: SWOT Analysis
CREATE TABLE SWOT_Analysis (
    Company_ID VARCHAR(10) PRIMARY KEY,
    Company_Name VARCHAR(50),
    Strength_1 VARCHAR(200),
    Strength_2 VARCHAR(200),
    Strength_3 VARCHAR(200),
    Weakness_1 VARCHAR(200),
    Weakness_2 VARCHAR(200),
    Weakness_3 VARCHAR(200),
    Opportunity_1 VARCHAR(200),
    Opportunity_2 VARCHAR(200),
    Threat_1 VARCHAR(200),
    Threat_2 VARCHAR(200),
    Data_Evidence VARCHAR(200),
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- Table 9: Master Scoreboard
CREATE TABLE Master_Scoreboard (
    Score_ID INT AUTO_INCREMENT PRIMARY KEY,
    Company_ID VARCHAR(10),
    Company_Name VARCHAR(50),
    City_Classification VARCHAR(50),
    Focus_Category VARCHAR(50),
    Overall_Rating DECIMAL(3,2),
    Estimated_Market_Share_Pct INT,
    City_Count INT,
    Advertised_Delivery_Speed_Min INT,
    Annual_Subscription_Cost_Rs INT,
    Sentiment_Score_Pct INT,
    Discount_Aggressiveness_Score INT,
    Category_Depth_Score INT,
    Loss_Per_Order_Rs DECIMAL(10,2),
    Collected_By VARCHAR(50),
    Collection_Date DATE,
    FOREIGN KEY (Company_ID) REFERENCES Company_Profile(Company_ID)
);

-- ============================================================
-- ANALYTICAL QUERIES (15 Queries)
-- ============================================================

-- ============================================================
-- QUERY 1: Company Overview - All Platforms Comparison
-- Purpose: Get a quick snapshot of all 5 competitors
-- ============================================================
SELECT 
    Company_ID,
    Company_Name,
    Founded_Year,
    Headquarters,
    CEO,
    Platform_Type,
    Primary_Focus,
    City_Coverage_Count,
    Revenue_FY25
FROM Company_Profile
ORDER BY Founded_Year ASC;

-- ============================================================
-- QUERY 2: Pricing Comparison - Which platform is cheapest?
-- Purpose: Compare delivery fees and platform fees across all platforms
-- ============================================================
SELECT 
    Company_Name,
    Service_Type,
    Standard_Delivery_Fee_Rs,
    Platform_Fee_Rs,
    (Standard_Delivery_Fee_Rs + Platform_Fee_Rs) AS Total_Per_Order_Fee,
    Minimum_Order_Value_Rs,
    Subscription_Plan_Name,
    Subscription_Monthly_Cost_Rs
FROM Pricing_Comparison
ORDER BY Total_Per_Order_Fee ASC;

-- ============================================================
-- QUERY 3: Best Value Subscription - Breakeven Analysis
-- Purpose: Which subscription gives best value for money?
-- ============================================================
SELECT 
    Company_Name,
    Orders_Per_Month,
    Monthly_Cost_Without_Sub_Rs,
    Monthly_Cost_With_Sub_Rs,
    Monthly_Savings_With_Sub_Rs,
    Breakeven_Order_Count,
    CASE 
        WHEN Breakeven_Order_Count <= 3 THEN 'Excellent Value'
        WHEN Breakeven_Order_Count <= 5 THEN 'Good Value'
        ELSE 'Poor Value'
    END AS Value_Rating
FROM Effective_Cost_Calc
ORDER BY Breakeven_Order_Count ASC;

-- ============================================================
-- QUERY 4: Customer Satisfaction Rankings
-- Purpose: Rank platforms by customer ratings
-- ============================================================
SELECT 
    Company_Name,
    Play_Store_Rating,
    App_Store_Rating,
    Combined_Average_Rating,
    Rating_Trend_Direction,
    Top_Positive_Theme,
    Top_Negative_Theme,
    RANK() OVER (ORDER BY Combined_Average_Rating DESC) AS Rating_Rank
FROM Customer_Ratings
ORDER BY Combined_Average_Rating DESC;

-- ============================================================
-- QUERY 5: Delivery Performance Analysis
-- Purpose: Which platform delivers fastest and most reliably?
-- ============================================================
SELECT 
    Company_Name,
    Service_Type,
    Advertised_Delivery_Time_Min,
    Advertised_Time_Minimum_Min,
    Advertised_Time_Maximum_Min,
    (Advertised_Time_Maximum_Min - Advertised_Time_Minimum_Min) AS Delivery_Variance_Min,
    Promise_vs_Reality_Score,
    Delivery_Satisfaction_Pct,
    RANK() OVER (ORDER BY Delivery_Satisfaction_Pct DESC) AS Satisfaction_Rank
FROM Delivery_Time_Analysis
ORDER BY Delivery_Satisfaction_Pct DESC;

-- ============================================================
-- QUERY 6: Market Share & Competitive Position
-- Purpose: Understand market dominance of each player
-- ============================================================
SELECT 
    Company_Name,
    Google_Trends_Score_12M_Avg,
    Estimated_Market_Share_Pct,
    Market_Position,
    Segment,
    Reported_Order_Volume,
    RANK() OVER (ORDER BY Google_Trends_Score_12M_Avg DESC) AS Trend_Rank
FROM Market_Share
ORDER BY Google_Trends_Score_12M_Avg DESC;

-- ============================================================
-- QUERY 7: Product Category Depth - Who has widest range?
-- Purpose: Compare product variety across platforms
-- ============================================================
SELECT 
    Company_Name,
    COUNT(Category_Name) AS Total_Categories,
    SUM(CASE WHEN Unique_Exclusive_Category = 'Y' THEN 1 ELSE 0 END) AS Exclusive_Categories,
    GROUP_CONCAT(CASE WHEN Unique_Exclusive_Category = 'Y' 
        THEN Category_Name ELSE NULL END) AS Exclusive_Category_Names
FROM Product_Category_Depth
GROUP BY Company_Name
ORDER BY Total_Categories DESC;

-- ============================================================
-- QUERY 8: Worst Delivery Reputation - Complaints Analysis
-- Purpose: Identify which platform has worst delivery complaints
-- ============================================================
SELECT 
    Company_Name,
    Service_Type,
    Common_Complaint_Keywords,
    Promise_vs_Reality_Score,
    Delivery_Satisfaction_Pct,
    Sample_Negative_Review,
    CASE 
        WHEN Delivery_Satisfaction_Pct < 70 THEN 'Poor'
        WHEN Delivery_Satisfaction_Pct < 80 THEN 'Average'
        ELSE 'Good'
    END AS Delivery_Reputation
FROM Delivery_Time_Analysis
ORDER BY Delivery_Satisfaction_Pct ASC;

-- ============================================================
-- QUERY 9: Tier 2/3 City Vulnerability Analysis
-- Purpose: Find which competitors are weakest in Tier 2/3 cities
-- ============================================================
SELECT 
    cp.Company_Name,
    cp.Tier_Coverage,
    cp.City_Coverage_Count,
    ms.Estimated_Market_Share_Pct,
    ms.Market_Position,
    CASE 
        WHEN cp.Tier_Coverage LIKE '%Tier 3%' THEN 'Strong in Tier 3'
        WHEN cp.Tier_Coverage LIKE '%Tier 2%' THEN 'Present in Tier 2 only'
        ELSE 'Metro only - VULNERABLE'
    END AS Tier_2_3_Presence
FROM Company_Profile cp
JOIN Market_Share ms ON cp.Company_ID = ms.Company_ID
ORDER BY 
    CASE 
        WHEN cp.Tier_Coverage LIKE '%Tier 3%' THEN 3
        WHEN cp.Tier_Coverage LIKE '%Tier 2%' THEN 2
        ELSE 1
    END ASC;

-- ============================================================
-- QUERY 10: Effective Monthly Cost Comparison (10 orders/month)
-- Purpose: What does a customer actually pay per month?
-- ============================================================
SELECT 
    ec.Company_Name,
    pc.Service_Type,
    ec.Monthly_Cost_Without_Sub_Rs,
    ec.Monthly_Cost_With_Sub_Rs,
    ec.Monthly_Savings_With_Sub_Rs,
    ROUND((ec.Monthly_Savings_With_Sub_Rs / ec.Monthly_Cost_Without_Sub_Rs) * 100, 1) 
        AS Savings_Percentage,
    ec.Breakeven_Order_Count
FROM Effective_Cost_Calc ec
JOIN Pricing_Comparison pc ON ec.Company_ID = pc.Company_ID 
    AND ec.Company_Name = pc.Company_Name
ORDER BY ec.Monthly_Cost_With_Sub_Rs ASC;

-- ============================================================
-- QUERY 11: GoMart Opportunity Score - Combined Analysis
-- Purpose: Score each gap for GoMart's launch strategy
-- ============================================================
SELECT 
    Gap_Opportunity_Area,
    Gap_Description,
    Weakest_Competitor_In_This_Area,
    GoMart_Recommended_Action,
    Priority_Level,
    Estimated_Impact,
    CASE Priority_Level
        WHEN 'High' THEN 3
        WHEN 'Medium' THEN 2
        WHEN 'Low' THEN 1
    END AS Priority_Score
FROM GoMart_Opportunity_Matrix
ORDER BY Priority_Score DESC;

-- ============================================================
-- QUERY 12: Platform Fee Impact on Customer Cost
-- Purpose: How much do platform fees add to total order cost?
-- ============================================================
SELECT 
    Company_Name,
    Service_Type,
    Platform_Fee_Rs,
    Standard_Delivery_Fee_Rs,
    Small_Order_Fee_Rs,
    (Platform_Fee_Rs + Standard_Delivery_Fee_Rs) AS Base_Extra_Cost,
    Minimum_Order_Value_Rs,
    ROUND(((Platform_Fee_Rs + Standard_Delivery_Fee_Rs) / Minimum_Order_Value_Rs) * 100, 1) 
        AS Extra_Cost_Percentage_Of_Min_Order
FROM Pricing_Comparison
ORDER BY Extra_Cost_Percentage_Of_Min_Order DESC;

-- ============================================================
-- QUERY 13: Master Scoreboard - Overall Platform Ranking
-- Purpose: Final comprehensive ranking of all platforms
-- ============================================================
SELECT 
    Company_Name,
    City_Classification,
    Focus_Category,
    Overall_Rating,
    Estimated_Market_Share_Pct,
    Advertised_Delivery_Speed_Min,
    Sentiment_Score_Pct,
    Category_Depth_Score,
    Loss_Per_Order_Rs,
    (Overall_Rating * 20 + Sentiment_Score_Pct + Category_Depth_Score * 10) 
        AS Composite_Score,
    RANK() OVER (ORDER BY (Overall_Rating * 20 + Sentiment_Score_Pct + Category_Depth_Score * 10) DESC) 
        AS Overall_Rank
FROM Master_Scoreboard
ORDER BY Overall_Rank;

-- ============================================================
-- QUERY 14: Quick Commerce vs Food Delivery Comparison
-- Purpose: Which segment shows higher customer satisfaction?
-- ============================================================
SELECT 
    Service_Type,
    AVG(Promise_vs_Reality_Score) AS Avg_Promise_Score,
    AVG(Delivery_Satisfaction_Pct) AS Avg_Satisfaction,
    MIN(Delivery_Satisfaction_Pct) AS Min_Satisfaction,
    MAX(Delivery_Satisfaction_Pct) AS Max_Satisfaction,
    COUNT(*) AS Platform_Count
FROM Delivery_Time_Analysis
GROUP BY Service_Type
ORDER BY Avg_Satisfaction DESC;

-- ============================================================
-- QUERY 15: SWOT-Based Strategic Recommendations for GoMart
-- Purpose: Extract actionable insights from competitor weaknesses
-- ============================================================
SELECT 
    Company_Name,
    Weakness_1,
    Weakness_2,
    Weakness_3,
    CONCAT('GoMart can exploit: ', Weakness_1) AS GoMart_Strategy
FROM SWOT_Analysis
WHERE Weakness_1 LIKE '%Tier%' 
   OR Weakness_1 LIKE '%limited%' 
   OR Weakness_1 LIKE '%fee%'
   OR Weakness_1 LIKE '%loss%';

-- ============================================================
-- END OF SQL QUERIES
-- ============================================================