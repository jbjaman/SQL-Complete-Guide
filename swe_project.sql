
-- ============================================================================
-- FINAL MINI-PROJECT: SOFTWARE ENGINEERING MANAGEMENT SYSTEM
-- PostgreSQL | Classes 22 - 24
-- ============================================================================

-- ============================================================================
-- PART 1: DATABASE SETUP, DDL & BASIC CRUD
-- ============================================================================

-- TODO 1.1: CLEAN RESET

DROP TABLE IF EXISTS tasks, projects, developers, teams CASCADE;


-- TODO 1.2: CREATE FOUR RELATED TABLES

-- TABLE 1: TEAMS

CREATE TABLE teams (
    team_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'inactive'))
);


-- TABLE 2: DEVELOPERS

CREATE TABLE developers (
    developer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    developer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    bonus_pct NUMERIC(5, 2) CHECK (bonus_pct BETWEEN 0 AND 100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    team_id INT REFERENCES teams(team_id) ON DELETE SET NULL,
    manager_id INT REFERENCES developers(developer_id) ON DELETE SET NULL
);


-- TABLE 3: PROJECTS

CREATE TABLE projects (
    project_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(12, 2) CHECK (budget >= 0),
    start_date DATE NOT NULL,
    end_date DATE,
    team_id INT REFERENCES teams(team_id) ON DELETE SET NULL,
    CHECK (end_date IS NULL OR end_date >= start_date)
);


-- TABLE 4: TASKS

CREATE TABLE tasks (
    task_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    task_title VARCHAR(150) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL
        CHECK (priority IN ('low', 'medium', 'high')),
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('pending', 'in_progress', 'completed')),
    estimated_hours NUMERIC(6, 2) CHECK (estimated_hours >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    due_date DATE,
    project_id INT REFERENCES projects(project_id) ON DELETE SET NULL,
    developer_id INT REFERENCES developers(developer_id) ON DELETE SET NULL
);


-- TODO 1.3: ALTER TABLE

-- ADD COLUMN

ALTER TABLE teams
ADD COLUMN description TEXT;


-- ALTER COLUMN

ALTER TABLE teams
ALTER COLUMN status SET DEFAULT 'active';


-- ADD TEMPORARY COLUMN

ALTER TABLE teams
ADD COLUMN temporary_note VARCHAR(100);


-- DROP COLUMN

ALTER TABLE teams
DROP COLUMN temporary_note;


-- TODO 1.4: INSERT SAMPLE DATA

-- INSERT TEAMS (5 PARENT ROWS)

INSERT INTO teams (team_name, location, status, description)
VALUES
('Backend Team', 'Dhaka', 'active', 'Backend development team'),
('Frontend Team', 'Dhaka', 'active', 'Frontend development team'),
('AI Team', 'Chittagong', 'active', 'AI and machine learning team'),
('QA Team', 'Dhaka', 'active', 'Quality assurance team'),
('Research Team', 'Sylhet', 'inactive', 'Currently no active projects');


-- INSERT DEVELOPERS (6 ROWS)

INSERT INTO developers
(developer_name, email, job_title, salary, bonus_pct,
 is_active, hire_date, team_id, manager_id)
VALUES
('Rahim Ahmed', 'rahim@example.com', 'Engineering Manager',
 90000, 15.00, TRUE, '2023-01-10', 1, NULL),

('Karim Hasan', 'karim@example.com', 'Senior Backend Developer',
 75000, 10.00, TRUE, '2023-03-15', 1, 1),

('Sakib Islam', 'sakib@example.com', 'Backend Developer',
 50000, NULL, TRUE, '2024-02-20', 1, 1),

('Nusrat Jahan', 'nusrat@example.com', 'Frontend Developer',
 60000, 8.00, TRUE, '2023-06-01', 2, 1),

('Fahim Rahman', 'fahim@example.com', 'AI Engineer',
 85000, NULL, TRUE, '2024-01-05', 3, 1),

('Tanvir Hasan', 'tanvir@example.com', 'Junior Developer',
 35000, NULL, TRUE, '2025-01-15', NULL, 2);


-- INSERT PROJECTS (5 ROWS)

INSERT INTO projects
(project_name, description, budget, start_date, end_date, team_id)
VALUES
('ERP Management System', 'Enterprise resource planning software',
 500000, '2025-01-01', '2025-12-31', 1),

('E-Commerce Platform', 'Online shopping platform',
 300000, '2025-02-01', '2025-10-31', 2),

('AI Chatbot', 'AI-powered customer support chatbot',
 450000, '2025-03-01', '2025-11-30', 3),

('Quality Testing System', 'Automated software testing system',
 150000, '2025-04-01', '2025-09-30', 4),

('Internal Research Tool', 'Internal research project',
 100000, '2025-05-01', NULL, NULL);


-- INSERT TASKS (18 ROWS)

INSERT INTO tasks
(task_title, description, priority, status,
 estimated_hours, due_date, project_id, developer_id)
VALUES
('Database Design', 'Design ERP database', 'high',
 'completed', 20, '2025-02-10', 1, 1),

('Authentication API', 'Develop authentication API', 'high',
 'in_progress', 15, '2025-03-10', 1, 2),

('User Management', 'Develop user management module', 'medium',
 'pending', 12, '2025-04-10', 1, 3),

('Inventory Module', 'Develop inventory module', 'high',
 'in_progress', 30, '2025-05-10', 1, 2),

('Dashboard UI', 'Create ERP dashboard', 'medium',
 'completed', 18, '2025-03-15', 1, 4),

('Product Catalog', 'Build product catalog', 'high',
 'completed', 20, '2025-03-20', 2, 4),

('Shopping Cart', 'Develop shopping cart', 'high',
 'in_progress', 15, '2025-04-20', 2, 4),

('Payment Integration', 'Integrate payment system', 'high',
 'pending', 25, '2025-05-20', 2, 2),

('Product Search', 'Implement product search', 'low',
 'completed', 10, '2025-06-20', 2, 6),

('Chatbot Training', 'Prepare chatbot training data', 'high',
 'in_progress', 25, '2025-04-15', 3, 5),

('AI Model Integration', 'Integrate AI model', 'high',
 'pending', 30, '2025-05-15', 3, 5),

('Chatbot UI', 'Build chatbot interface', 'medium',
 'completed', 15, '2025-06-15', 3, 4),

('Test Automation', 'Create automated test cases', 'high',
 'in_progress', 20, '2025-06-01', 4, NULL),

('Bug Reporting', 'Develop bug reporting module', 'medium',
 'pending', 12, '2025-07-01', 4, 3),

('API Testing', 'Test backend APIs', 'high',
 'completed', 15, '2025-08-01', 4, 2),

('Research Analysis', 'Analyze research data', 'low',
 'pending', 10, '2025-09-01', 4, 5),

('Unassigned Task', 'Task without assigned developer', 'medium',
 'pending', 8, '2025-10-01', 1, NULL),

('Unlinked Task', 'Task without a linked project', 'low',
 'pending', 5, '2025-11-01', NULL, 6);


-- TODO 1.5: BASIC CRUD & TRANSACTION SAFETY

-- SELECT: PREVIEW TABLES

SELECT * FROM teams;
SELECT * FROM developers;
SELECT * FROM projects;
SELECT * FROM tasks;


-- INSERT WITH RETURNING

INSERT INTO developers
(developer_name, email, job_title, salary, hire_date)
VALUES
('New Developer', 'newdev@example.com',
 'Software Developer', 40000, CURRENT_DATE)
RETURNING *;


-- UPDATE WITH RETURNING

UPDATE developers
SET salary = salary + 5000
WHERE developer_id = 3
RETURNING *;


-- DELETE WITH RETURNING

DELETE FROM developers
WHERE email = 'newdev@example.com'
RETURNING *;


-- TRANSACTION SAFETY: DELETE + UPDATE + ROLLBACK

BEGIN;

DELETE FROM tasks
WHERE task_id = 18;

UPDATE tasks
SET status = 'completed'
WHERE task_id = 2;

-- Undo both changes

ROLLBACK;


-- ============================================================================
-- PART 2: FILTERING, AGGREGATIONS & SORTING
-- ============================================================================

-- TODO 2.1: WHERE & LOGICAL OPERATORS

-- AND

SELECT *
FROM developers
WHERE salary > 40000 AND is_active = TRUE;


-- OR WITH PARENTHESES

SELECT *
FROM developers
WHERE (job_title = 'Backend Developer'
       OR job_title = 'AI Engineer')
AND salary > 40000;


-- NOT

SELECT *
FROM developers
WHERE NOT job_title = 'Junior Developer';


-- IN

SELECT *
FROM developers
WHERE team_id IN (1, 2, 3);


-- BETWEEN

SELECT *
FROM developers
WHERE salary BETWEEN 40000 AND 80000;


-- TODO 2.2: PATTERN MATCHING & NULLS

-- ILIKE

SELECT *
FROM developers
WHERE developer_name ILIKE '%rah%';


-- IS NULL

SELECT *
FROM developers
WHERE bonus_pct IS NULL;


-- IS NOT NULL

SELECT *
FROM developers
WHERE bonus_pct IS NOT NULL;


-- TODO 2.3: AGGREGATE FUNCTIONS

SELECT
    COUNT(*) AS total_developers,
    COUNT(bonus_pct) AS developers_with_bonus,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM developers;


-- TODO 2.4: GROUP BY & HAVING

SELECT
    team_id,
    COUNT(*) AS total_developers,
    ROUND(AVG(salary), 2) AS average_salary
FROM developers
WHERE is_active = TRUE
GROUP BY team_id
HAVING COUNT(*) >= 1;


-- TODO 2.5: MULTI-COLUMN SORTING & NULLS LAST

SELECT
    developer_name,
    salary,
    bonus_pct
FROM developers
ORDER BY
    salary DESC,
    bonus_pct DESC NULLS LAST;


-- TODO 2.6: TOP-N & PAGINATION

-- TOP 3 DEVELOPERS

SELECT *
FROM developers
ORDER BY salary DESC
LIMIT 3;


-- PAGE 2 (2 ROWS PER PAGE)

SELECT *
FROM developers
ORDER BY developer_id
LIMIT 2 OFFSET 2;


-- ============================================================================
-- PART 3: JOINS, SELF JOINS & SUBQUERIES
-- ============================================================================

-- TODO 3.1: INNER JOIN

SELECT
    d.developer_name,
    t.team_name
FROM developers d
INNER JOIN teams t
ON d.team_id = t.team_id;


-- TODO 3.2 (A): LEFT JOIN + COALESCE

SELECT
    t.task_id,
    t.task_title,
    COALESCE(d.developer_name, 'Unassigned') AS assigned_developer
FROM tasks t
LEFT JOIN developers d
ON t.developer_id = d.developer_id;


-- TODO 3.2 (B): ANTI-JOIN

SELECT
    d.developer_id,
    d.developer_name
FROM developers d
LEFT JOIN tasks t
ON d.developer_id = t.developer_id
WHERE t.task_id IS NULL;


-- TODO 3.3: RIGHT JOIN

SELECT
    d.developer_name,
    t.task_title,
    t.status
FROM developers d
RIGHT JOIN tasks t
ON d.developer_id = t.developer_id;


-- TODO 3.4: FULL OUTER JOIN

SELECT
    p.project_name,
    t.task_title
FROM projects p
FULL OUTER JOIN tasks t
ON p.project_id = t.project_id;


-- TODO 3.5 (A): SELF JOIN - PERSON WITH MANAGER

SELECT
    d.developer_name AS developer,
    m.developer_name AS manager
FROM developers d
LEFT JOIN developers m
ON d.manager_id = m.developer_id;


-- TODO 3.5 (B): COUNT DIRECT REPORTS

SELECT
    m.developer_id,
    m.developer_name AS manager,
    COUNT(d.developer_id) AS total_direct_reports
FROM developers m
LEFT JOIN developers d
ON m.developer_id = d.manager_id
GROUP BY m.developer_id, m.developer_name
ORDER BY total_direct_reports DESC;


-- TODO 3.6: SCALAR SUBQUERY

-- DEVELOPERS EARNING ABOVE AVERAGE SALARY

SELECT
    developer_name,
    salary
FROM developers
WHERE salary > (
    SELECT AVG(salary)
    FROM developers
);


-- TODO 3.7 (A): NOT IN WITH NULL SAFETY

-- DEVELOPERS WHO HAVE NO ASSIGNED TASKS

SELECT *
FROM developers
WHERE developer_id NOT IN (
    SELECT developer_id
    FROM tasks
    WHERE developer_id IS NOT NULL
);


-- TODO 3.7 (B): EXISTS

-- DEVELOPERS WHO HAVE AT LEAST ONE TASK

SELECT
    d.developer_id,
    d.developer_name
FROM developers d
WHERE EXISTS (
    SELECT 1
    FROM tasks t
    WHERE t.developer_id = d.developer_id
);


-- TODO 3.8 (A): DERIVED TABLE + LEFT JOIN

SELECT
    p.project_id,
    p.project_name,
    COALESCE(task_summary.total_tasks, 0) AS total_tasks,
    COALESCE(task_summary.completed_tasks, 0) AS completed_tasks
FROM projects p
LEFT JOIN (
    SELECT
        project_id,
        COUNT(*) AS total_tasks,
        COUNT(*) FILTER (WHERE status = 'completed')
            AS completed_tasks
    FROM tasks
    GROUP BY project_id
) AS task_summary
ON p.project_id = task_summary.project_id;


-- TODO 3.8 (B): MULTI-TABLE JOIN

SELECT
    tm.team_name,
    p.project_name,
    t.task_title,
    d.developer_name,
    t.status,
    t.priority
FROM teams tm
INNER JOIN projects p
ON tm.team_id = p.team_id
INNER JOIN tasks t
ON p.project_id = t.project_id
LEFT JOIN developers d
ON t.developer_id = d.developer_id
ORDER BY tm.team_name, p.project_name, t.task_id;


-- ============================================================================
-- END OF FINAL MINI-PROJECT
-- ============================================================================
