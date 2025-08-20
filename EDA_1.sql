--Exploratory Data Analysis (EDA) from layoffs data/table
SELECT * FROM layoffs
LIMIT 10;

--Transform data types into float at precentage_laid_off column
UPDATE layoffs
SET percentage_laid_off = NULL
WHERE percentage_laid_off = 'NULL';

ALTER TABLE layoffs
ALTER COLUMN percentage_laid_off TYPE numeric
USING percentage_laid_off :: numeric;

--Transform data types into float at funds_raised_millions column
UPDATE layoffs
SET funds_raised_millions = NULL
WHERE funds_raised_millions = 'NULL';

ALTER TABLE layoffs
ALTER COLUMN funds_raised_millions TYPE numeric
USING percentage_laid_off :: numeric;

--Transform data types into float at total_laid_off column
UPDATE layoffs
SET total_laid_off = NULL
WHERE total_laid_off = 'NULL';

ALTER TABLE layoffs
ALTER COLUMN total_laid_off TYPE numeric
USING total_laid_off :: numeric;


--Looking maximum and minimum of precentage laid off
SELECT
	MAX(percentage_laid_off),
	MIN(percentage_laid_off)
FROM layoffs
WHERE percentage_laid_off IS NOT NULL;

SELECT *
FROM layoffs
WHERE percentage_laid_off = 1;


-- Sort by funds_raised_millions to see how large the companies are in terms of raised capital
SELECT *
FROM layoffs
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


--Look companies with the biggest layoff
SELECT
	company,
	total_laid_off
FROM layoffs
WHERE total_laid_off IS NOT NULL
ORDER BY 2 DESC
LIMIT 5;


--Look company with the most total layoff
SELECT
	company,
	SUM(total_laid_off) AS total_layoff
FROM layoffs
WHERE total_laid_off IS NOT NULL
GROUP BY 1
ORDER BY 2 DESC;


--Look top 3 ranking of layoff at the company per year
WITH company_year AS
( 
	SELECT
		company,
		EXTRACT(YEAR FROM date) AS years,
		SUM(total_laid_off) AS total_laid_off
	FROM layoffs
	WHERE total_laid_off IS NOT NULL
	GROUP BY 1,2
)
, company_year_rank AS
(
	SELECT
		company,
		EXTRACT(YEAR FROM date) AS years,
		total_laid_off,
		DENSE_RANK() OVER(PARTITION BY EXTRACT(YEAR FROM date) ORDER BY total_laid_off DESC) AS ranking
	FROM layoffs
	WHERE total_laid_off IS NOT NULL
)
SELECT
	company,
	years,
	ranking
FROM company_year_rank
WHERE 
	ranking <= 3
	AND
	years IS NOT NULL
ORDER BY
	years ASC,
	total_laid_off DESC;


-- Rolling Total of Layoffs Per Month
SELECT
	TO_CHAR(date, 'YYYY-MM') AS dates,
	SUM(total_laid_off) AS total_laid_off
FROM layoffs
GROUP BY 1
ORDER BY 1;

WITH date_cte AS
(
	SELECT
		TO_CHAR(date, 'YYYY-MM') AS dates,
		SUM(total_laid_off) AS total_laid_off
	FROM layoffs
	GROUP BY 1
	ORDER BY 1
)
SELECT
	dates,
	SUM(total_laid_off) OVER(ORDER BY dates ASC) AS rolling_total_layoffs
FROM date_cte
ORDER BY dates ASC;
	