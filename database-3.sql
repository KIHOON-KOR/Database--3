CREATE TABLE employees (
    employee_id INT auto_increment primary key,
    name VARCHAR(100),
    position VARCHAR(100),
    salary DECIMAL(10,2)
    );

insert into employees (name,position,salary) values
('혜린','PM',90000),
('은우','Frontend',80000),
('가을','Backend',92000),
('지수','Frontend',78000),
('민혁','Frontend',96000),
('하온','Backend',130000);

SELECT name, salary FROM employees;

select name, salary from employees where position="Frontend" and salary<=90000;

SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET salary = salary * 1.1
WHERE position = 'PM';

UPDATE employees
SET salary = salary * 1.05
WHERE position = 'Backend';

DELETE FROM employees
WHERE name="민혁";

SELECT position ,AVG(salary) AS avg_salary
FROM employees
GROUP BY position;

drop table employees;






