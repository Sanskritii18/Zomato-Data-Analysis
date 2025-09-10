use zomato;

-- Total Restraunts
SELECT COUNT(*) AS Total_Restaurants
FROM main;

-- Most Popular Cuisine By Votes
SELECT cuisines, SUM(votes) AS Total_Votes
FROM Main
GROUP BY cuisines
ORDER BY Total_Votes DESC
LIMIT 1;

-- Average Rating by Cuisine
SELECT cuisines, ROUND(AVG(rating), 2) AS Avg_Rating
FROM Main
GROUP BY cuisines
ORDER BY Avg_Rating DESC;

-- Average Cost for Two (Cuisine-wise)
SELECT cuisines, ROUND(AVG(average_cost_for_two), 2) AS Avg_Cost_For_Two
FROM Main
GROUP BY cuisines
ORDER BY Avg_Cost_For_Two DESC;

-- Percentage of Restaurants with Table Booking
SELECT 
    Has_Table_Booking,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM Main), 2) AS percentage
FROM Main
GROUP BY Has_Table_Booking;

-- Percentage of Restaurants with Online Delivery
SELECT 
    Has_Online_Delivery,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM mAIN), 2) AS percentage
FROM Main
GROUP BY Has_Online_Delivery;

-- Restaurants Opening Trend by Year
SELECT year_opening AS year, COUNT(*) AS Restaurants_Opened
FROM Main
GROUP BY year_opening
ORDER BY year_opening;





