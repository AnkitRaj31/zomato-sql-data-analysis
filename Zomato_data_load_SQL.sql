
USE zomato_analysis;

SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- CREATE THE TABLE
CREATE TABLE zomato_data (
    RestaurantID BIGINT PRIMARY KEY,
    RestaurantName VARCHAR(255),
    CountryCode INT,
    City VARCHAR(100),
    Address VARCHAR(500),
    Locality VARCHAR(255),
    LocalityVerbose VARCHAR(300),
    Longitude DECIMAL(11,8),
    Latitude DECIMAL(10,8),
    Cuisines VARCHAR(500),
    Currency VARCHAR(100),
    Has_Table_booking VARCHAR(5),
    Has_Online_delivery VARCHAR(5),
    Is_delivering_now VARCHAR(5),
    Price_range INT,
    Votes INT,
    Average_Cost_for_two DECIMAL(10,2),
    Rating DECIMAL(3,2),
    Datekey_Opening DATE,
    Country VARCHAR(100),
    Opening_Year INT,
    Opening_Month_Number INT,
    Quarter INT,
    `Week of Month` INT,
    Day INT,
    `Day Name` VARCHAR(20),
    Opening_Month VARCHAR(20),
    Quarter_name VARCHAR(20),
    Financial_Quarter VARCHAR(20),
    Rating_Category VARCHAR(20),
    `ISO Code` VARCHAR(10),
    `INR per 1 unit` DECIMAL(12,4),
    Average_Cost_INR DECIMAL(12,2),
    Restaurant_Segment VARCHAR(30)
);

describe zomato_data;
-- LOAD THE DATA

-- LOAD DATA LOCAL INFILE "F:\Data Analyst\Zomato analytics\SQL_Tableau_Zomato\SQL_Zomato\Zomato_Csv.csv"
LOAD DATA LOCAL INFILE 'F:/Data Analyst/Zomato analytics/SQL_Tableau_Zomato/SQL_Zomato/Zomato_Data.csv'
INTO TABLE zomato_data
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    RestaurantID,
    RestaurantName,
    CountryCode,
    City,
    Address,
    Locality,
    LocalityVerbose,
    Longitude,
    Latitude,
    Cuisines,
    Currency,
    Has_Table_booking,
    Has_Online_delivery,
    Is_delivering_now,
    Price_range,
    Votes,
    Average_Cost_for_two,
    Rating,
    @Datekey_Opening,
    Country,
    Opening_Year,
    Opening_Month_Number,
    Quarter,
    `Week of Month`,
    Day,
    `Day Name`,
    Opening_Month,
    Quarter_name,
    Financial_Quarter,
    Rating_Category,
    `ISO Code`,
    `INR per 1 unit`,
    Average_Cost_INR,
    Restaurant_Segment
)
SET Datekey_Opening = STR_TO_DATE(@Datekey_Opening, '%d-%m-%Y');





