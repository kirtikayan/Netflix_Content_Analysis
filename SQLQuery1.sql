create database netflix_trend;
select * from netflix_trend;


--How can Netflix optimize its content strategy by analyzing trends in content type,
--duration, release patterns, and geographical distribution to maximize viewer engagement and platform growth?

--Q. Is Netflix focusing more on Movies or TV Shows over time?
select type as movie_type,Count(show_id) as id from netflix_trend
group by type;

--Q. Which countries contribute the most content, and where is Netflix underrepresented?
SELECT TOP 10
    country_list AS country,
    COUNT(*) AS total_content
FROM netflix_trend
WHERE country_list <> 'Unknown'
GROUP BY country_list
ORDER BY total_content DESC;
 
 ----------AND-----------------

SELECT top 10 country_list, COUNT(show_id) AS total_content
FROM netflix_trend
WHERE country_list IS NOT NULL 
  AND country_list != 'Unknown'
GROUP BY country_list
HAVING COUNT(show_id) < 50
ORDER BY total_content ASC;


--Q. How has Netflix’s content library grown over the years? Are there peak expansion periods?
SELECT 
    year_added,
    total_content,
    total_content - LAG(total_content) OVER (ORDER BY year_added) AS growth
FROM (
    SELECT 
        YEAR(date_added) AS year_added,
        COUNT(*) AS total_content
    FROM netflix_trend
    WHERE date_added IS NOT NULL
    GROUP BY YEAR(date_added)
) t
ORDER BY year_added;


--Q. Which genres dominate Netflix’s catalog, and what does this reveal about audience preferences?
select top 5 Count(show_id) as movies, listed_list from netflix_trend
group by listed_list;


--Q. Is Netflix primarily targeting mature audiences or family-friendly viewers?

SELECT 
    CASE 
        WHEN rating IN ('TV-Y', 'TV-Y7', 'G', 'PG', 'TV-G') THEN 'Family-Friendly'
        ELSE 'Mature'
    END AS audience_type,
    COUNT(*) AS total_content
FROM netflix_trend
GROUP BY 
    CASE 
        
        WHEN rating IN ('TV-Y', 'TV-Y7', 'G', 'PG', 'TV-G') THEN 'Family-Friendly'
        ELSE 'Mature'
    END
ORDER BY total_content DESC;


--Q. What is the typical duration of movies and TV shows, and what does it suggest about viewer engagement?

SELECT 
    CASE 
        WHEN duration_unit = 'min' THEN 'Movie'
        WHEN duration_unit IN ('Season', 'Seasons') THEN 'TV Show'
    END AS content_type,
    
    COUNT(*) AS total_titles,
    
    ROUND(AVG(TRY_CAST(duration_value AS FLOAT)), 2) AS avg_duration,
    duration_unit

FROM netflix_trend

WHERE TRY_CAST(duration_value AS FLOAT) IS NOT NULL

GROUP BY 
    CASE 
        WHEN duration_unit = 'min' THEN 'Movie'
        WHEN duration_unit IN ('Season', 'Seasons') THEN 'TV Show'
    END,
    duration_unit;