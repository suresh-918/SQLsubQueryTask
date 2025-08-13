use Task4;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

# inserting values into departments
INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'HR', 'New York'),
(2, 'IT', 'San Francisco'),
(3, 'Finance', 'Chicago'),
(4, 'Marketing', 'New York'),
(5, 'Operations', 'Chicago');

select * from departments;

#table2 -> employees

CREATE TABLE employee_s (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO employee_s (employee_id, name, department_id, salary, hire_date) VALUES
(101, 'Alice', 1, 60000, '2020-05-15'),
(102, 'Bob', 2, 85000, '2018-03-20'),
(103, 'Charlie', 2, 90000, '2019-07-12'),
(104, 'David', 3, 75000, '2021-02-10'),
(105, 'Eva', 3, 80000, '2017-11-05'),
(106, 'Frank', 4, 55000, '2020-12-01'),
(107, 'Grace', 5, 70000, '2019-09-25'),
(108, 'Hannah', 1, 65000, '2021-06-15'),
(109, 'Ian', 2, 95000, '2016-01-08'),
(110, 'Judy', 4, 58000, '2018-08-19');

select * from employee_s;

#subQueries
#Single row subquery(=,>,<)
SELECT name, salary
FROM employee_s
WHERE salary = (
    SELECT MAX(salary) FROM employee_s
);

SELECT name, department, salary
FROM employee_s e
WHERE salary > (
    SELECT AVG(salary)
    FROM employee_s
    WHERE department = e.department
);

#multi row SubQuery
SELECT name
FROM employee_s
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location = 'New York'
);


SELECT department_id, department_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employee_s
    WHERE department_id = d.department_id
);

