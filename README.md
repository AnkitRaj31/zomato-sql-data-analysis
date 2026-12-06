# Zomato Restaurant Data Analysis using SQL

## Project Overview

This project focuses on analyzing Zomato restaurant data using **MySQL** to identify business insights, restaurant trends, customer ratings, pricing patterns, cuisine preferences, and service availability.

The project uses SQL queries to explore restaurant performance across different countries, cities, cuisines, and price categories. It also includes KPI calculations to summarize important business metrics.

## Project Objectives

The analysis covers seven major business objectives:

1. **Country-wise and City-wise Analysis**
   - Analyze restaurant distribution across countries and cities.
   - Compare restaurant counts, average ratings, and total votes.
   - Examine restaurant rating distribution across cities.

2. **Cuisine Analysis**
   - Identify the highest-rated cuisines.
   - Identify the lowest-rated cuisines.
   - Find the most common cuisines based on restaurant count.

3. **Pricing Analysis**
   - Compare price ranges with restaurant ratings and votes.
   - Analyze average cost for two.
   - Categorize restaurants into Budget, Mid-Range, Premium, and Luxury segments.

4. **Online Delivery and Table Booking Analysis**
   - Compare restaurant ratings based on online delivery availability.
   - Analyze table booking availability.
   - Examine relationships between service availability, price range, votes, and ratings.

5. **High-Rated Localities and Cuisines**
   - Identify localities with high ratings and low online delivery adoption.
   - Identify cuisines with high ratings and low online delivery adoption.

6. **Restaurant Segmentation**
   - Analyze restaurant distribution across different restaurant segments.

7. **Restaurant Opening Trends**
   - Analyze restaurant openings by year and city.
   - Check missing opening years.
   - Identify duplicate restaurant IDs.

## Key Performance Indicators (KPIs)

The project calculates the following KPIs using a SQL View:

- Total Restaurants
- Total Countries
- Total Cities
- Average Restaurant Rating
- Total Votes
- Average Votes
- Online Delivery Percentage
- Table Booking Percentage

## Dataset Information

- **Dataset:** Zomato Restaurant Dataset
- **Records:** 9,551 restaurants
- **Columns:** 34
- **Format:** CSV

The dataset contains restaurant details, geographical information, cuisines, pricing, ratings, votes, service availability, opening dates, and restaurant segments.

## Tools and Technologies

- MySQL
- MySQL Workbench
- SQL

## SQL Concepts Used

- SELECT statements
- WHERE and HAVING clauses
- GROUP BY and ORDER BY
- Aggregate functions (COUNT, SUM, AVG)
- DISTINCT
- CASE statements
- Subqueries and conditional aggregation
- CREATE TABLE
- CREATE VIEW
- LOAD DATA LOCAL INFILE
- Date conversion using STR_TO_DATE()
- Data validation and duplicate checks

## Repository Structure

```text
zomato-sql-data-analysis/
│
├── Zomato_Data.csv
│
├── Zomato_data_load_SQL.sql
├── Zomato_SQL_analysis.sql
├── KPIs.sql
│
└── README.md
```

## How to Run the Project

1. Download or clone this repository.
2. Open MySQL Workbench and connect to your MySQL server.
3. Create the database:

```sql
CREATE DATABASE zomato_analysis;
USE zomato_analysis;
```

4. Open `Zomato_data_load_SQL.sql`.
5. Update the CSV file path in the `LOAD DATA LOCAL INFILE` statement to match your local file location.
6. Ensure local file loading is enabled in MySQL.
7. Execute the data loading script to create the table and import the dataset.
8. Open and execute `Zomato_SQL_analysis.sql` to perform the seven business analyses.
9. Execute `KPIs.sql` to create and view the KPI summary.

## Author

**Ankit Raj**

Data Analytics | SQL | Microsoft Excel | Power BI | Tableau
