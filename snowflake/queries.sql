-- Create database and schema
CREATE DATABASE IF NOT EXISTS MARKEL_PROJECT;
USE DATABASE MARKEL_PROJECT;
USE SCHEMA PUBLIC;

-- Create Titanic table
CREATE OR REPLACE TABLE TITANIC (
    PASSENGERID INT,
    SURVIVED INT,
    PCLASS INT,
    NAME STRING,
    SEX STRING,
    AGE FLOAT,
    SIBSP INT,
    PARCH INT,
    TICKET STRING,
    FARE FLOAT,
    CABIN STRING,
    EMBARKED STRING
);

-- Insert sample data
INSERT INTO TITANIC VALUES
(1, 0, 3, 'Braund, Mr. Owen Harris', 'male', 22.0, 1, 0, 'A/5 21171', 7.25, NULL, 'S'),
(2, 1, 1, 'Cumings, Mrs. John Bradley', 'female', 38.0, 1, 0, 'PC 17599', 71.28, 'C85', 'C'),
(3, 1, 3, 'Heikkinen, Miss. Laina', 'female', 26.0, 0, 0, 'STON/O2', 7.93, NULL, 'S'),
(4, 1, 1, 'Futrelle, Mrs. Jacques Heath', 'female', 35.0, 1, 0, '113803', 53.1, 'C123', 'S'),
(5, 0, 3, 'Allen, Mr. William Henry', 'male', 35.0, 0, 0, '373450', 8.05, NULL, 'S');

-- Survival rate by gender
SELECT SEX,
       COUNT(*) as total,
       SUM(SURVIVED) as survived,
       ROUND(AVG(SURVIVED)*100, 1) as survival_pct
FROM TITANIC
GROUP BY SEX;

-- Average fare by passenger class
SELECT PCLASS,
       ROUND(AVG(FARE), 2) as avg_fare,
       COUNT(*) as passengers
FROM TITANIC
GROUP BY PCLASS
ORDER BY PCLASS;
