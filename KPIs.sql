use zomato_analysis;
select*from zomato_data;

CREATE VIEW kpis AS
SELECT
    COUNT(*) AS total_restaurants,
    COUNT(DISTINCT CountryCode) AS total_countries,
    COUNT(DISTINCT city) AS total_cities,
    ROUND(AVG(rating), 2) AS Average_Rating,
    SUM(Votes) AS Total_Votes,
    ROUND(AVG(Votes), 1) AS Average_Votes,
    ROUND(SUM(has_online_delivery = 'Yes') * 100.0 / COUNT(*),2) AS online_delivery,
    ROUND(SUM(has_table_booking = 'Yes') * 100.0 / COUNT(*),2) AS table_booking
FROM zomato_data;
SELECT * FROM kpis;
