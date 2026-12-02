CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);

CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

SELECT * FROM DEPARTMENTS;
SELECT * FROM EMPLOYEES;

-- # 1 ================================
SELECT 
E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E
INNER JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;

-- # 2 ================================
SELECT 
E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D 
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;

-- # 3 ================================
SELECT 
D.DEPARTMENT_NAME, E.EMPLOYEE_NAME
FROM EMPLOYEES E
RIGHT JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;

-- # 4 ===============================
SELECT
EMPLOYEE_NAME FROM EMPLOYEES
WHERE DEPARTMENT_ID IS NULL;

-- # 5 ===============================
SELECT D.DEPARTMENT_NAME 
FROM DEPARTMENTS D
LEFT JOIN EMPLOYEES E 
ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
WHERE E.EMPLOYEE_ID IS NULL;

-- # 6 ===============================
SELECT E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE D.LOCATION = 'NOIDA';

-- # 7 ===============================
SELECT E.EMPLOYEE_NAME, E.SALARY
FROM EMPLOYEES E JOIN DEPARTMENTS D
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
WHERE D.DEPARTMENT_NAME = 'IT' AND E.SALARY > 55000;

-- # 8 ================================
SELECT E.EMPLOYEE_NAME, D.DEPARTMENT_NAME,E.SALARY
FROM EMPLOYEES E 
LEFT JOIN DEPARTMENTS D 
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
ORDER BY E.SALARY DESC;

-- # 9 =================================
SELECT E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E 
CROSS JOIN DEPARTMENTS D;

-- # 10 ================================
SELECT E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E 
LEFT JOIN DEPARTMENTS D 
ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
UNION 
SELECT E.EMPLOYEE_NAME, D.DEPARTMENT_NAME
FROM EMPLOYEES E 
RIGHT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID;

-- # 11 ==================================
SELECT D.DEPARTMENT_NAME, 
       COUNT(E.EMPLOYEE_ID) AS EMPLOYEE_COUNT
       FROM DEPARTMENTS D
       LEFT JOIN EMPLOYEES E 
       ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
       GROUP BY D.DEPARTMENT_ID, D.DEPARTMENT_NAME;
-- # 12 ===================================
SELECT D.DEPARTMENT_NAME,
COALESCE(SUM(E.SALARY), 0)AS TOTAL_SALARY
FROM DEPARTMENTS D LEFT JOIN EMPLOYEES E ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_NAME;

-- # 13 ====================================
SELECT D.DEPARTMENT_NAME,
COUNT(E.EMPLOYEE_ID) AS TOTAL
FROM DEPARTMENTS D JOIN EMPLOYEES E ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_NAME HAVING COUNT(*) >=2;
	   
-- # 14 ====================================
SELECT D.DEPARTMENT_NAME, AVG(E.SALARY) AS AVG_SALARY
FROM DEPARTMENTS D JOIN EMPLOYEES E ON D.DEPARTMENT_ID = E.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_NAME;

-- # 15 =====================================
SELECT d.department_name, e.employee_name, e.salary
FROM employees e JOIN departments d ON e.department_id = d.department_id
WHERE (e.department_id, e.salary) IN (
  SELECT department_id, MAX(salary)
  FROM employees WHERE department_id IS NOT NULL
  GROUP BY department_id
);

-- # 16 =======================================
SELECT e.employee_name, e.salary, d.department_name
FROM employees e JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > (
  SELECT AVG(salary) FROM employees
  WHERE department_id = e.department_id
);

-- # 17 =========================================
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM employees e LEFT JOIN employees m ON e.manager_id = m.employee_id;

-- # 18 =========================================
SELECT a.employee_name AS emp1, b.employee_name AS emp2, d.department_name
FROM employees a JOIN employees b ON a.department_id = b.department_id
AND a.employee_id < b.employee_id
JOIN departments d ON a.department_id = d.department_id;

-- # 19 ==========================================
SELECT d.department_name, e.employee_name, e.salary
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id AND e.salary > 50000;

-- # 20 =========================================
SELECT m.employee_name AS manager, COUNT(e.employee_id) AS reports
FROM employees e JOIN employees m ON e.manager_id = m.employee_id
GROUP BY m.employee_name HAVING COUNT(*) >= 2;

-- FINISH -- 