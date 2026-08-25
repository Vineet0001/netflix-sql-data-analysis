USE netflix_analysis;

-- =========================================================
-- NETFLIX DATA ANALYSIS
-- Exploratory Data Analysis using MySQL
-- =========================================================


-- =========================================================
-- 1. MOVIES VS TV SHOWS
-- =========================================================

SELECT
    type,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type
ORDER BY total_titles DESC;


-- =========================================================
-- 2. MOVIES VS TV SHOWS - PERCENTAGE DISTRIBUTION
-- =========================================================

SELECT
    type,
    COUNT(*) AS total_titles,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM netflix_titles),
        2
    ) AS percentage
FROM netflix_titles
GROUP BY type
ORDER BY percentage DESC;


-- =========================================================
-- 3. CONTENT RELEASED BY YEAR
-- =========================================================

SELECT
    release_year,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year DESC;


-- =========================================================
-- 4. CONTENT ADDED TO NETFLIX BY YEAR
-- =========================================================

SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS year_added,
    COUNT(*) AS titles_added
FROM netflix_titles
WHERE date_added IS NOT NULL
  AND date_added <> ''
GROUP BY year_added
ORDER BY year_added;


-- =========================================================
-- 5. TOP 10 COUNTRIES BY NUMBER OF TITLES
-- =========================================================

SELECT
    country,
    COUNT(*) AS title_count
FROM netflix_titles
WHERE country IS NOT NULL
  AND country <> ''
GROUP BY country
ORDER BY title_count DESC
LIMIT 10;


-- =========================================================
-- 6. CONTENT TYPE BY COUNTRY
-- =========================================================

SELECT
    country,
    type,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE country IS NOT NULL
  AND country <> ''
GROUP BY country, type
ORDER BY country, total_titles DESC;


-- =========================================================
-- 7. TOP CONTENT RATINGS
-- =========================================================

SELECT
    rating,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE rating IS NOT NULL
  AND rating <> ''
GROUP BY rating
ORDER BY total_titles DESC;


-- =========================================================
-- 8. RATINGS BY CONTENT TYPE
-- =========================================================

SELECT
    type,
    rating,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE rating IS NOT NULL
  AND rating <> ''
GROUP BY type, rating
ORDER BY type, total_titles DESC;


-- =========================================================
-- 9. TOP GENRES / CATEGORIES
-- =========================================================

SELECT
    listed_in AS genre,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE listed_in IS NOT NULL
  AND listed_in <> ''
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 15;


-- =========================================================
-- 10. DRAMA AND COMEDY CONTENT
-- =========================================================

SELECT
    SUM(listed_in LIKE '%Dramas%') AS drama_titles,
    SUM(listed_in LIKE '%Comedies%') AS comedy_titles,
    SUM(listed_in LIKE '%Documentaries%') AS documentary_titles
FROM netflix_titles;


-- =========================================================
-- 11. LONGEST MOVIES
-- =========================================================

SELECT
    title,
    duration,
    CAST(
        SUBSTRING_INDEX(duration, ' ', 1)
        AS UNSIGNED
    ) AS duration_minutes
FROM netflix_titles
WHERE type = 'Movie'
  AND duration LIKE '%min%'
ORDER BY duration_minutes DESC
LIMIT 10;


-- =========================================================
-- 12. AVERAGE MOVIE DURATION
-- =========================================================

SELECT
    ROUND(
        AVG(
            CAST(
                SUBSTRING_INDEX(duration, ' ', 1)
                AS UNSIGNED
            )
        ),
        2
    ) AS average_movie_duration_minutes
FROM netflix_titles
WHERE type = 'Movie'
  AND duration LIKE '%min%';


-- =========================================================
-- 13. TV SHOWS WITH THE MOST SEASONS
-- =========================================================

SELECT
    title,
    duration,
    CAST(
        SUBSTRING_INDEX(duration, ' ', 1)
        AS UNSIGNED
    ) AS seasons
FROM netflix_titles
WHERE type = 'TV Show'
  AND duration LIKE '%Season%'
ORDER BY seasons DESC
LIMIT 10;


-- =========================================================
-- 14. CONTENT ADDED DURING THE LAST YEARS OF THE DATASET
-- =========================================================

SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS year_added,
    type,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE date_added IS NOT NULL
  AND date_added <> ''
GROUP BY year_added, type
ORDER BY year_added DESC, total_titles DESC;


-- =========================================================
-- 15. TOP COUNTRIES FOR MOVIES
-- =========================================================

SELECT
    country,
    COUNT(*) AS movie_count
FROM netflix_titles
WHERE type = 'Movie'
  AND country IS NOT NULL
  AND country <> ''
GROUP BY country
ORDER BY movie_count DESC
LIMIT 10;


-- =========================================================
-- 16. TOP COUNTRIES FOR TV SHOWS
-- =========================================================

SELECT
    country,
    COUNT(*) AS tv_show_count
FROM netflix_titles
WHERE type = 'TV Show'
  AND country IS NOT NULL
  AND country <> ''
GROUP BY country
ORDER BY tv_show_count DESC
LIMIT 10;


-- =========================================================
-- 17. YEAR WITH THE HIGHEST NUMBER OF RELEASES
-- =========================================================

SELECT
    release_year,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY release_year
ORDER BY total_titles DESC
LIMIT 1;


-- =========================================================
-- 18. TOP 10 YEARS BY CONTENT ADDED
-- =========================================================

SELECT
    YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS year_added,
    COUNT(*) AS titles_added
FROM netflix_titles
WHERE date_added IS NOT NULL
  AND date_added <> ''
GROUP BY year_added
ORDER BY titles_added DESC
LIMIT 10;


-- =========================================================
-- 19. CONTENT RELEASED AFTER 2015
-- =========================================================

SELECT
    type,
    COUNT(*) AS total_titles
FROM netflix_titles
WHERE release_year > 2015
GROUP BY type
ORDER BY total_titles DESC;


-- =========================================================
-- 20. RANKING YEARS BY NUMBER OF TITLES
-- =========================================================

WITH yearly_content AS (
    SELECT
        release_year,
        COUNT(*) AS total_titles
    FROM netflix_titles
    GROUP BY release_year
)

SELECT
    release_year,
    total_titles,
    RANK() OVER (
        ORDER BY total_titles DESC
    ) AS year_rank
FROM yearly_content
ORDER BY year_rank
LIMIT 10;
