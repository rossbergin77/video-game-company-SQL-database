use studio;

-- List employees who earn more than 45,000
SELECT * FROM Employee
WHERE salary > 45000;

-- Get all employees who work in counties Dublin, Cork, or Galway
SELECT fname, lname, county FROM Employee
WHERE county IN ('Dublin', 'Cork', 'Galway');

-- Employees hired between 2020 and 2022
SELECT fname, lname, hire_date FROM Employee
WHERE hire_date BETWEEN '2020-01-01' AND '2022-12-31';

-- Find employees whose last name begins with "Mc"
SELECT fname, lname FROM Employee
WHERE lname LIKE 'Mc%';

-- Get employees hired in 2023
SELECT fname, lname, hire_date 
FROM Employee
WHERE YEAR(hire_date) = 2023;

-- Assets created in February
SELECT * FROM Asset
WHERE MONTH(date_created) = 2;

-- List employees ordered by salary descending
SELECT fname, lname, salary FROM Employee
ORDER BY salary DESC;

-- Order employees by county then last name
SELECT fname, lname, county FROM Employee
ORDER BY county, lname;

-- Count number of employees per department
SELECT department_ID, COUNT(*) AS num_employees
FROM Employee
GROUP BY department_ID;

-- Average salary of all employees
SELECT AVG(salary) AS avg_salary FROM Employee;

-- Total minutes worked on all assets
SELECT SUM(minutes) AS total_minutes FROM WorksOn;

-- Highest employee salary
SELECT MAX(salary) AS max_salary FROM Employee;

-- Earliest game version date
SELECT MIN(version_date) AS earliest_update FROM GameVersion;

-- Total assets created per asset type
SELECT asset_type, COUNT(*) AS total_assets
FROM Asset
GROUP BY asset_type;

-- Departments with more than 2 employees, there is none so no return
SELECT department_ID, COUNT(*) AS employees
FROM Employee
GROUP BY department_ID
HAVING COUNT(*) > 2;

-- Departments with average salaries above 45k
SELECT department_ID, AVG(salary) AS avg_salary
FROM Employee
GROUP BY department_ID
HAVING AVG(salary) > 45000;

-- Employees who have worked 500 or more minutes total
SELECT employee_ID, SUM(minutes) AS total_work
FROM WorksOn
GROUP BY employee_ID
HAVING SUM(minutes) >= 500;

-- List employees with their department names
SELECT fname, lname, department_name
FROM Employee
NATURAL JOIN Department;

-- List games and the departments that created them
SELECT title, department_name
FROM Game
NATURAL JOIN Department;

-- Show employees and the assets they worked on
SELECT fname, lname, asset_type, minutes
FROM WorksOn
NATURAL JOIN Employee
NATURAL JOIN Asset;

-- List games and the asset types used in them
SELECT title, asset_type
FROM GameAsset
NATURAL JOIN Game
NATURAL JOIN Asset;

-- Games, their genres, and their platforms
SELECT title, genre, platform_name
FROM Game
NATURAL JOIN GameGenre
NATURAL JOIN isPlayedOn
NATURAL JOIN Platform;

-- All employees with minutes worked including those with no work records, all do have records
SELECT fname, lname, minutes
FROM Employee
NATURAL LEFT JOIN WorksOn;

-- All assets and employees who worked on them, even if asset has no worker, all assets have one
SELECT asset_ID, asset_type, employee_ID
FROM Asset
NATURAL RIGHT JOIN WorksOn;

-- Assets that have not been used in any game
SELECT asset_ID, asset_type
FROM Asset
NATURAL LEFT JOIN GameAsset
WHERE GameAsset.asset_ID IS NULL;

-- Employees in the Marketing department
SELECT fname, lname
FROM Employee
NATURAL JOIN Department
WHERE department_name = 'Marketing';

-- Games listed alphabetically with department names
SELECT title, department_name
FROM Game
NATURAL JOIN Department
ORDER BY title;

-- Games with titles containing "Chron"
SELECT game_ID, title
FROM Game
WHERE title LIKE '%Chron%';

-- Total work minutes per employee with their full name
SELECT concat(fname, ' ',lname) as 'Employee', SUM(minutes) AS total_minutes
FROM Employee
NATURAL JOIN WorksOn
GROUP BY employee_ID;

-- Platforms used by at least 3 different games
SELECT platform_name, COUNT(*) AS num_games
FROM isPlayedOn
NATURAL JOIN Platform
GROUP BY platform_ID
HAVING COUNT(*) >= 3;

-- Game versions released in 2024
SELECT version_ID, game_ID, version_date
FROM GameVersion
WHERE YEAR(version_date) = 2024;

-- Patch notes created after June 2023
SELECT title, author, date_changed
FROM PatchNotes
WHERE date_changed > '2023-06-30';

-- Latest version per game
SELECT title, version_number, version_date
FROM Game
NATURAL JOIN GameVersion gv1
WHERE version_number = (
    SELECT MAX(version_number)
    FROM GameVersion gv2
    WHERE gv2.game_ID = gv1.game_ID
);

-- Games developed by departments 1, 2, or 5
SELECT title FROM Game
WHERE department_ID IN (1,2,5);

-- Number of genres per game
SELECT game_ID, COUNT(*) AS genre_count
FROM GameGenre
GROUP BY game_ID;

-- Games available on PC
SELECT title
FROM Game
NATURAL JOIN isPlayedOn
NATURAL JOIN Platform
WHERE platform_name = 'PC';

-- Display full employee names
SELECT CONCAT(fname, ' ', lname) AS 'Employee'
FROM Employee;

-- Number of assets created each month
SELECT MONTH(date_created) AS month_num, COUNT(*) AS num_assets
FROM Asset
GROUP BY MONTH(date_created);

-- Games using more than one asset
SELECT game_ID, COUNT(*) AS asset_count
FROM GameAsset
GROUP BY game_ID
HAVING COUNT(*) > 1;

-- Employee list sorted by earliest hire date
SELECT fname, lname, hire_date
FROM Employee
ORDER BY hire_date ASC;
