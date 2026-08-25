USE netflix_analysis;

-- ============================================
-- DATA QUALITY CHECKS
-- ============================================

-- Check total number of records
SELECT COUNT(*) AS total_records
FROM netflix_titles;


-- Check for duplicate show IDs
SELECT
    show_id,
    COUNT(*) AS occurrences
FROM netflix_titles
GROUP BY show_id
HAVING COUNT(*) > 1;


-- Check missing values
SELECT
    SUM(show_id IS NULL OR show_id = '') AS missing_show_id,
    SUM(title IS NULL OR title = '') AS missing_title,
    SUM(type IS NULL OR type = '') AS missing_type,
    SUM(country IS NULL OR country = '') AS missing_country,
    SUM(date_added IS NULL OR date_added = '') AS missing_date_added,
    SUM(rating IS NULL OR rating = '') AS missing_rating,
    SUM(duration IS NULL OR duration = '') AS missing_duration,
    SUM(listed_in IS NULL OR listed_in = '') AS missing_genres
FROM netflix_titles;


-- Check content types
SELECT
    type,
    COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY type;


-- Check release year range
SELECT
    MIN(release_year) AS earliest_release_year,
    MAX(release_year) AS latest_release_year
FROM netflix_titles;


-- Check distinct ratings
SELECT DISTINCT rating
FROM netflix_titles
WHERE rating IS NOT NULL
  AND rating <> ''
ORDER BY rating;
