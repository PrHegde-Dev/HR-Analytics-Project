-- 1. Create database
CREATE DATABASE IF NOT EXISTS hr_analytics;

-- 2. Use the database
USE hr_analytics;

-- 3. Create employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10),
    hire_date DATE,
    termination_date DATE,
    department VARCHAR(50),
    job_role VARCHAR(50),
    manager_id INT,
    location VARCHAR(50),
    education VARCHAR(50),
    monthly_income DECIMAL(10,2),
    performance_rating INT,
    last_promotion_date DATE,
    attrition VARCHAR(5),
    num_trainings INT,
    job_satisfaction INT,
    work_life_balance INT,
    years_at_company DECIMAL(4,2)
);
