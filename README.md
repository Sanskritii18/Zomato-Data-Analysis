# Zomato Restaurant Analytics Dashboards

## Overview
This project is an **interactive restaurant analytics dashboard** built with **Power BI** and **MySQL**, using the Zomato dataset.  
It provides insights into restaurant performance, customer preferences, and engagement trends.

---

## Dashboards

### 1️⃣ Main Dashboard
- Provides an **overall snapshot** of restaurant data.
- Key metrics:
  - Total Restaurants
  - Total Cuisines
  - Most Popular Cuisine (by Votes)
  - Average Rating by Cuisine
  - Average Cost for Two (Cuisine-wise)

### 2️⃣ Taste Trends Dashboard
- Focuses on **cuisine preferences and customer taste patterns**.
- Visuals include:
  - Cuisine distribution (% share of cuisines)
  - Average rating by cuisine
  - Most popular cuisines over time
  - Trend lines showing changes in customer taste preferences

### 3️⃣ Engagement Insights Dashboard
- Highlights **restaurant service adoption and engagement metrics**.
- Key visuals:
  - Percentage of Restaurants with Table Booking
  - Percentage of Restaurants with Online Delivery
  - Service Adoption Split (Donut/Pie chart)
  - Ribbon charts showing engagement patterns over time
  - Restaurant opening trends by year with drill-downs

---

## Dataset
Columns used include:
- `restaurant_id`, `restaurant_name`, `city`, `cuisine`, `votes`, `rating`, `cost_for_two`
- `has_table_booking`, `has_online_delivery`, `year_opening`, etc.

---

## Sample MySQL Queries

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

-- Average rating by cuisine
SELECT cuisine, ROUND(AVG(rating), 2) AS avg_rating
FROM Main
GROUP BY cuisine;

-- Percentage of restaurants with table booking
SELECT 
    has_table_booking,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM Main), 2) AS percentage
FROM Main
GROUP BY has_table_booking;

-- Restaurants opening trend by year
SELECT year_opening AS year, COUNT(*) AS restaurants_opened
FROM Main
GROUP BY year_opening
ORDER BY year_opening;

