
-- Employee Management System SQL Script

CREATE DATABASE IF NOT EXISTS employee_mgmt;
USE employee_mgmt;

-- TABLES
CREATE TABLE department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100),
    email VARCHAR(100),
    dept_id INT,
    join_date DATE,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

CREATE TABLE salary (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    base_salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

CREATE TABLE attendance (
    att_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    att_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

-- SAMPLE DATA
INSERT INTO department(dept_name) VALUES ('HR'), ('IT'), ('Finance');

INSERT INTO employee(emp_name, email, dept_id, join_date) VALUES
('Durga Prasad', 'durga@example.com', 1, '2024-01-01'),
('Ravi Kumar', 'ravi@example.com', 2, '2024-02-12'),
('Anjali Sharma', 'anjali@example.com', 3, '2024-03-15');

INSERT INTO salary(emp_id, base_salary, bonus) VALUES
(1, 35000, 5000),
(2, 45000, 7000),
(3, 55000, 9000);

-- VIEW
CREATE VIEW employee_salary_view AS
SELECT e.emp_id, e.emp_name, d.dept_name, s.base_salary, s.bonus, 
(s.base_salary + s.bonus) AS total_salary
FROM employee e
JOIN department d ON e.dept_id = d.dept_id
JOIN salary s ON e.emp_id = s.emp_id;

-- STORED PROCEDURE
DELIMITER //
CREATE PROCEDURE GetEmployeeSalary(IN emp INT)
BEGIN
    SELECT * FROM employee_salary_view WHERE emp_id = emp;
END //
DELIMITER ;

-- INDEX
CREATE INDEX idx_emp_dept ON employee(dept_id);

-- QUERY SAMPLE
SELECT emp_name, dept_name FROM employee 
JOIN department USING(dept_id);
