### OBJECTIVE -01
DESCRIBE zomato_data;
SELECT COUNT(*) AS Total_Restaurants FROM zomato_data;
select * from zomato_data;

-- Country-wise market analysis
SELECT Country, COUNT(RestaurantID) AS Total_Restaurants, ROUND(AVG(rating), 2) AS Average_Rating, SUM(Votes) AS Total_Votes
FROM zomato_data GROUP BY Country ORDER BY Total_Restaurants DESC LIMIT 5;

-- City-wise market analysis
SELECT City, Locality, COUNT(RestaurantID) AS Total_Restaurants, ROUND(AVG(rating), 2) AS Average_Rating, SUM(Votes) AS Total_Votes
FROM zomato_data GROUP BY City, Locality ORDER BY Total_Restaurants DESC LIMIT 5;

-- Locality-wise market analysis
SELECT City, COUNT(RestaurantID) AS Total_Restaurants, ROUND(AVG(rating), 2) AS Average_Rating, SUM(Votes) AS Total_Votes
FROM zomato_data GROUP BY City ORDER BY Total_Restaurants DESC LIMIT 5;

-- Compare market size against quality citywise
SELECT City, COUNT(RestaurantID) AS Total_Restaurants, COUNT(NULLIF(rating, 0)) AS Rated_Restaurants,
ROUND(AVG(rating), 2) AS Average_Rating, SUM(Votes) AS Total_Votes
FROM zomato_data GROUP BY City ORDER BY Total_Restaurants DESC LIMIT 5;

-- Comparing restaurant rating distribution across cities
SELECT City, COUNT(RestaurantID) AS Total_Restaurants,
    SUM(CASE WHEN rating >= 4 THEN 1 ELSE 0 END) AS High_Rated_Restaurants,
    SUM(CASE WHEN rating >= 3 AND rating < 4 THEN 1 ELSE 0 END) AS Moderate_Rated_Restaurants,
    SUM(CASE WHEN rating > 0 AND rating < 3 THEN 1 ELSE 0 END) AS Low_Rated_Restaurants,
    SUM(CASE WHEN rating = 0 THEN 1 ELSE 0 END) AS Unrated_Restaurants
FROM zomato_data GROUP BY City ORDER BY Total_Restaurants DESC LIMIT 5;

### OBJECTIVE -02

-- The highest-rated cuisines
SELECT Cuisines, COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(rating), 2) AS Average_Rating
FROM zomato_data GROUP BY Cuisines HAVING COUNT(RestaurantID) >= 10 ORDER BY Average_Rating DESC LIMIT 5;

-- The lowest-rated cuisines
SELECT Cuisines, COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(rating), 2) AS Average_Rating
FROM zomato_data GROUP BY Cuisines HAVING COUNT(RestaurantID) >= 10 ORDER BY Average_Rating ASC LIMIT 5;

-- Most common cuisines by restaurant count
SELECT Cuisines, COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(rating), 2) AS Average_Rating
FROM zomato_data GROUP BY Cuisines HAVING COUNT(RestaurantID) >= 10 ORDER BY Restaurant_Count DESC LIMIT 5;

### OBJECTIVE -03

-- Compare price range with ratings and votes
SELECT Price_range, COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(rating), 2) AS Average_Rating, ROUND(AVG(Votes), 0) AS Average_Votes, SUM(Votes) AS Total_Votes
FROM zomato_data WHERE rating > 0 GROUP BY Price_range ORDER BY Price_range;

-- Compare average cost for two with ratings and votes
SELECT Average_Cost_INR, COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(rating), 2) AS Average_Rating, ROUND(AVG(Votes), 0) AS Average_Votes, SUM(Votes) AS Total_Votes
FROM zomato_data WHERE rating > 0 GROUP BY Average_Cost_INR ORDER BY Average_Cost_INR; 

-- Cost into budget categories
SELECT COUNT(RestaurantID) AS Restaurant_Count, ROUND(AVG(Rating), 2) AS Average_Rating, ROUND(AVG(Votes), 0) AS Average_Votes, SUM(Votes) AS Total_Votes,
CASE
WHEN Average_Cost_INR <= 500 THEN 'Budget'
WHEN Average_Cost_INR <= 1000 THEN 'Mid-Range'
WHEN Average_Cost_INR <= 2000 THEN 'Premium' ELSE 'Luxury' END AS Cost_Category
FROM zomato_data GROUP BY Cost_Category ORDER BY Cost_Category;

### OBJECTIVE -04

-- Compare average ratings for Online Delivery
SELECT Has_Online_Delivery, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating, ROUND(AVG(Votes), 0) AS Average_Votes
FROM zomato_data GROUP BY Has_Online_Delivery;

-- Compare average ratings for Table booking
SELECT Has_Table_booking, COUNT(*) AS Total_Restaurants, ROUND(AVG(Rating), 2) AS Average_Rating, ROUND(AVG(Votes), 0) AS Average_Votes
FROM zomato_data GROUP BY Has_Table_booking;

## Comparing with other factors like price range and votes

-- Compare ratings by online delivery and price range
SELECT has_online_delivery, price_range, COUNT(*) AS total_restaurants, ROUND(AVG(rating), 2) AS avg_rating
FROM zomato_data GROUP BY has_online_delivery, price_range ORDER BY price_range, has_online_delivery;

-- Compare ratings by table booking and price range
SELECT Has_Table_booking, price_range, COUNT(*) AS total_restaurants, ROUND(AVG(rating), 2) AS avg_rating
FROM zomato_data GROUP BY Has_Table_booking, price_range ORDER BY price_range, Has_Table_booking;

-- Compare ratings by online delivery and votes
SELECT has_online_delivery,
CASE
    WHEN votes < 100 THEN 'Low Votes'
	WHEN votes < 500 THEN 'Medium Votes'
	ELSE 'High Votes'
    END AS vote_cat,
COUNT(*) AS total_restaurants, ROUND(AVG(rating), 2) AS avg_rating FROM zomato_data 
GROUP BY has_online_delivery, vote_cat ORDER BY vote_cat, has_online_delivery;

-- Compare ratings by table booking and votes
SELECT Has_Table_booking,
CASE
    WHEN votes < 100 THEN 'Low Votes'
	WHEN votes < 500 THEN 'Medium Votes'
	ELSE 'High Votes'
    END AS vote_cat,
COUNT(*) AS total_restaurants, ROUND(AVG(rating), 2) AS avg_rating FROM zomato_data 
GROUP BY Has_Table_booking, vote_cat ORDER BY vote_cat, Has_Table_booking;

### OBJECTIVE -05

-- localities with high ratings and low delivery adoption
-- Localities with >= 10 restaurants, avg rating >= 3.5, and partial delivery (> 0% and < 50%)
SELECT country, city, locality, COUNT(*) AS restaurants, ROUND(AVG(rating), 2) AS avg_rating,
ROUND(100.0 * SUM(CASE WHEN has_online_delivery = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS delivery_adoption_pct
FROM zomato_data GROUP BY country, city, locality
HAVING COUNT(*) >= 10 AND AVG(rating) >= 3.5 AND delivery_adoption_pct > 0.0 AND delivery_adoption_pct < 50.0
ORDER BY avg_rating DESC LIMIT 5;

-- Cuisines with high ratings and low delivery adoption
-- Cuisines with >= 10 restaurants, avg rating >= 3.5, and partial delivery (> 0% and < 50%)
SELECT cuisines, COUNT(*) AS restaurants, ROUND(AVG(rating), 2) AS avg_rating,
ROUND(100.0 * SUM(CASE WHEN has_online_delivery = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS delivery_adoption_pct
FROM zomato_data GROUP BY cuisines
HAVING COUNT(*) >= 10 AND AVG(rating) >= 3.5 AND delivery_adoption_pct > 0.0 AND delivery_adoption_pct < 50.0
ORDER BY avg_rating DESC LIMIT 5;

### OBJECTIVE -06

SELECT Restaurant_Segment, COUNT(RestaurantID) AS restaurant_count FROM zomato_data GROUP BY Restaurant_Segment ORDER BY restaurant_count DESC;

### OBJECTIVE -07

-- openings by year and city
SELECT City, Opening_Year, COUNT(RestaurantID) AS Total_Restaurants FROM zomato_data GROUP BY City, Opening_Year
ORDER BY Opening_Year, Total_Restaurants DESC;

-- Records have a missing year -- NO
SELECT COUNT(*) AS Missing_Year_Records FROM zomato_data WHERE Opening_Year IS NULL;

-- year column contains 0 or blank values - NO
SELECT * FROM zomato_data WHERE Opening_Year IS NULL OR Opening_Year = 0;

-- Check restaurant records by year (helps identify years with very few records or unusually large counts)
SELECT Opening_Year, COUNT(*) AS Total_Records FROM zomato_data WHERE Opening_Year IS NOT NULL AND Opening_Year <> 0 GROUP BY Opening_Year ORDER BY Opening_Year;

-- Check duplicate restaurant IDs (If the same restaurant appears multiple times, your opening count may be inflated)
SELECT RestaurantID, COUNT(*) AS Duplicate_Count FROM zomato_data GROUP BY RestaurantID HAVING COUNT(*) > 1;