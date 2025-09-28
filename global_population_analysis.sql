CREATE DATABASE GLOBAL_POPULATION;
USE GLOBAL_POPULATION;

SELECT *
FROM POPULATION;

-- 1. Top 10 most populated countries in 2025 ?
SELECT Country, 
	ROUND((2025_Pop/1000000000), 3) AS 2025_Pop_Billion
FROM population                          
ORDER BY 2025_Pop DESC
limit 10;

-- 2. Least populated 10 countries in 2025 ?
SELECT Country, (2025_Pop) AS 2025_Pop
FROM population                          
ORDER BY 2025_Pop
limit 10;

-- 3. Countries with highest overall growth rate (%) ?
SELECT country, 
	ROUND(Overall_Growth_Rate, 2) AS Growth_Rate_Percent
FROM Population
ORDER BY Overall_Growth_Rate DESC
LIMIT 10;

-- Population growth (absolute change) from 2000 to 2025 ?
SELECT Country, 
	ROUND((2025_Pop -2000_Pop)/1000000, 2) AS Pop_Change_Million
FROM Population
ORDER BY Pop_Change_Million DESC
LIMIT 10;

-- 5. Population growth (percentage) from 2000 to 2025 ?
SELECT Country,
       ROUND(((2025_Pop - 2000_Pop) * 100.0 / 2000_Pop), 3) AS Growth_Percentage
FROM Population
ORDER BY Growth_Percentage DESC
LIMIT 10;

-- 6. Continent-wise population share in 2025 ?
SELECT Continent, 
	ROUND(SUM(2025_Pop)/1000000, 3) AS Total_Pop_2025_Million
FROM Population
GROUP BY Continent
ORDER BY Total_Pop_2025_Million DESC;

-- 7. Countries with the highest population density ?
SELECT Country, Density AS Density_per_km²
FROM Population
ORDER BY Density DESC;

-- 8. Countries contributing most to world population (2025) ?
SELECT Country, ROUND((Pop_Percentage * 100), 2) AS Pop_Percentage
FROM Population
ORDER BY Pop_Percentage DESC
LIMIT 10;

-- 9. Compare India, China, USA population trend (1970–2025) ?
SELECT Country, 
	ROUND(1970_Pop/1000000, 2) AS 1970_Pop_Million, 
    ROUND(1980_Pop/1000000, 2) AS 1980_Pop_Million, 
	ROUND(1990_Pop/1000000, 2) AS 1990_Pop_Million, 
    ROUND(2000_Pop/1000000, 2) AS 2000_Pop_Million, 
    ROUND(2010_Pop/1000000, 2) AS 2010_Pop_Million,
    ROUND(2015_Pop/1000000, 2) AS 2015_Pop_Million, 
	ROUND(2020_Pop/1000000, 2) AS 2020_Pop_Million, 
    ROUND(2022_Pop/1000000, 2) AS 2022_Pop_Million, 
    ROUND(2025_Pop/1000000, 2) AS 2025_Pop_Million
FROM Population
WHERE Country IN ('India', 'China', 'United States');

-- 10. Countries with declining population between 2020 and 2025 ?
SELECT Country,
       (2025_Pop - 2020_Pop) AS Change_2020_2025
FROM Population
WHERE 2025_Pop < 2020_Pop
ORDER BY Change_2020_2025 ASC;