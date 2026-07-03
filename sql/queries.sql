-- Stroke rate by age group
SELECT
    CASE
        WHEN age < 40 THEN 'Under 40'
        WHEN age BETWEEN 40 AND 60 THEN '40-60'
        ELSE 'Over 60'
    END AS age_group,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(100.0 * SUM(stroke) / COUNT(*), 2) AS stroke_rate_pct
FROM stroke_patients
GROUP BY age_group
ORDER BY stroke_rate_pct DESC;

-- Risk factor combo analysis
SELECT
    hypertension,
    heart_disease,
    COUNT(*) AS total_patients,
    ROUND(100.0 * SUM(stroke) / COUNT(*), 2) AS stroke_rate_pct
FROM stroke_patients
GROUP BY hypertension, heart_disease
ORDER BY stroke_rate_pct DESC;

-- Stroke rate by smoking status
SELECT
    smoking_status,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(100.0 * SUM(stroke) / COUNT(*), 2) AS stroke_rate_pct
FROM stroke_patients
WHERE smoking_status != 'Unknown'
GROUP BY smoking_status
ORDER BY stroke_rate_pct DESC;

-- Average glucose, BMI and age by stroke outcome
SELECT
    stroke,
    ROUND(AVG(avg_glucose_level)::NUMERIC, 2) AS avg_glucose,
    ROUND(AVG(bmi)::NUMERIC, 2) AS avg_bmi,
    ROUND(AVG(age)::NUMERIC, 1) AS avg_age
FROM stroke_patients
GROUP BY stroke;