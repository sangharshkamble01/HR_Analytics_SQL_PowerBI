CREATE TABLE DEPARTMENT(
DEPT_ID INT PRIMARY KEY auto_increment,
DEPT_NAME VARCHAR(50) NOT NULL,
LOCATION VARCHAR(50),
BUDGET DECIMAL(12,2),
HEAD_OF_DEPT VARCHAR(100)              #DEPT IS A PARENT TABLE
);                                       # A DEPT CAN EXIST WITHOUT 
                                         
                                         
						CREATE TABLE employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('MALE','FEMALE','OTHER') NOT NULL,
    dob DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    designation VARCHAR(50) NOT NULL,
    employment_status ENUM('ACTIVE','RESIGNED','ON LEAVE') DEFAULT 'ACTIVE',
    city VARCHAR(50),
    dept_id INT NOT NULL,
    manager_id INT,

    FOREIGN KEY (dept_id)
        REFERENCES department(dept_id),

    FOREIGN KEY (manager_id)
        REFERENCES employee(emp_id)
);				

desc employee;

CREATE TABLE project(
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    client_name VARCHAR(100) NOT NULL,
    budget DECIMAL(12,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    project_status ENUM('ONGOING','IN PROGRESS','COMPLETED') NOT NULL,
    CHECK (budget > 0)
);



INSERT INTO project
(project_name, client_name, budget, start_date, end_date, project_status)
VALUES
('ABC','Infosys',50000,'2025-01-01','2025-06-01','ONGOING');




CREATE TABLE employee_project(
    emp_id INT,
    project_id INT,
    assigned_date DATE NOT NULL,
    ROLE_IN_PROJECT ENUM(
'DEVELOPER',
'DATA ANALYST',
'TESTER',
'PROJECT MANAGER',
'BUSINESS ANALYST',
'HR EXECUTIVE',
'MARKETING EXECUTIVE',
'FINANCE ANALYST',
'SALES EXECUTIVE',
'OPERATIONS EXECUTIVE',
'CYBER SECURITY ANALYST'
    ) NOT NULL,
    hours_per_week INT NOT NULL,

    PRIMARY KEY (emp_id, project_id),

    FOREIGN KEY (emp_id)
        REFERENCES employee(emp_id),

    FOREIGN KEY (project_id)
        REFERENCES project(project_id),

    CHECK (hours_per_week BETWEEN 1 AND 40)
);

select count(*)
from department;	


INSERT INTO department
(dept_name, location, budget, head_of_dept)
VALUES
('IT','Pune',8500000.00,'Rahul Sharma'),
('Finance','Mumbai',6000000.00,'Priya Mehta'),
('Human Resources','Pune',3500000.00,'Neha Joshi'),
('Marketing','Bengaluru',5000000.00,'Arjun Patil'),
('Sales','Delhi',7000000.00,'Sneha Kapoor'),
('Operations','Hyderabad',4500000.00,'Amit Verma'),
('Customer Support','Chennai',3000000.00,'Pooja Nair'),
('Research & Development','Pune',9000000.00,'Vikram Deshmukh'),
('Cyber Security','Mumbai',6500000.00,'Anjali Kulkarni'),
('Business Intelligence','Pune',5500000.00,'Rohan Patil');	

select count(*) from employee;	


INSERT INTO employee
(first_name,last_name,gender,dob,email,phone,hire_date,salary,designation,employment_status,city,dept_id,manager_id)
VALUES

('Rahul','Sharma','MALE','1988-05-12','rahul.sharma@company.com','9876500001','2018-01-15',120000.00,'IT Manager','ACTIVE','Pune',1,NULL),

('Priya','Mehta','FEMALE','1990-08-20','priya.mehta@company.com','9876500002','2019-03-10',95000.00,'Finance Manager','ACTIVE','Mumbai',2,NULL),

('Neha','Joshi','FEMALE','1989-11-18','neha.joshi@company.com','9876500003','2020-06-01',80000.00,'HR Manager','ACTIVE','Pune',3,NULL),

('Arjun','Patil','MALE','1991-04-15','arjun.patil@company.com','9876500004','2019-09-20',90000.00,'Marketing Manager','ACTIVE','Bengaluru',4,NULL),

('Sneha','Kapoor','FEMALE','1987-07-09','sneha.kapoor@company.com','9876500005','2017-11-05',100000.00,'Sales Manager','ACTIVE','Delhi',5,NULL),

('Amit','Verma','MALE','1988-01-25','amit.verma@company.com','9876500006','2018-08-12',85000.00,'Operations Manager','ACTIVE','Hyderabad',6,NULL),

('Pooja','Nair','FEMALE','1992-03-30','pooja.nair@company.com','9876500007','2021-02-18',70000.00,'Support Manager','ACTIVE','Chennai',7,NULL),

('Vikram','Deshmukh','MALE','1986-09-14','vikram.deshmukh@company.com','9876500008','2016-05-23',130000.00,'R&D Manager','ACTIVE','Pune',8,NULL),

('Anjali','Kulkarni','FEMALE','1990-12-11','anjali.kulkarni@company.com','9876500009','2019-07-15',105000.00,'Cyber Security Manager','ACTIVE','Mumbai',9,NULL),

('Rohan','Patil','MALE','1989-06-28','rohan.patil@company.com','9876500010','2018-10-10',98000.00,'BI Manager','ACTIVE','Pune',10,NULL);

select count(*) from employee;


INSERT INTO employee
(first_name,last_name,gender,dob,email,phone,hire_date,salary,designation,employment_status,city,dept_id,manager_id)
VALUES

('Karan','Malhotra','MALE','1994-02-14','karan.malhotra@company.com','9876500011','2022-01-10',65000.00,'Software Engineer','ACTIVE','Pune',1,1),

('Meera','Iyer','FEMALE','1995-09-21','meera.iyer@company.com','9876500012','2022-03-15',62000.00,'Data Analyst','ACTIVE','Pune',10,10),

('Siddharth','Kulkarni','MALE','1993-07-12','siddharth.kulkarni@company.com','9876500013','2021-08-01',85000.00,'Senior Software Engineer','ACTIVE','Pune',1,1),

('Kavya','Patel','FEMALE','1996-11-05','kavya.patel@company.com','9876500014','2023-01-18',50000.00,'HR Executive','ACTIVE','Pune',3,3),

('Nikhil','Joshi','MALE','1992-06-17','nikhil.joshi@company.com','9876500015','2020-10-05',90000.00,'Finance Analyst','ACTIVE','Mumbai',2,2),

('Riya','Singh','FEMALE','1997-01-28','riya.singh@company.com','9876500016','2023-02-01',55000.00,'Marketing Executive','ACTIVE','Bengaluru',4,4),

('Aditya','Desai','MALE','1995-04-11','aditya.desai@company.com','9876500017','2022-06-20',70000.00,'Business Analyst','ACTIVE','Pune',10,10),

('Isha','Gupta','FEMALE','1994-12-09','isha.gupta@company.com','9876500018','2021-04-14',82000.00,'Cyber Security Analyst','ACTIVE','Mumbai',9,9),

('Manoj','Yadav','MALE','1993-08-25','manoj.yadav@company.com','9876500019','2020-09-10',78000.00,'Sales Executive','ACTIVE','Delhi',5,5),

('Aarti','Chavan','FEMALE','1996-05-30','aarti.chavan@company.com','9876500020','2023-03-01',58000.00,'Operations Executive','ACTIVE','Hyderabad',6,6);



INSERT INTO employee
(first_name,last_name,gender,dob,email,phone,hire_date,salary,designation,employment_status,city,dept_id,manager_id)
VALUES

('Akash','Pawar','MALE','1995-03-18','akash.pawar@company.com','9876500021','2022-04-12',68000.00,'Software Engineer','ACTIVE','Pune',1,1),

('Divya','Rao','FEMALE','1996-07-24','divya.rao@company.com','9876500022','2023-01-15',60000.00,'Data Analyst','ACTIVE','Pune',10,10),

('Ritesh','Jadhav','MALE','1994-01-10','ritesh.jadhav@company.com','9876500023','2021-07-20',72000.00,'Software Engineer','ACTIVE','Pune',1,13),

('Shruti','Kulkarni','FEMALE','1997-10-11','shruti.kulkarni@company.com','9876500024','2023-02-10',52000.00,'HR Executive','ACTIVE','Pune',3,3),

('Vishal','Patil','MALE','1993-12-05','vishal.patil@company.com','9876500025','2020-11-18',87000.00,'Finance Analyst','ACTIVE','Mumbai',2,2),

('Komal','Shinde','FEMALE','1996-08-09','komal.shinde@company.com','9876500026','2022-09-05',61000.00,'Marketing Executive','ACTIVE','Bengaluru',4,4),

('Rohit','More','MALE','1995-06-15','rohit.more@company.com','9876500027','2022-05-22',70000.00,'Business Analyst','ACTIVE','Pune',10,17),

('Snehal','Jagtap','FEMALE','1994-09-13','snehal.jagtap@company.com','9876500028','2021-08-25',83000.00,'Cyber Security Analyst','ACTIVE','Mumbai',9,9),

('Prashant','Kadam','MALE','1992-02-28','prashant.kadam@company.com','9876500029','2020-06-15',76000.00,'Sales Executive','ACTIVE','Delhi',5,5),

('Nikita','Sawant','FEMALE','1997-04-17','nikita.sawant@company.com','9876500030','2023-03-20',57000.00,'Operations Executive','ACTIVE','Hyderabad',6,6);




INSERT INTO employee
(first_name,last_name,gender,dob,email,phone,hire_date,salary,designation,employment_status,city,dept_id,manager_id)
VALUES

('Abhishek','Mishra','MALE','1994-05-19','abhishek.mishra@company.com','9876500031','2022-08-01',69000.00,'Software Engineer','ACTIVE','Pune',1,13),

('Pallavi','Deshpande','FEMALE','1995-01-08','pallavi.deshpande@company.com','9876500032','2022-10-12',64000.00,'Data Analyst','ACTIVE','Pune',10,17),

('Sagar','Patil','MALE','1993-07-26','sagar.patil@company.com','9876500033','2021-09-14',88000.00,'Senior Software Engineer','ACTIVE','Pune',1,1),

('Vaishnavi','Kulkarni','FEMALE','1996-11-30','vaishnavi.kulkarni@company.com','9876500034','2023-04-15',54000.00,'HR Executive','ACTIVE','Pune',3,3),

('Yash','Sharma','MALE','1994-03-17','yash.sharma@company.com','9876500035','2021-02-22',85000.00,'Finance Analyst','ACTIVE','Mumbai',2,2),

('Tanvi','Joshi','FEMALE','1997-06-11','tanvi.joshi@company.com','9876500036','2023-01-30',59000.00,'Marketing Executive','ACTIVE','Bengaluru',4,4),

('Harsh','Gupta','MALE','1995-10-21','harsh.gupta@company.com','9876500037','2022-07-18',71000.00,'Business Analyst','ACTIVE','Pune',10,17),

('Priti','Nikam','FEMALE','1994-12-03','priti.nikam@company.com','9876500038','2021-06-28',81000.00,'Cyber Security Analyst','ACTIVE','Mumbai',9,9),

('Deepak','Jain','MALE','1993-09-14','deepak.jain@company.com','9876500039','2020-08-16',77000.00,'Sales Executive','ACTIVE','Delhi',5,5),

('Monika','Patel','FEMALE','1996-02-25','monika.patel@company.com','9876500040','2023-05-01',56000.00,'Operations Executive','ACTIVE','Hyderabad',6,6);

INSERT INTO employee
(first_name,last_name,gender,dob,email,phone,hire_date,salary,designation,employment_status,city,dept_id,manager_id)
VALUES

('Om','Chaudhary','MALE','1995-08-18','om.chaudhary@company.com','9876500041','2022-09-12',68000.00,'Software Engineer','ACTIVE','Pune',1,33),

('Simran','Kaur','FEMALE','1996-03-27','simran.kaur@company.com','9876500042','2023-02-20',61000.00,'Data Analyst','ACTIVE','Pune',10,17),

('Ajay','Naik','MALE','1994-11-09','ajay.naik@company.com','9876500043','2021-10-15',74000.00,'Software Engineer','ACTIVE','Pune',1,33),

('Pallavi','Patil','FEMALE','1997-07-06','pallavi.patil@company.com','9876500044','2023-06-01',53000.00,'HR Executive','ACTIVE','Pune',3,3),

('Sumit','Agarwal','MALE','1993-04-23','sumit.agarwal@company.com','9876500045','2021-01-18',86000.00,'Finance Analyst','ACTIVE','Mumbai',2,2),

('Ankita','More','FEMALE','1996-09-15','ankita.more@company.com','9876500046','2022-11-07',60000.00,'Marketing Executive','ACTIVE','Bengaluru',4,4),

('Nitin','Shinde','MALE','1995-05-30','nitin.shinde@company.com','9876500047','2022-08-25',72000.00,'Business Analyst','ACTIVE','Pune',10,17),

('Bhagyashree','Pawar','FEMALE','1994-10-19','bhagyashree.pawar@company.com','9876500048','2021-07-12',82000.00,'Cyber Security Analyst','ACTIVE','Mumbai',9,9),

('Gaurav','Kulkarni','MALE','1993-01-16','gaurav.kulkarni@company.com','9876500049','2020-12-08',78000.00,'Sales Executive','ACTIVE','Delhi',5,5),

('Rutuja','Jadhav','FEMALE','1997-12-14','rutuja.jadhav@company.com','9876500050','2023-04-10',58000.00,'Operations Executive','ACTIVE','Hyderabad',6,6);
select count(*) from employee;


desc employee;


INSERT INTO project
(project_name, client_name, budget, start_date, end_date, project_status)
VALUES
('HR Analytics Dashboard','ABC Technologies',1200000.00,'2025-01-10','2025-06-30','ONGOING'),

('Payroll Automation','XYZ Finance',900000.00,'2025-02-01','2025-07-15','IN PROGRESS'),

('Customer Churn Analysis','TeleConnect',1500000.00,'2025-01-20','2025-08-30','ONGOING'),

('Sales Forecasting','RetailMart',1100000.00,'2025-03-01','2025-09-30','COMPLETED'),

('Inventory Optimization','LogiCore',1300000.00,'2025-02-15','2025-10-15','ONGOING'),

('CRM Modernization','Global CRM Ltd.',1800000.00,'2025-01-05','2025-12-20','IN PROGRESS'),

('Fraud Detection System','SecureBank',2500000.00,'2025-04-01','2025-11-30','ONGOING'),

('Employee Performance Dashboard','PeopleFirst',800000.00,'2025-03-10','2025-08-15','COMPLETED'),

('Supply Chain Analytics','FastMove Logistics',1700000.00,'2025-02-20','2025-12-01','ONGOING'),

('Recruitment Management System','TalentBridge',950000.00,'2025-05-01','2025-10-31','IN PROGRESS');

select count(*)  as total_prj from project;

INSERT INTO employee_project
(emp_id, project_id, assigned_date, role_in_project, hours_per_week)
VALUES

(1,1,'2025-01-10','PROJECT MANAGER',40),
(2,2,'2025-02-01','PROJECT MANAGER',40),
(3,3,'2025-01-20','PROJECT MANAGER',40),
(4,4,'2025-03-01','PROJECT MANAGER',40),
(5,5,'2025-02-15','PROJECT MANAGER',40),

(6,6,'2025-01-05','PROJECT MANAGER',40),
(7,7,'2025-04-01','PROJECT MANAGER',40),
(8,8,'2025-03-10','PROJECT MANAGER',40),
(9,9,'2025-02-20','PROJECT MANAGER',40),
(10,10,'2025-05-01','PROJECT MANAGER',40),

(11,1,'2025-01-12','DEVELOPER',40),
(12,10,'2025-05-03','DATA ANALYST',35),
(13,1,'2025-01-15','DEVELOPER',40),
(14,3,'2025-01-22','HR EXECUTIVE',35),
(15,2,'2025-02-03','FINANCE ANALYST',35),

(16,4,'2025-03-03','MARKETING EXECUTIVE',35),
(17,10,'2025-05-05','BUSINESS ANALYST',40),
(18,9,'2025-02-25','CYBER SECURITY ANALYST',35),
(19,5,'2025-02-18','SALES EXECUTIVE',35),
(20,6,'2025-01-08','OPERATIONS EXECUTIVE',35);


INSERT INTO employee_project
(emp_id, project_id, assigned_date, role_in_project, hours_per_week)
VALUES

(21,1,'2025-01-18','DEVELOPER',40),
(22,10,'2025-05-08','DATA ANALYST',35),
(23,1,'2025-01-20','DEVELOPER',40),
(24,3,'2025-01-28','HR EXECUTIVE',35),
(25,2,'2025-02-08','FINANCE ANALYST',35),

(26,4,'2025-03-08','MARKETING EXECUTIVE',35),
(27,10,'2025-05-10','BUSINESS ANALYST',40),
(28,9,'2025-03-01','CYBER SECURITY ANALYST',35),
(29,5,'2025-02-22','SALES EXECUTIVE',35),
(30,6,'2025-01-12','OPERATIONS EXECUTIVE',35),

(31,1,'2025-01-25','DEVELOPER',40),
(32,10,'2025-05-12','DATA ANALYST',35),
(33,1,'2025-01-28','DEVELOPER',40),
(34,3,'2025-02-02','HR EXECUTIVE',35),
(35,2,'2025-02-12','FINANCE ANALYST',35),

(36,4,'2025-03-12','MARKETING EXECUTIVE',35),
(37,10,'2025-05-15','BUSINESS ANALYST',40),
(38,9,'2025-03-05','CYBER SECURITY ANALYST',35),
(39,5,'2025-02-28','SALES EXECUTIVE',35),
(40,6,'2025-01-18','OPERATIONS EXECUTIVE',35);



INSERT INTO employee_project
(emp_id, project_id, assigned_date, role_in_project, hours_per_week)
VALUES

(41,1,'2025-02-01','DEVELOPER',40),
(42,10,'2025-05-18','DATA ANALYST',35),
(43,1,'2025-02-05','DEVELOPER',40),
(44,3,'2025-02-08','HR EXECUTIVE',35),
(45,2,'2025-02-15','FINANCE ANALYST',35),

(46,4,'2025-03-18','MARKETING EXECUTIVE',35),
(47,10,'2025-05-20','BUSINESS ANALYST',40),
(48,9,'2025-03-10','CYBER SECURITY ANALYST',35),
(49,5,'2025-03-05','SALES EXECUTIVE',35),
(50,6,'2025-01-22','OPERATIONS EXECUTIVE',35);
select count(*) from employee_project;



--------------------------------------------------------------------------------------------------------------------------------
                
                
#  COMPANY OVERVIEW			
            
            
            
#   Q1. -  How many employees does the company have?

SELECT COUNT(EMP_ID) AS EMPLOYEE_COUNT
FROM EMPLOYEE;


#   Q2.  -  How many departments are there in the company?

SELECT COUNT(*) AS DEPT_COUNT
FROM DEPARTMENT;


#  Q3. -  How many projects is the company currently managing?

SELECT COUNT(*) AS PROJECT_COUNT
FROM PROJECT;


#   Q4. - How many employees are currently active in the company?"

SELECT COUNT(*) AS ACTIVE_EMP_COUNT
FROM EMPLOYEE 
WHERE EMPLOYMENT_STATUS = 'ACTIVE';


#   Q5. - What is the average salary of all employees?

SELECT AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEE;


#  Q6.  - Who is the highest-paid employee in the company?

SELECT 
	EMP_ID,
	FIRST_NAME,
    LAST_NAME,
    SALARY 
    FROM EMPLOYEE 
    WHERE SALARY = (
    SELECT MAX(SALARY) FROM EMPLOYEE
    );
    
    


# Q7. - Who is the lowest-paid employee in the company?

SELECT
	EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    SALARY 
    FROM EMPLOYEE 
    WHERE SALARY = (
			SELECT MIN(SALARY) FROM EMPLOYEE
    );

-----------------------------------------------------------------------------------------------------


#   WORKFORCE AND ATTRITION



# Q8. - How many employees are working in each department?

SELECT 
		D.DEPT_ID,
        D.DEPT_NAME,
        COUNT(E.EMP_ID)
	FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
		ON E.DEPT_ID = D.DEPT_ID
	GROUP BY D.DEPT_ID, D.DEPT_NAME;

# Q9. - What is the average salary in each department?

select d.dept_name,
round(avg(e.salary),2) as avg_salary_of_depts
from department d 
join employee e 
on d.dept_id = e.dept_id 
group by d.dept_id, d.dept_name;


# Q10. - Which department has the highest total salary expense?

select d.dept_name,
round(sum(e.salary),2) as salary_expenses from department d 
join employee e 
on d.dept_id = e.dept_id 
group by d.dept_id, d.dept_name
order by salary_expenses desc
limit 1;


# Q11. - Which department has the highest average salary?

SELECT 
		D.DEPT_ID,
        D.DEPT_NAME,
        AVG(E.SALARY)AS AVG_SALARY
	FROM EMPLOYEE E JOIN
    DEPARTMENT D 
       ON D.DEPT_ID = E.DEPT_ID
       GROUP BY D.DEPT_ID , D.DEPT_NAME
       ORDER BY AVG_SALARY DESC 
       LIMIT 1;


# Q12. - Which department has the most employees?

SELECT 
		D.DEPT_ID,
        D.DEPT_NAME,
        COUNT(E.EMP_ID) AS EMP_COUNT
        FROM DEPARTMENT D 
        JOIN EMPLOYEE E 
        ON D.DEPT_ID = E.DEPT_ID
	GROUP BY D.DEPT_ID, D.DEPT_NAME
    ORDER BY EMP_COUNT DESC
    LIMIT 1;


        
        

# Q13. - List all employees who are assigned to more than one project.

SELECT 
		E.EMP_ID,
        E.FIRST_NAME,
        E.LAST_NAME,
        COUNT(EP.PROJECT_ID) AS PROJECT_COUNT
        FROM EMPLOYEE E 
        JOIN EMPLOYEE_PROJECT EP
          ON E.EMP_ID = EP.EMP_ID 
          GROUP BY E.EMP_ID, E.FIRST_NAME, E.LAST_NAME
          HAVING PROJECT_COUNT > 1;
          
          
# Q14. - Which project has the highest number of employees 
       #assigned to it?

SELECT 
		P.PROJECT_ID,
        P.PROJECT_NAME,
        COUNT(EP.EMP_ID) AS EMPLOYEE_COUNT
	FROM PROJECT P
    JOIN EMPLOYEE_PROJECT EP 
      ON P.PROJECT_ID = EP.PROJECT_ID
	GROUP BY P.PROJECT_ID , P.PROJECT_NAME
    ORDER BY EMPLOYEE_COUNT DESC 
    LIMIT 1;
    
    
        
# Q15. - List all departments whose average salary is greater than ₹80,000.

SELECT 
		D.DEPT_ID,
        D.DEPT_NAME,
        AVG(E.SALARY) AS AVG_SALARY
	FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
      ON E.DEPT_ID = D.DEPT_ID
	GROUP BY D.DEPT_ID , D.DEPT_NAME 
    HAVING AVG_SALARY > 80000;


# Q16. - Find the total budget allocated to departments that have
  # more than 5 employees.
  
 SELECT 
        D.DEPT_ID,
        D.DEPT_NAME,
        D.BUDGET,
        COUNT(E.EMP_ID) AS EMPLOYEE_COUNT 
	FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
      ON D.DEPT_ID = E.DEPT_ID
	GROUP BY D.DEPT_ID, D.DEPT_NAME
    HAVING EMPLOYEE_COUNT > 5;
     
  
  
        
  
  # Q17. - Find employees who are not assigned to any project.
  
 SELECT 
		E.EMP_ID,
        E.FIRST_NAME,
        E.LAST_NAME,
        COUNT(EP.PROJECT_ID) AS PROJECT_COUNT
	FROM EMPLOYEE E 
    LEFT JOIN EMPLOYEE_PROJECT EP
      ON E.EMP_ID = EP.EMP_ID 
	GROUP BY E.EMP_ID, E.FIRST_NAME, E.LAST_NAME
    HAVING PROJECT_COUNT = 0;
    
    
    
  
  
 
        
        
  
  
  # Q18. - Find all employees who are working on the project 
     # with the highest budget.
     
     SELECT 
			E.FIRST_NAME,
            E.LAST_NAME,
            P.PROJECT_NAME,
            P.BUDGET AS BUDGET
		FROM EMPLOYEE E JOIN EMPLOYEE_PROJECT EP 
          ON E.EMP_ID = EP.EMP_ID
          JOIN PROJECT P 
          ON EP.PROJECT_ID = P.PROJECT_ID 
          
		WHERE P.BUDGET = (
                      SELECT MAX(BUDGET) FROM PROJECT
        );
        
-----------------------------------------------------------------------------------
          
          # SALARY ANALYSIS - DEPARTMENTS
     
     
     # Q19. - Find the department that manages the highest 
        #  total project budget.
        
        
       WITH DEPARTMENT AS (
						SELECT 
                        
                        DISTINCT D.DEPT_ID,
                        D.DEPT_NAME,
                        P.PROJECT_ID, 
                        P.PROJECT_NAME,
                        P.BUDGET 
                        FROM DEPARTMENT D 
                        JOIN EMPLOYEE E 
                         ON E.DEPT_ID = D.DEPT_ID
						JOIN EMPLOYEE_PROJECT EP 
                         ON EP.EMP_ID = E.EMP_ID
						JOIN PROJECT P 
                         ON EP.PROJECT_ID = P.PROJECT_ID
       )
       
             SELECT 
                    DEPT_NAME,
                    SUM(BUDGET) AS TOTAL_BUDGET 
				FROM DEPARTMENT
				GROUP BY DEPT_ID, DEPT_NAME
                ORDER BY TOTAL_BUDGET DESC 
                LIMIT 1;
                    
        
        

  
  # Q20. - Show the departments whose total salary expense is 
    # greater than the company's average department salary expense
    select d.dept_name,
    sum(e.salary) as total_expenses
    from department d
    join employee e 
    on d.dept_id = e.dept_id 
    group  by d.dept_id,
    d.dept_name
    having sum(e.salary) >
    
   ( select avg(total_expenses)
    from 
  (
  select sum(salary) as total_expenses from employee 
  group by dept_id ) as dept_expenses);
  
        
        
	# Q21. - Find the department that has the second highest salary expense.
    
    with cte AS (
    select
    d.dept_id,
    d.dept_name,
    sum(e.salary) as salary_expenses,
    rank() over (
    order by sum(e.salary) desc
    ) as salary_rank
    from department d 
    join employee e 
    on d.dept_id = e.dept_id
    group by d.dept_id, d.dept_name
    )
    
    select dept_name,
    salary_rank,
    salary_expenses
    from cte 
    where salary_rank = 2;
    




# Q22. Show all employees who are tied for the highest salary in 
    # their department.
    
    with cte as (
    select e.emp_id,
    e.first_name,
    e.last_name,
    d.dept_id,
    d.dept_name,
    e.salary,
    rank() over (
    partition by d.dept_id
    order by e.salary desc
    ) as tiedup_salaries
    from employee e 
    join department d 
    on e.dept_id = d.dept_id 
    
    )
    
    select 
    emp_id,
    first_name,
    last_name,
    dept_name,
    salary,
    tiedup_salaries
    from cte 
    where tiedup_salaries = 1;
    
    
    
    #  Q23. -  Find the top 2 highest-paid employees from each department.
    
    with high_paid as (
    select e.emp_id , 
    e.first_name,
    e.last_name,
    d.dept_id ,
    d.dept_name,
    e.salary,
    row_number() over (
    partition by d.dept_id
    order by e.salary desc
    ) as salary_rank
    from employee e 
    join department d on 
    e.dept_id = d.dept_id 
    )
    
    select emp_id,
    first_name,
    last_name,
    dept_name,
    salary,
    salary_rank
    from high_paid
    where salary_rank <= 2;
    
    


   
   
   # Q24. - Find departments where the average employee salary is higher than the 
        #  overall company average salary.
        
        select d.dept_id,
        d.dept_name,
        avg(e.salary) as dept_avg_salary
        from department d join 
        employee e on 
        e.dept_id = d.dept_id
        
        group by d.dept_id, d.dept_name
        having avg(e.salary) > 
        (select avg(salary) from employee );
        
        
        
       
           
# Q25. - Find the employee who is working on the most projects.

        select e.emp_id,
        e.first_name,
        e.last_name,
        count(ep.project_id) as project_count
        from employee e 
        join employee_project ep
        on e.emp_id = ep.emp_id
        
        group by e.emp_id, e.first_name, last_name
        order by project_count desc 
        limit 1;
        
        
        
        
# Q26. - Find employees whose salary is greater than the average salary of all employees in their 
   # department and who are assigned to at least 2 projects
   
   
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.dept_name,
    e.salary,
    count(ep.project_id) as project_count
    from employee e 
    join department d 
    on e.dept_id = d.dept_id
    join employee_project ep 
    on e.emp_id = ep.emp_id 
    
    where e.salary > (
    select avg(e2.salary) 
    from employee e2
    where e2.dept_id = e.dept_id
    )
    group by e.emp_id,
    e.first_name,
    e.last_name,
    d.dept_name,
    e.salary
having count(ep.project_id) >= 2;




# Q27. - Find employees who are not the highest-paid employee 
    # in their department.
    
select 
	  e.emp_id,
      e.first_name,
      e.last_name,
      e.salary,
      d.dept_id
      
from employee e
join department d 
on e.dept_id = d.dept_id

where e.salary < (
select max(e2.salary) from 
employee e2 where 
e.dept_id = e2.dept_id
);



#  Q28. - Find the department with the lowest average employee salary.

select 
      d.dept_id,
      d.dept_name,
      avg(e.salary) as avg_salary 
    from department d 
    join employee e 
    on d.dept_id = e.dept_id
    
    group by 
        d.dept_id,
        d.dept_name
	order by avg_salary asc
    limit 1;
    
    
    
        
        
# Q29. - Which project has the highest budget?

select 
    project_id,
    project_name,
    budget
from project

order by budget desc
limit 1;


# Q30. - Which department has the highest number of active employees?
  

    select   
          d.dept_id,
          d.dept_name,
          count(e.emp_id) as active_emp_count
	from department d 
    join employee e 
    on e.dept_id = d.dept_id
    
	where e.employment_status = 'Active'
    group by d.dept_id,
    d.dept_name
    order by active_emp_count desc
    limit 1;
    
    
# Q31. - Which department has the highest number of resigned employees


select 
      d.dept_id,
      d.dept_name,
      count(e.emp_id) as resigned_emp_count
   from employee e 
   join department d 
   on d.dept_id = e.dept_id 
   
   where employment_status = 'Resigned'
   
   group by d.dept_id,
   d.dept_name
   order by resigned_emp_count desc
   limit 1;
   
   
  # Q32. - What percentage of employees in each department are 
     # currently on leave?
     
     select 
           d.dept_id,
           d.dept_name,
           count(e.emp_id) as leave_emp_count,
           sum(
                 case 
                   when e.employment_status = 'on leave' then 1
                   else 0 
				end
           ) as on_leave_employees,
		round(
               sum(
                   case 
                       when e.employment_status = 'on leave' then 1
                       else 0 
					end
               ) * 100.0 / count(e.emp_id),
               2
        ) as leave_percentage
        
        from department d 
        join employee e 
        on d.dept_id = e.dept_id
        
        group by 
        d.dept_id ,
        d.dept_name;
    
	
    
    #  Q33. - Which departments have the highest employee turnover, 
          # and how many employees have resigned from each department?
          
          select 
              d.dept_id,
              d.dept_name,
              count(e.emp_id) as emp_count,
              sum(
                  case
                  when e.employment_status = 'RESIGNED' then 1 
                  else 0 
                  end
              ) as resigned_emps,
              round(
                   100.0 * sum(
                            case 
                                when e.employment_status = 'RESIGNED' then 1 
                                else 0 
							end
                   ) / count(e.emp_id), 
                   2
              ) as turnover_rate
              
              from department d join 
              employee e on
              d.dept_id = e.dept_id
              
              group by d.dept_id,
              d.dept_name
              order by turnover_rate desc 
              limit 1;
              
              
		
	# 34  - WHICH DEPARTMENT HAVE HIGHEST PROPORTION OF EMPLOYEES WHO ARE NO LONGER
    #  ACTIVE ? 
       
          SELECT 
          D.DEPT_ID,
          D.DEPT_NAME,
          COUNT(E.EMP_ID) AS EMPLOYEE_COUNT,
          SUM( 
               CASE 
               WHEN E.EMPLOYMENT_STATUS  != 'ACTIVE' THEN 1 
               ELSE 0 
               END
          ) * 100 / COUNT(E.EMP_ID) AS EMP_PERCENTAGE_WHO_ARE_INACTIVE
           
              
    FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
    ON D.DEPT_ID = E.DEPT_ID 
     
     GROUP BY D.DEPT_ID , D.DEPT_NAME
     ORDER BY EMP_PERCENTAGE_WHO_ARE_INACTIVE DESC;

    
    
#  35 - SHOW THE DEPARTMENT WHERE THE CALCULATED INACTIVE PERCENTAGE
    #  IS GREATER THAN 20% 
     
     SELECT D.DEPT_ID ,
      D.DEPT_NAME,
      COUNT(E.EMP_ID) AS EMPLO_COUNT,
      SUM(
             CASE 
                  WHEN E.EMPLOYMENT_STATUS <> 'ACTIVE' THEN 1 
                  ELSE 0 
			END
      ) * 100.0/ COUNT(E.EMP_ID) AS INACTIVE_PERCENTAGE
      
      FROM DEPARTMENT D 
      JOIN EMPLOYEE E 
      ON D.DEPT_ID = E.DEPT_ID
      
      GROUP BY D.DEPT_ID,
      D.DEPT_NAME
      HAVING INACTIVE_PERCENTAGE > 20.000;
      
      
     #  36 -  FOR EACH DEPARTMENT HOW MANY EMPLOYEE ARE ACTIVE RESIGNED AND ON LEAVE
	
      SELECT 
            D.DEPT_ID,
            D.DEPT_NAME,
            SUM(
                  CASE 
                      WHEN E.EMPLOYMENT_STATUS = 'ACTIVE' THEN 1
                      ELSE 0 
				END
            ) AS ACTIVE_COUNT ,
            
            SUM(
                   CASE 
                       WHEN E.EMPLOYMENT_STATUS = 'RESIGNED' THEN 1
                       ELSE 0
					END
			) AS RESIGNED_COUNT,
            
            
            SUM(
                    CASE 
                        WHEN EMPLOYMENT_STATUS = 'ON LEAVE' THEN 1 
                        ELSE 0 
					END
            ) AS ON_LEAVE_COUNT
            
            FROM DEPARTMENT D 
            JOIN EMPLOYEE E 
            ON D.DEPT_ID = E.DEPT_ID
            
            GROUP BY D.DEPT_ID , D.DEPT_NAME;
            
 ----------------------------------------------------------------------------------------------------------------------------           
	
	# SALARY ANALYSISI - EMPLOYEES AND RANKING
    
      
# 37 - WHICH DEPARTMENT HAS THE LARGEST SALARY GAP BETWEEN HIGHEST PAID AND LOWEST PAID EMPLOYEES 

SELECT 
      D.DEPT_ID,
      D.DEPT_NAME,
      MAX(E.SALARY) AS HIGHEST_SALARY,
      MIN(E.SALARY) AS LOWEST_SALARY,
      MAX(E.SALARY) - MIN(E.SALARY) AS SALARY_GAP
      
      FROM DEPARTMENT D JOIN
      EMPLOYEE E 
      ON D.DEPT_ID = E.DEPT_ID 
      
      GROUP BY D.DEPT_ID , D.DEPT_NAME
      
      ORDER BY SALARY_GAP DESC
      
      LIMIT 1;
      
      
      
#  38 - WHICH EMPLOYEES ARE EARNING MORE THAN THE AVERAGE SALARY OF THEIR DEPARTMENT
#   AND ARE CURRRENT ACTIVE

  SELECT 
		E1.EMP_ID,
        E1.FIRST_NAME,
        E1.LAST_NAME,
        E1.DEPT_ID,
        E1.SALARY
        
	FROM EMPLOYEE E1 
      WHERE E1.SALARY > (
                  SELECT AVG(E2.SALARY) FROM 
                  EMPLOYEE E2 
                  WHERE E1.DEPT_ID = E2.DEPT_ID
      )
      
      AND 
      E1.EMPLOYMENT_STATUS = 'ACTIVE';
      
      
# 39 - WHICH DEPARTMENT HAVE MORE THAN 5 ACTIVE EMPLOYEES AND 
# AN AVERAGE SALARY ABOVE 50,000

SELECT 
       D.DEPT_ID,
       D.DEPT_NAME,
       SUM(
             CASE 
               WHEN E.EMPLOYMENT_STATUS = 'ACTIVE' THEN 1 
               ELSE 0
			END
       ) AS ACTIVE_EMP_COUNT,
       AVG(E.SALARY) AS AVG_SALARY
       
       FROM DEPARTMENT D 
       JOIN EMPLOYEE E 
       ON D.DEPT_ID = E.DEPT_ID
       
       GROUP BY D.DEPT_ID , D.DEPT_NAME
       
       HAVING ACTIVE_EMP_COUNT > 5 
                      
                      AND 
                      
					AVG(E.SALARY) > 50000;
                    
                    
#  40 - FIND THE DEPARTMENTS WHERE THE AVERAGE SALARY OF ACTIVE EMPLOYEES 
#  IS GREATER THAN 60,000

SELECT 
      D.DEPT_ID,
      D.DEPT_NAME,
      COUNT(E.EMP_ID) AS ACTIVE_EMP_COUNT,
      AVG(E.SALARY) AS AVG_SALARY 
        
        FROM DEPARTMENT D 
        JOIN EMPLOYEE E 
        ON D.DEPT_ID = E.DEPT_ID
        WHERE E.EMPLOYMENT_STATUS = 'ACTIVE'
        
        GROUP BY D.DEPT_ID, D.DEPT_NAME
        
        HAVING
        AVG_SALARY > 60000
        ORDER BY AVG_SALARY DESC;
        
        
        
# Q 41 - FIND THE DEPARTMENT WITH THE HIGHEST AAVG SALARY AMONG ACTIVE EMPLOYEES 


SELECT 
       D.DEPT_ID,
       D.DEPT_NAME,
       AVG(E.SALARY) AS AVG_SALARY
       
       FROM DEPARTMENT D 
       JOIN EMPLOYEE E 
       ON D.DEPT_ID = E.DEPT_ID
       
       WHERE EMPLOYMENT_STATUS = 'ACTIVE'
       
       GROUP BY D.DEPT_ID , D.DEPT_NAME
       ORDER BY AVG_SALARY DESC 
       LIMIT 1;
       
       
#  Q 42 - FIND THE EMPLOYEES WHOSE SALARY IS GREATER THAN THE
  #  HIGHEST SALARY IN THE HR DEPARTMENT 
  
  SELECT 
         E.EMP_ID,
         E.FIRST_NAME,
         E.LAST_NAME,
         E.SALARY,
         D.DEPT_NAME
         
         FROM EMPLOYEE E 
         JOIN DEPARTMENT D
         ON E.DEPT_ID = D.DEPT_ID
         
         WHERE E.SALARY > (
         SELECT MAX(E2.SALARY) FROM EMPLOYEE E2
         JOIN DEPARTMENT D2 ON E2.DEPT_ID = D2.DEPT_ID
         WHERE D2.DEPT_NAME = 'HUMAN RESOURCES'
         );
         

  # Q - 43  FIND EMPLOYEES WHOSE SALARY IS GREEATER THAN  THE AVERAGE SALARY OF THE HUMAN 
    # RESOURCES DEPARTMENT 
    
    SELECT 
          E.EMP_ID,
          E.FIRST_NAME,
          E.LAST_NAME,
          D.DEPT_NAME,
          E.SALARY
          
          FROM EMPLOYEE E 
          JOIN DEPARTMENT D 
          ON D.DEPT_ID = E.DEPT_ID 
          
          WHERE E.SALARY > (
          SELECT AVG(E2.SALARY) FROM EMPLOYEE E2
          JOIN DEPARTMENT D2 ON D2.DEPT_ID = E2.DEPT_ID
          WHERE D2.DEPT_NAME = 'HUMAN RESOURCES'
          
          );
          
          

    
                
                
#  44 - FIND THE LOWEST PAID EMPLOYEES IN EACH DEPARTMENT

	SELECT 
			E1.EMP_ID,
            E1.FIRST_NAME,
            E1.LAST_NAME,
            E1.DEPT_ID ,
            E1.SALARY
				FROM EMPLOYEE E1 
                WHERE E1.SALARY = (
							SELECT MIN(E2.SALARY) FROM EMPLOYEE E2 
                            WHERE E1.DEPT_ID = E2.DEPT_ID
                
            );
            
        
# Q 45 - FIND THE DEPARTMENT WHERE THE HIGHEST SALARY  IS MORE THAN
#  100,000.

SELECT  
		D.DEPT_ID ,
        D.DEPT_NAME,
        MAX(E.SALARY) AS HIGHEST_SALARY
        
			FROM DEPARTMENT D 
            JOIN EMPLOYEE E 
            ON D.DEPT_ID = E.DEPT_ID
            
				GROUP BY D.DEPT_ID, D.DEPT_NAME
					HAVING MAX(E.SALARY) >  100000;
					
                    

# Q 46 - FIND THE DEPARTMENT WHERE THE LOWEST SALARY IS BELOW 30000

SELECT 
		D.DEPT_ID , 
        D.DEPT_NAME,
        MIN(E.SALARY) AS LOWEST_SALARY
			FROM DEPARTMENT D 
            JOIN EMPLOYEE E 
            ON D.DEPT_ID = E.DEPT_ID
            
				GROUP BY D.DEPT_ID ,D.DEPT_NAME
                HAVING MIN(E.SALARY) < 30000;
                

# Q 47 - FIND THE SALARY DIFFERENCE BETWEEN HIGHEST PAID AND LOWEST PAID 
# EMPLOYEES IN EACH DEPARTMENT 

SELECT 
	  D.DEPT_ID ,
      D.DEPT_NAME,
      MAX(E.SALARY) AS HIGHEST_PAID,
      MIN(E.SALARY) AS LOWEST_PAID,
      MAX(E.SALARY) - MIN(E.SALARY) AS SALARY_DIFFERENCE
      
		FROM DEPARTMENT D 
        JOIN EMPLOYEE E 
        ON D.DEPT_ID = E.DEPT_ID
			GROUP BY D.DEPT_ID , D.DEPT_NAME;
        
        

                
                
# Q 48 - FIND THE TOP  3 DEPARTMENTS BY AVERAGE EMPLOYEE SALARY

WITH DEPT_SALARY AS (
			SELECT 
				D.DEPT_ID,
                D.DEPT_NAME,
                AVG(E.SALARY)  AS AVG_SALARY
					FROM DEPARTMENT D JOIN EMPLOYEE E 
                    ON E.DEPT_ID = D.DEPT_ID
						GROUP BY D.DEPT_ID, D.DEPT_NAME
                    
)

		SELECT DEPT_ID,
        DEPT_NAME,
         AVG_SALARY
        
			FROM DEPT_SALARY
            ORDER BY AVG_SALARY DESC
            LIMIT 3;
        
        
                        
                        
# 49 - FIND THE TOP 3 HIGHEST PAID EMPLOYEEES IN EACH DEPARTMENT 

WITH HIGH_PAID AS (
					SELECT E.EMP_ID,
                    E.FIRST_NAME,
                    E.LAST_NAME,
                    E.SALARY AS SALARY,
                    D.DEPT_ID,
                    D.DEPT_NAME,
                    DENSE_RANK() OVER (
										PARTITION BY D.DEPT_ID, D.DEPT_NAME
                                        ORDER BY E.SALARY DESC
                   ) AS RN
						FROM EMPLOYEE E JOIN DEPARTMENT D 
                        ON E.DEPT_ID = D.DEPT_ID
                    )
			SELECT 
				EMP_ID,
                FIRST_NAME,
                LAST_NAME,
                DEPT_NAME,
                SALARY
                FROM HIGH_PAID
                WHERE RN <= 3;
                
                
                
# Q 50 - FIND EACH EMPLOYEES SALARY AND THE CUMULATIVE SALARY TOTAL
# WITHIN THEIR DEPARTMENT ORDERED FROM THE LOWEST SALARY TO THE HIGHEST

WITH EMP_SALARY AS(
				SELECT 
						E.EMP_ID,
                        E.FIRST_NAME,
                        E.LAST_NAME,
                        E.SALARY,
                        D.DEPT_ID,
                        D.DEPT_NAME,
                        SUM(E.SALARY) OVER( PARTITION BY D.DEPT_ID
                        ORDER BY E.SALARY ASC
                        ) AS RUNNING_TOTAL
                        
					FROM EMPLOYEE E 
                    JOIN DEPARTMENT D 
                    ON D.DEPT_ID = E.DEPT_ID
) 
		SELECT 
				EMP_ID,
                FIRST_NAME,
                LAST_NAME,
                DEPT_ID,
                SALARY,
                RUNNING_TOTAL
                FROM EMP_SALARY
                ORDER BY DEPT_ID, SALARY ASC;
                
                
# Q51 - EMPLOYEES EARNING ABOVE THEIR OWN DEPARTMENT

WITH AVG_DEPT AS (
					SELECT 
                         E.EMP_ID,
                         E.FIRST_NAME,
                         E.LAST_NAME,
                         E.SALARY,
                         D.DEPT_ID,
                         D.DEPT_NAME,
                         AVG(E.SALARY) OVER( PARTITION BY D.DEPT_ID
                         ) AS DEPT_AVERAGE
                         
                         FROM EMPLOYEE E 
                         JOIN DEPARTMENT D 
                         ON D.DEPT_ID = E.DEPT_ID
)
                
                SELECT 
                EMP_ID,
                FIRST_NAME,
                LAST_NAME,
                DEPT_NAME,
                SALARY,
                DEPT_AVERAGE
                FROM AVG_DEPT
                WHERE SALARY > DEPT_AVERAGE;
                
                


# Q52 - FOR EVERY EMPLOYEE SHOW THEIR SALARY RANK WITH THEIR DEPARTMENT 

WITH SALARY_RANK AS (
					SELECT 
						E.EMP_ID,
                        E.FIRST_NAME,
                        E.LAST_NAME,
                        E.SALARY,
                        D.DEPT_ID,
                        D.DEPT_NAME,
                        DENSE_RANK() OVER(PARTITION BY D.DEPT_ID
                        ORDER BY E.SALARY DESC
                        ) AS SALARY_RNK
                        FROM EMPLOYEE E 
                        JOIN DEPARTMENT D 
                        ON E.DEPT_ID = D.DEPT_ID
)

	SELECT 
		EMP_ID,
        FIRST_NAME,
        LAST_NAME,
        SALARY,
        DEPT_NAME,
        SALARY_RNK
        FROM SALARY_RANK;
  
  -------------------------------------------------------------------------------------------
   
    #  PROJECT ANALYSIS  
      
      
# Q53 - SALARY DIFFERENCE FROM DEPARTMENT MAXIMUM.
# FOR EVERY EMPLOYEE SHOW HOW MUCH LOWER THEIR SALARY IS COMPARED WITH THE 
# HIGHEST SALARY IN THEIR DEPARTMENT 

WITH SALARY_DIFF AS (
					SELECT 
						E.EMP_ID,
                        E.FIRST_NAME,
                        E.LAST_NAME,
                        E.SALARY AS EMP_SALARY,
                        D.DEPT_ID,
                        D.DEPT_NAME,
                        MAX(E.SALARY) OVER( PARTITION BY D.DEPT_ID
                        ) AS DEPT_HIGHEST_SALARY
                        FROM EMPLOYEE E 
                        JOIN DEPARTMENT D 
                        ON E.DEPT_ID = D.DEPT_ID
                        
)
		SELECT 
			EMP_ID,
            FIRST_NAME,
            LAST_NAME,
            DEPT_NAME,
            EMP_SALARY,
            DEPT_HIGHEST_SALARY,
            DEPT_HIGHEST_SALARY - EMP_SALARY AS SALARY_GAP
            FROM SALARY_DIFF;
            
            

# Q54 - FOR EACH DEPARTMENT CALCULATE THE PERCENTAGE CONTRIBUTION OF
# EACH EMPLOYEES SALARY TO THE TOTAL SALARY OF THEIR DEPARTMENT 

WITH CTE AS (
             SELECT 
					D.DEPT_ID,
                    D.DEPT_NAME,
                    E.EMP_ID,
                    E.FIRST_NAME,
                    E.LAST_NAME,
                    E.SALARY AS EMP_SALARY,
                    SUM(E.SALARY) OVER(PARTITION BY D.DEPT_ID
                    ) AS DEPT_TOTAL_SALARY
                    FROM EMPLOYEE E 
                    JOIN DEPARTMENT D 
                    ON D.DEPT_ID = E.DEPT_ID
) 
	SELECT 
            DEPT_NAME,
            EMP_ID,
            FIRST_NAME,
            LAST_NAME,
            EMP_SALARY,
            DEPT_TOTAL_SALARY,
            EMP_SALARY /  DEPT_TOTAL_SALARY * 100 AS CONTRIBUTION_OF_EMP
            FROM CTE;
            
            
# Q55 -IDENTIFY DEPARTMENTS WHERE THE AVERAGE SALARY IS ABOVE THE COMPANY AVERAGE SALARY
# AND SHO THE NUMBER OF EMPLOYEES AND AVERAGE SALARY FOR THOSSE DEPARTMENTS

WITH COMPANY_AVG AS (
                  SELECT 
						AVG(SALARY) AS COMPANY_AVERAGE
                        FROM EMPLOYEE  
),

DEPARTMENT_STAT AS (
                 SELECT 
						D.DEPT_ID,
                        D.DEPT_NAME,
                        COUNT(E.EMP_ID) AS EMP_COUNT,
                        AVG(E.SALARY) AS DEPT_AVERAGE
					FROM DEPARTMENT D 
                    JOIN EMPLOYEE E 
                    ON D.DEPT_ID = E.DEPT_ID
                    GROUP BY D.DEPT_ID , D.DEPT_NAME
						
)
            SELECT 
					DEPT_ID,
                    DEPT_NAME,
                    EMP_COUNT,
                    DEPT_AVERAGE,
                    COMPANY_AVERAGE
                    FROM DEPARTMENT_STAT
                    CROSS JOIN COMPANY_AVG
                    WHERE DEPT_AVERAGE > COMPANY_AVERAGE;
                    
            
# Q56 - FIND THE TOP 3 DEPARTMENTS BY TOTAL SALARY EXPENSE AND SHOW THEIR EMPLOYEE COUNT

WITH DEPT_SALARY AS(
                    SELECT 
						D.DEPT_ID,
                        D.DEPT_NAME,
                        COUNT(E.EMP_ID) AS EMPCOUNT,
                        SUM(E.SALARY)  AS DEPT_TOTAL
					FROM EMPLOYEE E 
                    JOIN DEPARTMENT D 
                    ON D.DEPT_ID = E.DEPT_ID
                    GROUP BY D.DEPT_ID, D.DEPT_NAME
) ,

RANKED_DEPT AS (
                   SELECT 
						DEPT_ID,
                        DEPT_NAME,
                        EMPCOUNT,
                        DEPT_TOTAL,
                        DENSE_RANK() OVER(
                        ORDER BY DEPT_TOTAL DESC) AS SALARY_RANK
                        FROM DEPT_SALARY
                        
)
 
          SELECT 
				DEPT_ID,
                DEPT_NAME,
                EMPCOUNT,
                DEPT_TOTAL,
                SALARY_RANK
                FROM RANKED_DEPT
                WHERE SALARY_RANK <= 3;
                
                
# Q 57 - FOR EACH DEPARTMETN FIND THE HIGHEST PAID EMPLOYEE AND SHOW
# DEPT_ID, DEPT_NAME, EMP_ID, FORST_NAME, SALARY, DEPT_AVG_SALARY

WITH DEPT_AVG AS (
					SELECT 
						D.DEPT_ID,
                        D.DEPT_NAME,
                        EMP_ID,
                        E.FIRST_NAME,
                        E.SALARY,
                        AVG(E.SALARY) OVER(PARTITION BY D.DEPT_ID
                        ) AS DEPT_AVG_SALARY
		             FROM DEPARTMENT D 
                     JOIN EMPLOYEE E 
                     ON D.DEPT_ID = E.DEPT_ID
                        
		),
        
	RANKED_EMP AS (
					SELECT  
						DEPT_ID,
						DEPT_NAME,
						EMP_ID,
                        FIRST_NAME,
                        SALARY,
                        DEPT_AVG_SALARY,
                        DENSE_RANK() OVER(PARTITION  BY DEPT_ID
                        ORDER BY SALARY DESC
                        ) AS SALARY_RNK
                        FROM DEPT_AVG
                        
    )
    
		SELECT 
				DEPT_ID,
                DEPT_NAME,
                EMP_ID,
                FIRST_NAME,
                SALARY,
                DEPT_AVG_SALARY
                FROM RANKED_EMP
                WHERE SALARY_RNK = 1;

	
    
# Q 58- FIND THE EMPLOYEES WHODE SALARY IS ABOVE THE DEPARTMENT AVERAGE  AND ABOVE THE 
# COMPANY-WIDE AVRAGE 

WITH COMPANY_AVG AS (
				SELECT 
						AVG(SALARY) AS COMPANY_AVERAGE
                        FROM EMPLOYEE 
),

DEPT_AVG AS (
				SELECT 
					E.EMP_ID,
                    FIRST_NAME,
                    LAST_NAME,
                    E.SALARY,
                    D.DEPT_ID,
                    D.DEPT_NAME,
                    AVG(E.SALARY) OVER( PARTITION BY D.DEPT_ID
                    )  AS DEPT_AVERAGE
				FROM EMPLOYEE E 
                JOIN DEPARTMENT D 
                ON E.DEPT_ID = D.DEPT_ID
)
                
            SELECT 
					EMP_ID,
                    FIRST_NAME,
                    LAST_NAME,
                    DEPT_NAME,
                    SALARY,
                    DEPT_AVERAGE,
                    COMPANY_AVERAGE
				FROM DEPT_AVG 
                CROSS JOIN COMPANY_AVG
                WHERE SALARY > DEPT_AVERAGE AND SALARY > COMPANY_AVERAGE;


# Q 59- FOR EACH DEPARTMETN FIND THE EMPLOYEE WHO HAS THE LARGEST SALARY GAP FROM THE DEPARTMENT
# AVERAGE

		WITH DEPT_AVG AS (
						SELECT 
							D.DEPT_ID,
                            D.DEPT_NAME,
                            E.EMP_ID,
                            E.FIRST_NAME,
                            SALARY,
                            AVG(E.SALARY) OVER(PARTITION BY D.DEPT_ID
                            ) AS DEPT_AVERAGE
                            FROM EMPLOYEE E 
                            JOIN DEPARTMENT D 
                            ON D.DEPT_ID = E.DEPT_ID
        ),
        
        SALARY_GAP AS (
						SELECT 
								DEPT_ID ,
                                DEPT_NAME,
                                EMP_ID,
                                FIRST_NAME,
                                SALARY,
                                DEPT_AVERAGE,
                                ABS(SALARY - DEPT_AVERAGE) AS SALARY_GAP
							FROM DEPT_AVG
        ),
        
        RANKED_EMP AS (
						SELECT *,
                        DENSE_RANK() OVER(PARTITION BY DEPT_ID
                        ORDER BY SALARY_GAP DESC
                        ) AS GAP_RANK
					FROM SALARY_GAP
                        
        )
        
        SELECT 
					DEPT_ID,
                    DEPT_NAME,
                    EMP_ID,
                    FIRST_NAME,
                    SALARY,
                    DEPT_AVERAGE,
                    SALARY_GAP
				FROM RANKED_EMP
                WHERE GAP_RANK = 1;
                
                

    
    
# Q 60 - FIND ALL DEEPARTMENTS THAT CURRENTLY HAE NO EMPLOYEES 

	SELECT 
			D.DEPT_ID,
            D.DEPT_NAME,
            COUNT(E.EMP_ID) AS EMP_COUNT
		FROM DEPARTMENT D 
        LEFT JOIN EMPLOYEE E 
        ON D.DEPT_ID = E.DEPT_ID
        GROUP BY D.DEPT_ID , D.DEPT_NAME
	HAVING EMP_COUNT = 0;
            
            
# Q61 - FIND EMPLOYEES WHO ARE WORKING ON MORE PROJECTS THAN THE AVERAGE
# NUMBER OF PROJECTS PER EMPLOYEES 

WITH PROJECT_COUNT AS (
                  SELECT 
						E.EMP_ID,
                        E.FIRST_NAME,
                        E.LAST_NAME,
                        COUNT(EP.PROJECT_ID) AS PROJECT_CNT
                        FROM EMPLOYEE E 
                        LEFT JOIN EMPLOYEE_PROJECT EP
                        ON E.EMP_ID = EP.EMP_ID
                        GROUP BY E.EMP_ID,
                        E.FIRST_NAME
),

AVERAGE_PROJECT_COUNT AS (
                     SELECT 
						AVG(PROJECT_CNT) AS AVG_PROJECT_CNT
                        FROM PROJECT_COUNT
)
            SELECT 
			       P.EMP_ID,
                   P.FIRST_NAME,
                   P.PROJECT_CNT,
                   A.AVG_PROJECT_CNT
				FROM PROJECT_COUNT P 
                CROSS JOIN AVERAGE_PROJECT_COUNT A 
                WHERE P.PROJECT_CNT > A.AVG_PROJECT_CNT;
                
                
                
 # Q62 - FIND THE PROJECT THAT HAS THE HIGHEST TOTAL EMPLOYEE WORKING
 # HOURSE
 
		SELECT 
               P.PROJECT_ID,
               P.PROJECT_NAME,
               SUM(EP.HOURS_PER_WEEK) AS TOTAL_HOURS
			FROM EMPLOYEE_PROJECT EP
            JOIN PROJECT P 
            ON P.PROJECT_ID = EP.PROJECT_ID
            GROUP BY P.PROJECT_ID, P.PROJECT_NAME
              ORDER BY TOTAL_HOURS DESC
              LIMIT 1;
              
  ----------------------------------------------------------------------------------------------------------------            




#  ----   VIEW 1 -----

# EMPLOYEE_OVERVIEW


		CREATE VIEW EMPLOYEE_OVERVIEW AS 
              SELECT
					E.EMP_ID,
                    E.FIRST_NAME,
                    E.LAST_NAME,
                    E.GENDER,
                    E.HIRE_DATE,
                    E.SALARY,
                    E.DESIGNATION,
                    E.EMPLOYMENT_STATUS,
                    E.CITY,
                    D.DEPT_ID,
                    D.DEPT_NAME,
                    D.LOCATION
				FROM EMPLOYEE E 
                JOIN DEPARTMENT D 
                    ON E.DEPT_ID = D.DEPT_ID;
                    
                    
			SELECT * FROM EMPLOYEE_OVERVIEW;
            
	
# --- VIEW 2 --
# DEPARTMENT_SALARY_ANALYSIS

		CREATE VIEW DEPARTMENT_SALARY_ANALYSIS AS 
				SELECT
						D.DEPT_ID,
                        D.DEPT_NAME,
                        COUNT(E.EMP_ID) AS EMP_COUNT,
                        AVG(E.SALARY) AS AVG_SALARY,
                        MIN(E.SALARY) AS MIN_SALARY,
                        MAX(E.SALARY) AS MAX_SALARY,
                        SUM(E.SALARY) AS TOTAL_SALARY
					FROM DEPARTMENT D 
                    JOIN EMPLOYEE E 
						ON D.DEPT_ID = E.DEPT_ID
					GROUP BY D.DEPT_ID, D.DEPT_NAME;
                    
                    
		SELECT * FROM DEPARTMENT_SALARY_ANALYSIS;
                    
                    
# --- VIEW 3 --
# PROJECT_RESOURCE_ANALYSIS

		CREATE VIEW  PROJECT_RESOURCE_ANALYSIS AS
				SELECT 
					P.PROJECT_ID,
                    P.PROJECT_NAME,
                    P.CLIENT_NAME,
                    P.PROJECT_STATUS,
                    COUNT(EP.EMP_ID) AS EMP_COUNT,
                    SUM(EP.HOURS_PER_WEEK) AS TOTAL_HOURS
				FROM PROJECT P 
                JOIN EMPLOYEE_PROJECT EP
                   ON P.PROJECT_ID = EP.PROJECT_ID
				GROUP BY 
                       P.PROJECT_ID,
                       P.PROJECT_NAME,
                       P.CLIENT_NAME,
                       P.PROJECT_STATUS;
                       
                       
	SELECT * FROM PROJECT_RESOURCE_ANALYSIS;
                
                    
#  --- PROCEDURES --- 

# EMPLOYEES BY DEPARMENT 

	DELIMITER $$
    
    CREATE PROCEDURE GETEMPLOYEESBYDEPARTMENT (IN P_DEPT_ID INT)
    BEGIN
		SELECT
				EMP_ID,
                FIRST_NAME,
                LAST_NAME,
                DESIGNATION,
                SALARY,
                EMPLOYMENT_STATUS
			FROM EMPLOYEE 
            WHERE DEPT_ID = P_DEPT_ID;
		END $$ 
        DELIMITER ;
        
        
        CALL GETEMPLOYEESBYDEPARTMENT(1);
        
        
# --- SALARY SUMMARY BY DEPARTMENT --

DELIMITER $$ 
CREATE PROCEDURE GETDEPARTMENTSALARYANALYSIS (IN P_DEPT_ID INT)
BEGIN 
	SELECT
			D.DEPT_ID,
            D.DEPT_NAME,
            COUNT(E.EMP_ID) AS EMP_COUNT,
            AVG(E.SALARY) AS AVG_SALARY,
            MIN(E.SALARY) AS MIN_SALARY,
            MAX(E.SALARY) AS MAX_SALARY,
            SUM(E.SALARY) AS TOTAL_SALARY 
		FROM DEPARTMENT D 
        LEFT JOIN EMPLOYEE E 
           ON D.DEPT_ID = E.DEPT_ID 
           WHERE D.DEPT_ID = P_DEPT_ID
           GROUP BY D.DEPT_ID , D.DEPT_NAME;
		END $$ 
        
        DELIMITER ;


CALL GETDEPARTMENTSALARYANALYSIS(3);
					
                    
# --  INDEX --

# 1--

      CREATE INDEX IDX_EMPLOYEE_DEPT 
      ON EMPLOYEE(DEPT_ID);
                    
                    
# 2 --
       CREATE INDEX IDX_EMPLOYEE_PROJECT_PROJECT
       ON EMPLOYEE_PROJECT(PROJECT_ID);
       
       
# TRANSACTIONS ---- 

SELECT EMP_ID, FIRST_NAME, DEPT_ID 
FROM EMPLOYEE 
WHERE EMP_ID = 1;

START TRANSACTION;

UPDATE EMPLOYEE 
SET DEPT_ID = 2 
WHERE EMP_ID = 1;

ROLLBACK;

START TRANSACTION;

UPDATE EMPLOYEE 
SET DEPT_ID = 2 
WHERE EMP_ID = 1;

COMMIT;

SELECT EMP_ID, FIRST_NAME, DEPT_ID 
FROM EMPLOYEE 
WHERE EMP_ID = 1;


START TRANSACTION ;

UPDATE EMPLOYEE 
SET DEPT_ID = 1 
WHERE EMP_ID = 1;

COMMIT;


#  TRIGGERS--- 


CREATE TABLE SALARY_HISTORY (
HISTORY_ID INT PRIMARY KEY AUTO_INCREMENT,
EMP_ID INT NOT NULL,
OLD_SALARY DECIMAL(12,2),
NEW_SALARY DECIMAL(12,2),
CHANGED_AT DATETIME DEFAULT CURRENT_TIMESTAMP
);


DELIMITER $$ 

CREATE TRIGGER TRG_SALARY_HISTORY
AFTER UPDATE ON EMPLOYEE 
FOR EACH ROW 
BEGIN 
		IF OLD.SALARY <> NEW.SALARY THEN 
        INSERT INTO SALARY_HISTORY 
        (EMP_ID, OLD_SALARY, NEW_SALARY)
        VALUES
        (OLD.EMP_ID, OLD.SALARY, NEW.SALARY);
	END IF;
END $$ 

DELIMITER ;


SELECT EMP_ID, FIRST_NAME, SALARY
FROM EMPLOYEE 
WHERE EMP_ID = 1;

UPDATE EMPLOYEE 
SET SALARY = 125000
WHERE EMP_ID = 1;


SELECT * FROM SALARY_HISTORY 
WHERE EMP_ID = 1;

UPDATE EMPLOYEE 
SET SALARY = 120000
WHERE EMP_ID = 1;

 
 SELECT EMP_ID, FIRST_NAME, SALARY,
 LAST_NAME FROM EMPLOYEE WHERE EMP_ID = 1;
 
 
 
 
 #   -----   INSIGHTS -----
 
  #  HOW MANY EMPLOYEES ARE WORKING ON EACH DEPARTMENT 
     SELECT D.DEPT_ID,
     D.DEPT_NAME,
     COUNT(E.EMP_ID) AS EMPLOYEE_COUNT
     FROM DEPARTMENT D 
     LEFT JOIN EMPLOYEE E 
     ON D.DEPT_ID =E.DEPT_ID
      
      GROUP BY D.DEPT_ID , D.DEPT_NAME
      
      ORDER BY EMPLOYEE_COUNT DESC;
      
      
      
#  HOW MANY EMPLOYEES ARE ACTITVE, ON LEAVE OR RESIGNED

SELECT EMPLOYMENT_STATUS ,
COUNT(EMP_ID ) AS EMPLOYEE_COUNT
FROM EMPLOYEE
GROUP BY EMPLOYMENT_STATUS; 


# WHICH DEPARTMENT HAVE THE HIGHEST AVG EMPLOYEE SALARY

SELECT 
		D.DEPT_ID,
        D.DEPT_NAME,
        AVG(E.SALARY) AS AVG_SALARY
        FROM DEPARTMENT D 
        JOIN EMPLOYEE E 
        ON D.DEPT_ID = E.DEPT_ID
	GROUP BY D.DEPT_ID , D.DEPT_NAME
    ORDER BY AVG_SALARY DESC;
    
    
# WHICH DEPARTMENT HAVE THE HIGHEST TOTAL SALARRY EXPENSE

SELECT 
		D.DEPT_ID ,
        D.DEPT_NAME,
        SUM(E.SALARY) AS TOTAL_HIGHEST_SALARY
	FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY TOTAL_HIGHEST_SALARY DESC;


# WHICH DEPARTMENT HAVE THE BIGGER DIFFERENCE BETWEEN HIGHEST PAID AND LOWEST PAID EMPLOYEES  
        
SELECT 
		D.DEPT_ID,
		D.DEPT_NAME,
        MAX(E.SALARY) AS MAX_SALARY,
        MIN(E.SALARY) AS MIN_SALARY,
        MAX(E.SALARY) - MIN(E.SALARY) AS SALARY_GAP
	FROM DEPARTMENT D 
    JOIN EMPLOYEE E 
    ON D.DEPT_ID = E.DEPT_ID
    GROUP BY D.DEPT_ID , D.DEPT_NAME
    ORDER BY SALARY_GAP DESC;

     

# WHO ARE THE HIGHEST PAID EMPLOYEES IN THE ORGANISATION

	SELECT 
			E.EMP_ID,
            E.FIRST_NAME,
            E.LAST_NAME,
            D.DEPT_NAME,
            E.DESIGNATION,
            E.SALARY
		FROM EMPLOYEE E 
        JOIN DEPARTMENT D 
          ON D.DEPT_ID = E.DEPT_ID
		ORDER BY E.SALARY DESC 
        LIMIT 5;
        
        
# WHICH PROJECT CONSUME THE MOST EMPLOYEE WORKING HOUR

SELECT 
		P.PROJECT_ID,
        P.PROJECT_NAME,
        SUM(EP.HOURS_PER_WEEK) AS TOTAL_HOURS
	FROM PROJECT P 
    JOIN EMPLOYEE_PROJECT EP
      ON P.PROJECT_ID = EP.PROJECT_ID
      GROUP BY P.PROJECT_ID , P.PROJECT_NAME
      ORDER BY TOTAL_HOURS DESC 
      LIMIT 1;
      
      
# WHICH EMPLOYEES ARE ASSIGNED TO MORE THAN ONE PROJECT

SELECT 
		E.EMP_ID,
        E.FIRST_NAME,
        E.LAST_NAME,
        COUNT(EP.PROJECT_ID) AS PROJECT_COUNT
	FROM EMPLOYEE E 
    JOIN EMPLOYEE_PROJECT EP
    ON E.EMP_ID = EP.EMP_ID
    GROUP BY E.EMP_ID, E.FIRST_NAME, E.LAST_NAME
    
HAVING PROJECT_COUNT > 1;


#HOW MANY EMPLOYEES WERE HIRED IN EACH YEAR 

SELECT 
		YEAR(HIRE_DATE) AS HIRE_YEAR,
        COUNT(EMP_ID) AS EMP_COUNT
	FROM EMPLOYEE 
    GROUP BY YEAR(HIRE_DATE)
    ORDER BY HIRE_YEAR;
    

# WHICH CITIES HAVE THE HIGHEST NUMBER OF EMPLOYEES

SELECT 
		CITY,
        COUNT(EMP_ID) AS EMP_COUNT
	FROM EMPLOYEE 
    GROUP BY CITY
    ORDER BY EMP_COUNT DESC;



#    ------     BUSSINESS INSIGHTS   -------

#  1 ----  WORKFORCE DISTRIBUTION- 
 SELECT
    D.DEPT_NAME,
    COUNT(E.EMP_ID) AS EMPLOYEE_COUNT,
    ROUND(
        COUNT(E.EMP_ID) * 100.0 /
        (SELECT COUNT(*) FROM EMPLOYEE), 2
    ) AS WORKFORCE_PERCENTAGE
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY EMPLOYEE_COUNT DESC;


#  2 -----  DEPARTMENT- WISE SALARY EXPENSES - 
SELECT
    D.DEPT_NAME,
    COUNT(E.EMP_ID) AS EMPLOYEE_COUNT,
    SUM(E.SALARY) AS TOTAL_SALARY_EXPENSE,
    ROUND(AVG(E.SALARY), 2) AS AVG_SALARY
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY TOTAL_SALARY_EXPENSE DESC;


#  3  -----  SALARY DISTRIBUTION- 

SELECT
    D.DEPT_NAME,
    MAX(E.SALARY) AS HIGHEST_SALARY,
    MIN(E.SALARY) AS LOWEST_SALARY,
    MAX(E.SALARY) - MIN(E.SALARY) AS SALARY_GAP
FROM DEPARTMENT D
JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY SALARY_GAP DESC;


#  4 ----  PROJECT RESOURCE ALLOCATION-

SELECT
    P.PROJECT_NAME,
    COUNT(EP.EMP_ID) AS EMPLOYEES_ASSIGNED,
    SUM(EP.HOURS_PER_WEEK) AS TOTAL_HOURS_PER_WEEK,
    ROUND(AVG(EP.HOURS_PER_WEEK), 2) AS AVG_HOURS_PER_EMPLOYEE
FROM PROJECT P
LEFT JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
GROUP BY P.PROJECT_ID, P.PROJECT_NAME
ORDER BY TOTAL_HOURS_PER_WEEK DESC;

#  5  ---- PROJECT ROLE DISTRIBUTION-
  SELECT
    ROLE_IN_PROJECT,
    COUNT(*) AS ROLE_ASSIGNMENT_COUNT,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM EMPLOYEE_PROJECT), 2
    ) AS ASSIGNMENT_PERCENTAGE
FROM EMPLOYEE_PROJECT
GROUP BY ROLE_IN_PROJECT
ORDER BY ROLE_ASSIGNMENT_COUNT DESC;

# 6 ----  PROJECT BUDGET ANALYSIS -- 
 
 SELECT
    P.PROJECT_NAME,
    P.BUDGET,
    COUNT(EP.EMP_ID) AS EMPLOYEES_ASSIGNED,
    SUM(EP.HOURS_PER_WEEK) AS TOTAL_HOURS_PER_WEEK
FROM PROJECT P
LEFT JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
GROUP BY
    P.PROJECT_ID,
    P.PROJECT_NAME,
    P.BUDGET
ORDER BY P.BUDGET DESC;

#  7 --- BUDGET - TO - RESOURCE COMPARISON -- 

SELECT
    P.PROJECT_NAME,
    P.BUDGET,
    COUNT(EP.EMP_ID) AS EMPLOYEES_ASSIGNED,
    ROUND(P.BUDGET / COUNT(EP.EMP_ID), 2)
        AS BUDGET_PER_EMPLOYEE
FROM PROJECT P
JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
GROUP BY
    P.PROJECT_ID,
    P.PROJECT_NAME,
    P.BUDGET
ORDER BY BUDGET_PER_EMPLOYEE DESC;


#  8  ----- PROJECT STATUS ANALYSIS-- 

SELECT
    PROJECT_STATUS,
    COUNT(*) AS PROJECT_COUNT,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM PROJECT),
        2
    ) AS PROJECT_PERCENTAGE
FROM PROJECT
GROUP BY PROJECT_STATUS
ORDER BY PROJECT_COUNT DESC;

#  9  ---- DEPARTMENT- WISE PROJECT PARTICIPATION

SELECT
    D.DEPT_NAME,
    COUNT(DISTINCT E.EMP_ID) AS EMPLOYEES_ASSIGNED,
    COUNT(DISTINCT EP.PROJECT_ID) AS PROJECTS_INVOLVED
FROM DEPARTMENT D
LEFT JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
LEFT JOIN EMPLOYEE_PROJECT EP
    ON E.EMP_ID = EP.EMP_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY EMPLOYEES_ASSIGNED DESC;

#  10 ----- EMPLOYEE PROJECT HOURS -- 

SELECT
    E.EMP_ID,
    E.FIRST_NAME,
    E.LAST_NAME,
    P.PROJECT_NAME,
    EP.HOURS_PER_WEEK
FROM EMPLOYEE E
JOIN EMPLOYEE_PROJECT EP
    ON E.EMP_ID = EP.EMP_ID
JOIN PROJECT P
    ON EP.PROJECT_ID = P.PROJECT_ID
ORDER BY EP.HOURS_PER_WEEK DESC, E.EMP_ID;


#  10 - ---- PROJECT TEAM SIZE -  

SELECT
    P.PROJECT_NAME,
    COUNT(DISTINCT EP.EMP_ID) AS TEAM_SIZE
FROM PROJECT P
LEFT JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
GROUP BY P.PROJECT_ID, P.PROJECT_NAME
ORDER BY TEAM_SIZE DESC;


#  11  ------ DEPARTMENT SALARY CONTRIBUTION -  


SELECT
    D.DEPT_NAME,
    SUM(E.SALARY) AS DEPARTMENT_SALARY,
    ROUND(
        SUM(E.SALARY) * 100.0 /
        (SELECT SUM(SALARY) FROM EMPLOYEE),
        2
    ) AS SALARY_CONTRIBUTION_PERCENT
FROM DEPARTMENT D
JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_ID, D.DEPT_NAME
ORDER BY SALARY_CONTRIBUTION_PERCENT DESC;


#  12 ---- AVERAGE PROJECT TEAM SALARY -- 

SELECT
    P.PROJECT_NAME,
    COUNT(E.EMP_ID) AS TEAM_SIZE,
    ROUND(AVG(E.SALARY), 2) AS AVG_TEAM_SALARY
FROM PROJECT P
JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
JOIN EMPLOYEE E
    ON EP.EMP_ID = E.EMP_ID
GROUP BY P.PROJECT_ID, P.PROJECT_NAME
ORDER BY AVG_TEAM_SALARY DESC;

#  13  ----- DEPARTMENT BUDGET VS SALARY EXPENSES -- 

SELECT
    D.DEPT_NAME,
    D.BUDGET,
    SUM(E.SALARY) AS TOTAL_SALARY_EXPENSE,
    ROUND(D.BUDGET - SUM(E.SALARY), 2) AS BUDGET_REMAINING,
    ROUND(
        SUM(E.SALARY) * 100.0 / D.BUDGET,
        2
    ) AS SALARY_TO_BUDGET_PERCENT
FROM DEPARTMENT D
JOIN EMPLOYEE E
    ON D.DEPT_ID = E.DEPT_ID
GROUP BY
    D.DEPT_ID,
    D.DEPT_NAME,
    D.BUDGET
ORDER BY SALARY_TO_BUDGET_PERCENT DESC;

#  14 ------  EMPLOYEE SALARY VS PROJECT BUDGET -- 

SELECT
    P.PROJECT_NAME,
    P.BUDGET AS PROJECT_BUDGET,
    SUM(E.SALARY) AS TOTAL_TEAM_SALARY,
    ROUND(P.BUDGET - SUM(E.SALARY), 2) AS BUDGET_MINUS_TEAM_SALARY
FROM PROJECT P
JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
JOIN EMPLOYEE E
    ON EP.EMP_ID = E.EMP_ID
GROUP BY P.PROJECT_ID, P.PROJECT_NAME, P.BUDGET
ORDER BY BUDGET_MINUS_TEAM_SALARY DESC;

#  15 ------ PROJECT SALARY TO BUDGET RATIO-- 

SELECT
    P.PROJECT_NAME,
    P.BUDGET AS PROJECT_BUDGET,
    SUM(E.SALARY) AS TOTAL_TEAM_SALARY,
    ROUND(
        SUM(E.SALARY) * 100.0 / P.BUDGET,
        2
    ) AS SALARY_TO_BUDGET_PERCENT
FROM PROJECT P
JOIN EMPLOYEE_PROJECT EP
    ON P.PROJECT_ID = EP.PROJECT_ID
JOIN EMPLOYEE E
    ON EP.EMP_ID = E.EMP_ID
GROUP BY P.PROJECT_ID, P.PROJECT_NAME, P.BUDGET
ORDER BY SALARY_TO_BUDGET_PERCENT DESC;


# 16  ----- DEAPRTMENT EMPLOYEE SALARY -- 
SELECT
    CASE
        WHEN SALARY < 60000 THEN 'Below 60K'
        WHEN SALARY < 80000 THEN '60K - 79K'
        WHEN SALARY < 100000 THEN '80K - 99K'
        ELSE '100K and Above'
    END AS SALARY_BAND,
    COUNT(*) AS EMPLOYEE_COUNT,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM EMPLOYEE), 2)
        AS EMPLOYEE_PERCENTAGE
FROM EMPLOYEE
GROUP BY SALARY_BAND
ORDER BY MIN(SALARY);


#  17 ----- GENDER DISTRIBUTION -- 

SELECT
    GENDER,
    COUNT(*) AS EMPLOYEE_COUNT,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM EMPLOYEE),
        2
    ) AS EMPLOYEE_PERCENTAGE
FROM EMPLOYEE
GROUP BY GENDER
ORDER BY EMPLOYEE_COUNT DESC;

#  18 ---- HIRING TREND -- 

SELECT
    YEAR(HIRE_DATE) AS HIRING_YEAR,
    COUNT(*) AS EMPLOYEES_HIRED
FROM EMPLOYEE
GROUP BY YEAR(HIRE_DATE)
ORDER BY HIRING_YEAR;

#   19 ------ EMPLOYEE AGE DISTRIBUTION -- 

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, DOB, CURDATE()) < 25 THEN 'Below 25'
        WHEN TIMESTAMPDIFF(YEAR, DOB, CURDATE()) < 35 THEN '25 - 34'
        WHEN TIMESTAMPDIFF(YEAR, DOB, CURDATE()) < 45 THEN '35 - 44'
        ELSE '45 and Above'
    END AS AGE_BAND,
    COUNT(*) AS EMPLOYEE_COUNT,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM EMPLOYEE),
        2
    ) AS EMPLOYEE_PERCENTAGE
FROM EMPLOYEE
GROUP BY AGE_BAND
ORDER BY MIN(TIMESTAMPDIFF(YEAR, DOB, CURDATE()));

#  20 ------ EMPLOYEE TENURE DISTRIBUTION -- 
SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, HIRE_DATE, CURDATE()) < 2
            THEN 'Below 2 Years'
        WHEN TIMESTAMPDIFF(YEAR, HIRE_DATE, CURDATE()) < 5
            THEN '2 - 4 Years'
        WHEN TIMESTAMPDIFF(YEAR, HIRE_DATE, CURDATE()) < 8
            THEN '5 - 7 Years'
        ELSE '8 Years and Above'
    END AS TENURE_BAND,
    COUNT(*) AS EMPLOYEE_COUNT,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM EMPLOYEE),
        2
    ) AS EMPLOYEE_PERCENTAGE
FROM EMPLOYEE
GROUP BY TENURE_BAND
ORDER BY MIN(TIMESTAMPDIFF(YEAR, HIRE_DATE, CURDATE()));