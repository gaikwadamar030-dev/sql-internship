DROP VIEW IF EXISTS employee_department_view;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name VARCHAR(80) NOT NULL,
    department_id INTEGER,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE INDEX idx_employee_department ON employees(department_id);
