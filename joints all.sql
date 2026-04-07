CREATE TABLE Employees5(Empid INT, NAME varchar(50),
manager_id INT);
INSERT INTO Employees5 (Empid, name, manager_id)
VALUES
(1, 'AARAV', NULL),
(2, 'ISHA', 1),
(3, 'ROHAN', 1),
(4, 'MEERA', 2);
SELECT
e.name AS Employee_Name,
m.name AS Manager_Name
FROM Employees5 e
JOIN Employees5 m ON e.manager_id = m.Empid;
SELECT
e1.name AS Person_A,
e2.name AS Person_B
FROM Employees5 e1
CROSS JOIN Employees5 e2;
SELECT 
e1.name AS Person_A,
e2.name AS Person_b
FROM Employees5 e1
CROSS JOIN Employees5 e2
WHERE e1.name <> e2.name;
SELECT 
e.name AS Employee_name,
m.name AS Manager_name
FROM Employees5 e
LEFT JOIN Employees5 m ON e.manager_id =m.empid;
SELECT 
m.name AS Manager_name,
COUNT(e.Empid) AS Total_Subordinates
FROM Employees5 e
JOIN Employees5 m ON e.manager_id = m.Empid
GROUP BY m.name;
SELECT
m.name AS Manager_Name,
COUNT(e.Empid) AS Total_Subordinates
FROM Employees5 e
JOIN Employees5 m ON e.manager_id = m.Empid
GROUP BY m.name
HAVING COUNT(e.Empid) > 1;