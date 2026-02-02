CREATE DATABASE IF NOT EXISTS ChurnDB;
USE ChurnDB;
CREATE TABLE CustomerSubscriptions (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    SubscriptionType VARCHAR(20),
    SubscriptionDate DATE,
    LastLoginDate DATE,
    TotalSessions INT,
    FeedbackScore INT,
    IsChurned INT
);
INSERT INTO CustomerSubscriptions VALUES
(1, 'Amit Sharma', 24, 'Male', 'Monthly', '2023-01-10', '2024-10-01', 3, 4, 1),
(2, 'Neha Verma', 31, 'Female', 'Yearly', '2022-06-15', '2025-01-05', 48, 9, 0),
(3, 'Rahul Singh', 28, 'Male', 'Quarterly', '2023-08-01', '2024-12-15', 10, 6, 0),
(4, 'Priya Das', 22, 'Female', 'Monthly', '2024-02-12', '2024-08-20', 2, 3, 1),
(5, 'Ankit Roy', 40, 'Male', 'Yearly', '2021-05-20', '2025-01-12', 65, 10, 0),
(6, 'Sneha Paul', 27, 'Female', 'Quarterly', '2023-09-18', '2024-07-01', 6, 4, 1),
(7, 'Rohit Mehta', 35, 'Male', 'Monthly', '2023-03-05', '2024-11-10', 8, 5, 0),
(8, 'Kavita Jain', 29, 'Female', 'Monthly', '2024-01-01', '2024-06-15', 4, 2, 1),
(9, 'Suresh Kumar', 46, 'Male', 'Yearly', '2020-11-11', '2025-01-01', 80, 9, 0),
(10, 'Pooja Singh', 33, 'Female', 'Quarterly', '2022-10-10', '2024-09-01', 7, 6, 0);

#QUERY 1
SELECT
    SubscriptionType,
    IsChurned,
    COUNT(*) AS CustomerCount
FROM CustomerSubscriptions
GROUP BY SubscriptionType, IsChurned
ORDER BY SubscriptionType, IsChurned;

#QUERY 2
SELECT
    SubscriptionType,
    Gender,
    ROUND(AVG(FeedbackScore), 2) AS Avg_FeedbackScore
FROM CustomerSubscriptions
GROUP BY SubscriptionType, Gender
ORDER BY SubscriptionType, Gender;

#QUERY 3
SELECT
    CustomerID,
    Name,
    TotalSessions,
    FeedbackScore
FROM CustomerSubscriptions
WHERE TotalSessions < 5
  AND FeedbackScore < 5;

#QUERY 4
SELECT
    CustomerID,
    Name,
    LastLoginDate
FROM CustomerSubscriptions
WHERE LastLoginDate < CURRENT_DATE - INTERVAL 60 DAY;

#QUERY 5
SELECT
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        (SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS ChurnRate_Percent
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

#QUERY 6
SELECT
    SubscriptionType,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        (SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS ChurnRate_Percent
FROM CustomerSubscriptions
GROUP BY SubscriptionType;

#QUERY 7
SELECT
    CASE
        WHEN Age BETWEEN 18 AND 25 THEN '18–25'
        WHEN Age BETWEEN 26 AND 35 THEN '26–35'
        WHEN Age BETWEEN 36 AND 45 THEN '36–45'
        ELSE '46+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) AS ChurnedCustomers,
    ROUND(
        (SUM(CASE WHEN IsChurned = 1 THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS ChurnRate_Percent
FROM CustomerSubscriptions
GROUP BY AgeGroup
ORDER BY AgeGroup;
