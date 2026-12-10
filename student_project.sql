

-- ============================================================================
-- MINI-PROJECT: POSTGRESQL
-- ============================================================================
-- Instructions for Students:
--   1. Create a new database in pgAdmin 4 (e.g., `swe_project`) and open this
--      file in Query Tool (or VS Code SQLTools).
--   2. Write ALL your SQL below each `-- TODO:` prompt. Do NOT use CSV files.
--   3. Highlight one block/query at a time and press F5 (pgAdmin) to test it.
--   4. Make sure the entire file runs cleanly from top to bottom before submit.
--
-- Choose ONE domain for your project:
--   Option A (SWE):        teams, developers (manager_id), projects, tasks
--   Option B (University): departments, instructors (advisor_id), courses, enrollments
--   Option C (E-Commerce): categories, employees (manager_id), products, orders
-- ============================================================================


-- ============================================================================
-- PART 1: DATABASE SETUP, DDL & BASIC CRUD (CLASS 22 — 30 Points)
-- ============================================================================

-- TODO 1.1: Clean reset (drop your 4+ tables with CASCADE if they already exist)
-- Example: DROP TABLE IF EXISTS tasks, projects, developers, teams CASCADE;

DROP TABLE IF EXISTS tasks, projects, developers, teams CASCADE;

-- TODO 1.2: Create at least 4 related tables (`CREATE TABLE`)
-- Requirements:
--   - Use PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, and CHECK constraints
--   - Use at least 5 PostgreSQL data types:
--     INT / GENERATED ALWAYS AS IDENTITY, VARCHAR/TEXT, NUMERIC(p,s), BOOLEAN, DATE/TIMESTAMP
--   - Include a self-referencing FK (e.g., manager_id REFERENCES employees(employee_id))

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




-- TODO 1.3: Modify a table (`ALTER TABLE`)
--   - ADD COLUMN (at least 1 new column)

ALTER TABLE teams
ADD COLUMN description TEXT;

--   - ALTER COLUMN (change type or set default)

ALTER TABLE teams
ALTER COLUMN status SET DEFAULT 'active';

--   - DROP COLUMN (remove a temporary/unused column)

ALTER TABLE teams
DROP COLUMN temporary_note;

-- TODO 1.4: Insert sample data using pure SQL (`INSERT INTO ... VALUES ...`)
-- Requirements (NO CSVs):
--   - At least 5 rows in parent tables and 15+ rows in child/task tables
--   - Mandatory Edge Cases (needed for Parts 2 & 3):
--       [ ] 1+ top-level person with manager_id IS NULL
--       [ ] 1+ row with a NULL foreign key (e.g., unassigned person or task)
--       [ ] 1+ parent row with ZERO child rows (e.g., empty team/department)
--       [ ] Several rows with NULL in an optional column (e.g., bonus_pct)



-- TODO 1.5: Basic CRUD & Transaction Safety
--   - Write a SELECT query to preview your tables
--   - Write an INSERT ... RETURNING * statement
--   - Write an UPDATE ... WHERE ... RETURNING * statement
--   - Write a DELETE ... WHERE ... RETURNING * statement
--   - Write a BEGIN; ... ROLLBACK; block demonstrating a safe undo of DELETE/UPDATE



-- ============================================================================
-- PART 2: FILTERING, AGGREGATIONS & SORTING (CLASS 23 — 30 Points)
-- ============================================================================

-- TODO 2.1: WHERE & Logical Operators
-- Filter rows using AND, OR (with parentheses), NOT, IN, and BETWEEN.



-- TODO 2.2: Pattern Matching & NULLs
-- Use PostgreSQL ILIKE for case-insensitive search and IS NULL / IS NOT NULL.



-- TODO 2.3: Aggregate Functions
-- Use COUNT(*), COUNT(column) (showing NULLs skipped), SUM, ROUND(AVG(...), 2), MIN, MAX.



-- TODO 2.4: GROUP BY & HAVING
-- Group records and filter groups with HAVING (include both WHERE and HAVING).



-- TODO 2.5: Multi-Column Sorting & NULLS LAST
-- Sort by at least 2 columns (ASC / DESC) and use NULLS LAST.



-- TODO 2.6: Top-N & Pagination
-- Return a Top-3 list using ORDER BY + LIMIT, and a Page-2 query using LIMIT + OFFSET.



-- ============================================================================
-- PART 3: JOINS, SELF JOINS & SUBQUERIES (CLASS 24 — 35 Points)
-- ============================================================================

-- TODO 3.1: INNER JOIN
-- Join two tables to show only matching records.



-- TODO 3.2: LEFT JOIN + Anti-Join
-- (a) List all left-table rows with COALESCE(..., 'Unassigned') for missing matches.
-- (b) Write an anti-join (LEFT JOIN ... WHERE right.id IS NULL) for unmatched rows.



-- TODO 3.3: RIGHT JOIN
-- Show all right-table rows, including at least one with NULL on the left.



-- TODO 3.4: FULL OUTER JOIN
-- Show BOTH unmatched left rows AND unmatched right rows in one result.



-- TODO 3.5: SELF JOIN (Hierarchy + Direct Reports)
-- (a) Show every person alongside their manager/mentor (use LEFT JOIN to keep root).
-- (b) Count direct reports per manager using SELF JOIN + GROUP BY.



-- TODO 3.6: Scalar Subquery
-- Find rows above/below average using (SELECT AVG(...) FROM ...) in WHERE or SELECT.



-- TODO 3.7: IN / NOT IN & EXISTS / NOT EXISTS
-- (a) Write a NOT IN query with a `WHERE ... IS NOT NULL` safety filter.
-- (b) Write an EXISTS or NOT EXISTS query to check related rows safely.



-- TODO 3.8: Derived Table (FROM Subquery) & Multi-Table Join
-- (a) Pre-aggregate a summary in a FROM (...) subquery and LEFT JOIN it to a parent table.
-- (b) Write a 3-table or 4-table JOIN combining your full workflow.



