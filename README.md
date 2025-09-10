# Zomato Dashboard & Analysis Project

## Overview
This project provides an **interactive restaurant analytics dashboard** using **Power BI** and a **MySQL database**.  
It analyzes restaurant data to generate actionable insights on cuisines, ratings, costs, and service trends.

---

## Features / Dashboards

1. **Cuisine Analysis**
   - Total cuisines available
   - Most popular cuisine (by votes)
   - Average rating by cuisine
   - Average cost for two (cuisine-wise)

2. **Restaurant Service Trends**
   - Percentage of restaurants offering Table Booking
   - Percentage of restaurants offering Online Delivery
   - Restaurants opening trend by year

3. **Interactive Charts**
   - Trend lines, ribbon charts, heatmaps
   - Drill-down by year, month, and day
   - Custom visuals for quick insights

---

## Dataset
The dataset used is the **Zomato restaurant dataset**, containing columns such as:
- `restaurant_id`, `restaurant_name`, `city`, `cuisine`, `votes`, `rating`, `cost_for_two`
- `has_table_booking`, `has_online_delivery`, `year_opening`, etc.

---

## Database (MySQL)
The data is stored and queried using MySQL. Example queries include:

```sql
-- Total restaurants
SELECT COUNT(*) AS total_restaurants
FROM Main;

-- Most popular cuisine by votes
SELECT cuisine, SUM(votes) AS total_votes
FROM Main
GROUP BY cuisine
ORDER BY total_votes DESC
LIMIT 1;

-- Restaurants opening trend by year
SELECT year_opening AS year, COUNT(*) AS restaurants_opened
FROM Main
GROUP BY year_opening
ORDER BY year_opening;
