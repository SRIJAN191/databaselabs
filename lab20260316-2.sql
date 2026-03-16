USE BankDB;

-- Create accounts table
CREATE TABLE IF NOT EXISTS accounts(
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(255),
    balance DECIMAL(15,2) DEFAULT 0.00
);

-- Insert initial account data
INSERT INTO accounts VALUES
(1,'Ram',50000),
(2,'Srijan',30000),
(3,'Mohan',20000);

-- Transaction: Transfer Rs 5000 from Ram to Srijan
START TRANSACTION;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 5000
WHERE account_id = 2;

COMMIT;

SELECT * FROM accounts;

-- Transaction demonstrating ROLLBACK
START TRANSACTION;

UPDATE accounts
SET balance = balance - 10000
WHERE account_id = 2;

UPDATE accounts
SET balance = balance + 10000
WHERE account_id = 3;

ROLLBACK;

SELECT * FROM accounts;

-- Transaction demonstrating SAVEPOINT
START TRANSACTION;

UPDATE accounts
SET balance = balance - 2000
WHERE account_id = 1;

SAVEPOINT sp1;

UPDATE accounts
SET balance = balance + 2000
WHERE account_id = 2;

SAVEPOINT sp2;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 3;

ROLLBACK TO sp2;

COMMIT;

SELECT * FROM accounts;

-- Create employees table
CREATE TABLE IF NOT EXISTS employees(
    emp_id INT PRIMARY KEY,
    name VARCHAR(255),
    salary DECIMAL(10,2)
);

-- Insert employee data
INSERT INTO employees VALUES
(1,'Ram',15000),
(2,'Srijan',25000),
(3,'Mohan',18000);

-- Create salary log table
CREATE TABLE salary_log(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger to prevent salary less than 10000
DELIMITER $$

CREATE TRIGGER check_salary
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary < 10000 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary must be at least 10000';
    END IF;
END $$

DELIMITER ;

-- Trigger to log salary updates
DELIMITER $$

CREATE TRIGGER log_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_log(emp_id, old_salary, new_salary)
    VALUES (OLD.emp_id, OLD.salary, NEW.salary);
END $$

DELIMITER ;

-- Stored Procedure to retrieve all employees
DELIMITER $$

CREATE PROCEDURE getEmployees()
BEGIN
    SELECT * FROM employees;
END $$

DELIMITER ;

-- Execute stored procedure
CALL getEmployees();

Delimiter $$
create procedure addEmployee(
IN p_id int,
IN p_name varchar(100),
IN p_salary decimal(10,2)
)
begin
insert into employees values(p_id,p_name,p_salary);
end $$
Delimiter ;
call addEmployee (1,'smaran' ,20000);