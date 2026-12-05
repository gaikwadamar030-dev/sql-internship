START TRANSACTION;
INSERT INTO employees VALUES (106,'Demo Employee',4,32000);
SELECT * FROM employees WHERE employee_id=106;
UPDATE employees SET salary=34000 WHERE employee_id=106;
SELECT * FROM employees WHERE employee_id=106;
DELETE FROM employees WHERE employee_id=106;
ROLLBACK;
