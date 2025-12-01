USE hr_analytics;

-- Load CSV safely (make sure file path matches your machine)
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/hr_employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(employee_id, age, gender, hire_date, @termination_date, department, job_role, manager_id, location, education, monthly_income, performance_rating, @last_promotion_date, attrition, num_trainings, job_satisfaction, work_life_balance, years_at_company)
SET
    termination_date = NULLIF(@termination_date, ''),
    last_promotion_date = NULLIF(@last_promotion_date, '');
    
-- Convert any zero-dates to NULL
UPDATE employees
SET hire_date = NULL WHERE CONCAT('', hire_date) = '0000-00-00';
UPDATE employees
SET termination_date = NULL WHERE CONCAT('', termination_date) = '0000-00-00';
UPDATE employees
SET last_promotion_date = NULL WHERE CONCAT('', last_promotion_date) = '0000-00-00';
