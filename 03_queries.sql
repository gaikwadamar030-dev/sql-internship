-- 1. All employees
SELECT * FROM employees;
-- 2. Filter and sort
SELECT employee_name,salary FROM employees WHERE salary >= 40000 ORDER BY salary DESC;
-- 3. INNER JOIN: only matching departments
SELECT e.employee_name,d.department_name FROM employees e INNER JOIN departments d ON e.department_id=d.department_id;
-- 4. LEFT JOIN: every employee including unassigned employees
SELECT e.employee_name,d.department_name FROM employees e LEFT JOIN departments d ON e.department_id=d.department_id;
-- 5. All departments, including those with no employees
SELECT d.department_name,COUNT(e.employee_id) AS employee_count FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name ORDER BY d.department_id;
-- 6. Average salary per department
SELECT department_id,AVG(salary) AS avg_salary FROM employees WHERE department_id IS NOT NULL GROUP BY department_id;
-- 7. HAVING
SELECT department_id,COUNT(*) AS employee_count FROM employees WHERE department_id IS NOT NULL GROUP BY department_id HAVING COUNT(*)>1;
-- 8. Subquery: salary above overall average
SELECT employee_name,salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);
-- 9. Second highest distinct salary
SELECT MAX(salary) AS second_highest_salary FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);
-- 10. Departments with no employees
SELECT d.department_name FROM departments d WHERE NOT EXISTS (SELECT 1 FROM employees e WHERE e.department_id=d.department_id);
-- 11. View
DROP VIEW IF EXISTS employee_department_view;
CREATE VIEW employee_department_view AS SELECT e.employee_id,e.employee_name,d.department_name FROM employees e LEFT JOIN departments d ON e.department_id=d.department_id;
SELECT * FROM employee_department_view;
