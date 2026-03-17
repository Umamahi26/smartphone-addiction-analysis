-- TOTAL USERS
SELECT
	COUNT(DISTINCT user_id) AS total_users
FROM smartphone_usage;

-- AVERAGE SCREEN TIME
SELECT
	ROUND(AVG(daily_screen_time_hours),2) AS avg_screen_time
FROM smartphone_usage;

-- ADDDICTION RATE
SELECT
	addicted_label,
	COUNT(*) * 100.0/SUM(COUNT(*)) OVER() AS addiction_rate
FROM smartphone_usage
GROUP BY addicted_label;

-- SCREEN TIME VS STRESS
SELECT
	stress_level,
	ROUND(AVG(daily_screen_time_hours),2) AS avg_screen_time
FROM smartphone_usage
GROUP BY stress_level
ORDER BY avg_screen_time DESC;

-- SLEEP IMPACT ANALYSIS
SELECT
	addicted_label,
	ROUND(AVG(sleep_hours),2) AS avg_sleep
FROM smartphone_usage
GROUP BY addicted_label;

-- TOP RISK AGE GROUP
SELECT
	CASE
		WHEN age <= 18 THEN 'Teen'
		WHEN age <= 25 THEN 'Yound Adult'
		WHEN age <= 40 THEN 'Adult'
		ELSE 'Senior'
	END AS age_group,
	COUNT(*) AS addicted_users
FROM smartphone_usage
WHERE addicted_label = 1
GROUP BY
	CASE
		WHEN age <= 18 THEN 'Teen'
		WHEN age <= 25 THEN 'Yound Adult'
		WHEN age <= 40 THEN 'Adult'
		ELSE 'Senior'
	END
ORDER BY addicted_users DESC;

-- AVG SCREEN TIME BY GENDER
SELECT
	gender,
	ROUND(AVG(daily_screen_time_hours),2) AS avg_screen_time
FROM smartphone_usage
GROUP BY gender
ORDER BY avg_screen_time DESC;

-- AVG WEEKEND SCREEN TIME
SELECT
	ROUND(AVG(weekend_screen_time),2) AS avg_weekend_screen_time
FROM smartphone_usage;

-- SLEEP TIME VS ADDICTION LEVEL
SELECT
	addiction_level,
	ROUND(AVG(daily_screen_time_hours),2) AS avg_screen_time
FROM smartphone_usage
GROUP BY addiction_level
ORDER BY avg_screen_time DESC;

