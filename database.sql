

SELECT current_database();


-- ====================================================================

-- Tables: departments, employees, projects, tasks 

-- =====================================================================

DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- ----------------------------------------------------------------------------
-- Table 1: departments
-- Note: Department 6 ('AI Research') intentionally has 0 employees & 0 projects to demonstrate RIGHT JOIN and FULL OUTER JOIN in Class 24.
-- --------------------------------------------------------------------


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR (80) NOT NULL UNIQUE,
    location VARCHAR (60) NOT NULL,
    budget NUMERIC (12,2) NOT NULL CHECK (budget >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO departments (department_id, department_name, location, budget, created_at) VALUES
    (1, 'Platform Engineering', 'Dhaka',     450000.00, '2022-01-10 09:00:00'),
    (2, 'Backend Systems',      'Dhaka',     380000.00, '2022-02-15 09:30:00'),
    (3, 'Frontend & Mobile',    'Remote',    310000.00, '2022-03-01 10:00:00'),
    (4, 'DevOps & Cloud',       'Singapore', 420000.00, '2022-04-20 08:45:00'),
    (5, 'QA & Automation',      'Dhaka',     190000.00, '2022-06-05 11:00:00'),
    (6, 'AI Research',          'Remote',    500000.00, '2024-01-15 09:00:00');


SELECT * FROM departments;

-- ----------------------------------------------------------------------------
-- Table 2: employees
-- Note:
--   - employee_id 1 (CTO) has manager_id IS NULL (top of hierarchy).
--   - employee_id 14 (Contractor) has department_id IS NULL (unassigned dept).
--   - Several employees have bonus_pct IS NULL for NULL-handling practice.
--   - employee_id 15 has is_active = FALSE.
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50) NOT NULL,
    last_name     VARCHAR(50) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    role          VARCHAR(60) NOT NULL,
    department_id INT REFERENCES departments(department_id) ON DELETE SET NULL,
    manager_id    INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    salary        NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    bonus_pct     NUMERIC(4, 2),
    hire_date     DATE NOT NULL,
    is_active     BOOLEAN NOT NULL DEFAULT TRUE
);


SELECT * FROM employees;


INSERT INTO employees (employee_id, first_name, last_name, email, role, department_id, manager_id, salary, bonus_pct, hire_date, is_active) VALUES
    (1,  'Tariq',   'Rahman',   'tariq.rahman@techcorp.dev',   'CTO',                    1, NULL, 185000.00, 20.00, '2022-01-10', TRUE),
    (2,  'Nadia',   'Karim',    'nadia.karim@techcorp.dev',    'Engineering Manager',    2, 1,    135000.00, 15.00, '2022-02-20', TRUE),
    (3,  'Rafi',    'Ahmed',    'rafi.ahmed@techcorp.dev',     'Frontend Lead',          3, 1,    120000.00, 12.50, '2022-03-15', TRUE),
    (4,  'Sadia',   'Islam',    'sadia.islam@techcorp.dev',    'DevOps Lead',            4, 1,    130000.00, 15.00, '2022-05-01', TRUE),
    (5,  'Arif',    'Hossain',  'arif.hossain@techcorp.dev',   'Senior Backend Dev',     2, 2,    105000.00, 10.00, '2022-07-11', TRUE),
    (6,  'Meher',   'Sultana',  'meher.sultana@techcorp.dev',  'Backend Developer',      2, 2,     82000.00, NULL,  '2023-01-18', TRUE),
    (7,  'Zayed',   'Chowdhury','zayed.c@techcorp.dev',        'Junior Backend Dev',     2, 5,     58000.00, NULL,  '2024-02-05', TRUE),
    (8,  'Farhana', 'Akter',    'farhana.akter@techcorp.dev',  'Senior Frontend Dev',    3, 3,     98000.00, 10.00, '2022-09-12', TRUE),
    (9,  'Imran',   'Kabir',    'imran.kabir@techcorp.dev',    'Mobile Developer',       3, 3,     84000.00,  8.00, '2023-04-22', TRUE),
    (10, 'Tanvir',  'Hasan',    'tanvir.hasan@techcorp.dev',   'Cloud Architect',        4, 4,    118000.00, 12.00, '2022-11-03', TRUE),
    (11, 'Nusrat',  'Jahan',    'nusrat.jahan@techcorp.dev',   'Site Reliability Eng',   4, 4,     94000.00, NULL,  '2023-06-19', TRUE),
    (12, 'Kamrul',  'Alam',     'kamrul.alam@techcorp.dev',    'QA Lead',                5, 1,     89000.00,  8.50, '2022-08-01', TRUE),
    (13, 'Lamia',   'Noor',     'lamia.noor@techcorp.dev',     'SDET Engineer',          5, 12,    72000.00, NULL,  '2023-09-10', TRUE),
    (14, 'Sami',    'Mahmud',   'sami.mahmud@techcorp.dev',    'Security Contractor',    NULL, 1,  95000.00, NULL,  '2024-03-01', TRUE),
    (15, 'Rashed',  'Uddin',    'rashed.uddin@techcorp.dev',   'Junior QA Tester',       5, 12,    48000.00, NULL,  '2023-03-14', FALSE);

    SELECT * FROM employees;


-- ----------------------------------------------------------------------------
-- Table 3: projects
-- Note: project_id 8 has department_id IS NULL and lead_id IS NULL.
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id    INT PRIMARY KEY,
    project_name  VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id) ON DELETE SET NULL,
    lead_id       INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    start_date    DATE NOT NULL,
    deadline      DATE NOT NULL,
    budget        NUMERIC(12, 2) NOT NULL CHECK (budget >= 0),
    status        VARCHAR(20) NOT NULL CHECK (status IN ('Active', 'Completed', 'Planned', 'On Hold'))
);

SELECT * FROM projects;

INSERT INTO projects (project_id, project_name, department_id, lead_id, start_date, deadline, budget, status) VALUES
    (1, 'Auth Microservice v2',    2, 2,    '2024-01-15', '2024-06-30', 120000.00, 'Completed'),
    (2, 'Payment Gateway API',     2, 5,    '2024-03-01', '2024-11-30', 160000.00, 'Active'),
    (3, 'Customer Web Portal',     3, 3,    '2024-02-10', '2024-09-15',  95000.00, 'Completed'),
    (4, 'iOS & Android App v3',    3, 8,    '2024-05-01', '2025-01-31', 140000.00, 'Active'),
    (5, 'Kubernetes Migration',    4, 4,    '2024-01-20', '2024-10-31', 180000.00, 'Active'),
    (6, 'E2E Test Suite Overhaul', 5, 12,   '2024-04-01', '2024-08-30',  60000.00, 'Completed'),
    (7, 'Zero-Downtime CI/CD',     4, 10,   '2024-07-01', '2025-03-15', 110000.00, 'Planned'),
    (8, 'Legacy Data Archival',    NULL, NULL, '2024-08-01', '2025-02-28', 45000.00, 'On Hold');


SELECT * FROM projects;

-- ----------------------------------------------------------------------------
-- Table 4: tasks
-- Note: Some tasks have assigned_to IS NULL (unassigned backlog) and
--       actual_hours IS NULL (not yet completed/logged).
-- ----------------------------------------------------------------------------
CREATE TABLE tasks (
    task_id         INT PRIMARY KEY,
    project_id      INT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to     INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    title           VARCHAR(120) NOT NULL,
    priority        VARCHAR(15) NOT NULL CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    status          VARCHAR(20) NOT NULL CHECK (status IN ('Todo', 'In Progress', 'In Review', 'Done')),
    estimated_hours NUMERIC(5, 2) NOT NULL CHECK (estimated_hours > 0),
    actual_hours    NUMERIC(5, 2),
    due_date        DATE NOT NULL
);

SELECT * FROM tasks;

INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, status, estimated_hours, actual_hours, due_date) VALUES
    (1,  1, 5,    'Design JWT token rotation',          'Critical', 'Done',        16.00, 18.50, '2024-02-15'),
    (2,  1, 6,    'Implement OAuth2 PKCE flow',         'High',     'Done',        24.00, 22.00, '2024-03-10'),
    (3,  1, 7,    'Write unit tests for auth guards',   'Medium',   'Done',        12.00, 14.00, '2024-04-01'),
    (4,  1, 13,   'Load test login endpoints',          'High',     'Done',        10.00,  9.50, '2024-05-15'),
    (5,  2, 5,    'Integrate Stripe webhook handler',   'Critical', 'Done',        20.00, 25.00, '2024-04-20'),
    (6,  2, 6,    'Build idempotency key middleware',   'High',     'In Review',   16.00, 15.00, '2024-06-15'),
    (7,  2, 7,    'Add refund reconciliation job',      'Medium',   'In Progress', 14.00,  6.00, '2024-08-01'),
    (8,  2, NULL, 'Document PCI-DSS audit logs',        'Low',      'Todo',         8.00, NULL,  '2024-10-15'),
    (9,  3, 8,    'Build React dashboard shell',        'High',     'Done',        30.00, 28.00, '2024-03-25'),
    (10, 3, 9,    'Implement responsive checkout UI',   'High',     'Done',        22.00, 26.00, '2024-05-10'),
    (11, 3, 13,   'Cross-browser Playwright suite',     'Medium',   'Done',        18.00, 17.50, '2024-07-01'),
    (12, 4, 8,    'Setup React Native navigation',      'High',     'Done',        16.00, 15.00, '2024-06-10'),
    (13, 4, 9,    'Push notifications via FCM',         'High',     'In Progress', 20.00, 11.00, '2024-09-20'),
    (14, 4, 9,    'Offline SQLite sync cache',          'Critical', 'In Review',   28.00, 30.00, '2024-10-30'),
    (15, 4, NULL, 'App Store & Play Store screenshots', 'Low',      'Todo',         6.00, NULL,  '2024-12-15'),
    (16, 5, 10,   'Provision EKS production cluster',   'Critical', 'Done',        32.00, 36.00, '2024-03-15'),
    (17, 5, 11,   'Configure Prometheus & Grafana',     'High',     'Done',        18.00, 16.50, '2024-05-20'),
    (18, 5, 11,   'Setup horizontal pod autoscaling',   'High',     'In Progress', 14.00,  8.00, '2024-08-25'),
    (19, 5, 14,   'Audit IAM & network policies',       'Critical', 'In Review',   12.00, 11.00, '2024-09-10'),
    (20, 6, 12,   'Define regression test matrix',      'High',     'Done',        12.00, 10.00, '2024-05-01'),
    (21, 6, 13,   'Automate API contract tests',        'Medium',   'Done',        20.00, 21.00, '2024-07-15'),
    (22, 7, 10,   'Design blue-green deploy pipeline',  'High',     'Todo',        24.00, NULL,  '2024-11-15'),
    (23, 7, 11,   'Automate DB schema rollback check',  'Medium',   'Todo',        16.00, NULL,  '2024-12-20'),
    (24, 8, NULL, 'Inventory legacy Postgres 11 tables','Medium',   'Todo',        10.00, NULL,  '2024-11-01'),
    (25, 8, NULL, 'Estimate cold storage archive cost', 'Low',      'Todo',         5.00, NULL,  '2024-12-01');

    SELECT * FROM tasks;