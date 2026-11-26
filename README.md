# Netflix Data Analysis using SQL

## Overview

This project performs exploratory data analysis (EDA) on the Netflix Movies and TV Shows dataset using MySQL.

The analysis focuses on content distribution, country-wise trends, genres, ratings, release years, and content duration to identify meaningful patterns in the Netflix catalog.

## Objectives

- Analyze the distribution of Movies and TV Shows
- Identify content trends over time
- Analyze country-wise content distribution
- Explore popular genres and ratings
- Analyze movie duration and TV Show seasons
- Identify major content distribution patterns

## Dataset

The project uses the Netflix Movies and TV Shows dataset containing information about titles available on Netflix.

Key attributes include:

- Show ID
- Type
- Title
- Director
- Cast
- Country
- Date Added
- Release Year
- Rating
- Duration
- Genre
- Description

## Technologies Used

- MySQL

## SQL Concepts Used

- Aggregation with `COUNT`, `AVG`, `GROUP BY`, `HAVING` and `ORDER BY`
- Filtering with `WHERE` and `LIMIT`
- String parsing with `SUBSTRING_INDEX` (duration in minutes / seasons)
- Date parsing with `STR_TO_DATE` and `YEAR` (`date_added` is stored as text)
- A scalar subquery for percentage share
- A Common Table Expression (CTE) with the `RANK()` window function
- Data quality checks: duplicates, missing values, value ranges

## Questions Answered

The 20 queries in `sql/04_analysis.sql` cover:

- Movies vs TV shows, by count and percentage
- Titles by release year and by year added to Netflix
- Top countries overall, for movies and for TV shows
- Ratings overall and by content type
- Top genres, plus drama and comedy titles
- Longest movies, average movie duration, TV shows with the most seasons
- Content released after 2015, and years ranked by number of titles

## How to Run

1. Download the Netflix Movies and TV Shows dataset (`netflix_titles.csv`) from Kaggle.
2. Run `sql/01_create_database.sql` and `sql/02_create_table.sql` in MySQL.
3. Import `netflix_titles.csv` into the `netflix_titles` table (for example with the MySQL Workbench Table Data Import Wizard).
4. Run `sql/03_data_cleaning.sql` to check data quality, then `sql/04_analysis.sql`.

## Project Structure

```text
netflix-sql-data-analysis/
├── README.md
└── sql/
    ├── 01_create_database.sql   # Create the database
    ├── 02_create_table.sql      # Table schema
    ├── 03_data_cleaning.sql     # Data quality checks
    └── 04_analysis.sql          # 20 analysis queries
```
