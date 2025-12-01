USE hr_analytics;

-- 1. Overall attrition
SELECT 
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    COUNT(*) AS total_employees,
    ROUND(100.0 * SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_pct
FROM employees;

-- 2. Attrition by department
SELECT 
    department,
    COUNT(*) AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(100.0 * SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_pct
FROM employees
GROUP BY department
ORDER BY attrition_pct DESC;

-- 3. Avg tenure by attrition
SELECT 
    attrition,
    ROUND(AVG(years_at_company), 2) AS avg_years
FROM employees
GROUP BY attrition;

-- 4. Tenure buckets
SELECT
    CASE
        WHEN years_at_company < 1 THEN '<1'
        WHEN years_at_company BETWEEN 1 AND 3 THEN '1-3'
        WHEN years_at_company BETWEEN 3 AND 5 THEN '3-5'
        ELSE '5+'
    END AS tenure_bucket,
    COUNT(*) AS total,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS left_count,
    ROUND(100.0 * SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_pct
FROM employees
GROUP BY tenure_bucket
ORDER BY FIELD(tenure_bucket, '<1','1-3','3-5','5+');

-- 5. Attrition vs Job Satisfaction & Work-Life Balance
SELECT 
    job_satisfaction, 
    work_life_balance, 
    ROUND(AVG(monthly_income),0) AS avg_income,
    ROUND(100.0 * SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_pct
FROM employees
GROUP BY job_satisfaction, work_life_balance
ORDER BY attrition_pct DESC
LIMIT 20;
