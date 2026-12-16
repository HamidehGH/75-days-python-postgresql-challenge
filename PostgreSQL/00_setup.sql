-- Part 1: Setup (DDL & Data Insertion)
-- 1. Create Tables

CREATE TABLE tenants (
    tenant_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    tenant_id INT REFERENCES tenants(tenant_id),
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    role VARCHAR(50), -- 'Admin', 'Manager', 'Contributor'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE subscriptions (
    sub_id SERIAL PRIMARY KEY,
    tenant_id INT REFERENCES tenants(tenant_id),
    plan_name VARCHAR(50), -- 'Basic', 'Pro', 'Enterprise'
    price DECIMAL(10, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) -- 'Active', 'Cancelled', 'Expired'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    tenant_id INT REFERENCES tenants(tenant_id),
    name VARCHAR(100),
    budget DECIMAL(12, 2),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(200),
    status VARCHAR(50), -- 'Pending', 'In Progress', 'Completed'
    due_date DATE,
    completed_at TIMESTAMP
);

-- Storing flexible data (e.g., metadata, browser info, clicks)
CREATE TABLE activity_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    action VARCHAR(50), -- 'Login', 'CreateTask', 'ExportReport'
    details JSONB, -- Postgres specific feature
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Insert Mock Data

INSERT INTO tenants (name) VALUES 
('Acme Corp'), ('Stark Ind'), ('Wayne Ent'), ('Cyberdyne');

INSERT INTO subscriptions (tenant_id, plan_name, price, start_date, end_date, status) VALUES 
(1, 'Enterprise', 999.00, '2023-01-01', '2024-01-01', 'Active'),
(2, 'Pro', 299.00, '2023-06-15', '2024-06-15', 'Active'),
(3, 'Basic', 99.00, '2022-01-01', '2023-01-01', 'Expired'),
(4, 'Pro', 299.00, '2023-11-01', '2023-12-01', 'Cancelled');

INSERT INTO users (tenant_id, full_name, email, role, created_at) VALUES 
(1, 'Alice Smith', 'alice@acme.com', 'Admin', '2023-01-02'),
(1, 'Bob Jones', 'bob@acme.com', 'Contributor', '2023-01-05'),
(2, 'Tony S', 'tony@stark.com', 'Admin', '2023-06-16'),
(2, 'Pepper P', 'pepper@stark.com', 'Manager', '2023-06-17'),
(3, 'Bruce W', 'bruce@wayne.com', 'Admin', '2022-01-02');

INSERT INTO projects (tenant_id, name, budget, is_archived) VALUES 
(1, 'Website Redesign', 50000.00, FALSE),
(1, 'Q4 Marketing', 15000.00, TRUE),
(2, 'Mark 50 Suit', 1000000.00, FALSE),
(3, 'Cave Renovation', 5000.00, FALSE);

INSERT INTO tasks (project_id, assigned_to, title, status, due_date, completed_at) VALUES 
(1, 2, 'Design Homepage', 'Completed', '2023-02-01', '2023-01-30 10:00:00'),
(1, 2, 'Fix CSS Bugs', 'In Progress', '2023-12-31', NULL),
(2, 1, 'Ad Spend Review', 'Pending', '2023-11-15', NULL),
(3, 3, 'Upgrade Thrusters', 'Completed', '2023-08-01', '2023-08-02 14:00:00');

INSERT INTO activity_logs (user_id, action, details, timestamp) VALUES 
(1, 'Login', '{"ip": "192.168.1.1", "device": "MacBook"}', '2023-10-01 09:00:00'),
(2, 'CreateTask', '{"task_id": 1, "priority": "High"}', '2023-10-01 09:15:00'),
(3, 'Login', '{"ip": "10.0.0.1", "device": "Windows"}', '2023-10-02 08:30:00'),
(1, 'ExportReport', '{"format": "PDF", "rows": 100}', '2023-10-03 12:00:00'),
(2, 'Login', '{"ip": "192.168.1.1", "device": "iPhone"}', '2023-10-04 09:00:00');
