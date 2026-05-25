CREATE DATABASE br_db;
USE br_db;

CREATE TABLE regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(25)
);

CREATE TABLE countries (
    country_id CHAR(2) PRIMARY KEY,
    country_name VARCHAR(40),
    region_id INT
);

CREATE TABLE locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    street_address VARCHAR(40),
    postal_code VARCHAR(12),
    city VARCHAR(30) NOT NULL,
    state_province VARCHAR(25),
    country_id CHAR(2)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(30) NOT NULL,
    manager_id INT,
    location_id INT
);

CREATE TABLE jobs (
    job_id VARCHAR(10) PRIMARY KEY,
    job_title VARCHAR(35) NOT NULL,
    min_salary DECIMAL(8,0),
    max_salary DECIMAL(8,0)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(20),
    last_name VARCHAR(25) NOT NULL,
    email VARCHAR(25) NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_id VARCHAR(10),
    salary DECIMAL(8,2),
    commission_pct DECIMAL(2,2),
    manager_id INT,
    department_id INT
);

CREATE TABLE job_history (
    employee_id INT,
    start_date DATE,
    end_date DATE,
    job_id VARCHAR(10),
    department_id INT,
    UNIQUE(employee_id, start_date)
);

-- ================= VIEW =================

CREATE VIEW emp_details_view AS
SELECT e.employee_id, e.job_id, e.manager_id, e.department_id,
       d.location_id, l.country_id,
       e.first_name, e.last_name, e.salary, e.commission_pct,
       d.department_name, j.job_title,
       l.city, l.state_province,
       c.country_name, r.region_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
JOIN countries c ON l.country_id = c.country_id
JOIN regions r ON c.region_id = r.region_id
JOIN jobs j ON j.job_id = e.job_id;

-- ================= DATA =================

SET FOREIGN_KEY_CHECKS = 0;

-- REGIONS
INSERT INTO regions VALUES
(1,'Europe'),
(2,'Americas'),
(3,'Asia'),
(4,'Middle East and Africa'),
(5,'South America'),
(6,'Africa'),
(7,'Oceania'),
(8,'Central America'),
(9,'North Africa'),
(10,'West Africa');

-- COUNTRIES
INSERT INTO countries VALUES
('IT','Italy',1),('JP','Japan',3),('US','USA',2),('CA','Canada',2),
('CN','China',3),('IN','India',3),('AU','Australia',3),('ZW','Zimbabwe',4),
('SG','Singapore',3),('UK','UK',1),
('BR','Brazil',5),('ZA','South Africa',6),('NZ','New Zealand',7),
('MX','Mexico',2),('FR','France',1),('DE','Germany',1),
('AR','Argentina',5),('CL','Chile',5),('CO','Colombia',5),
('EG','Egypt',9),('NG','Nigeria',10),('KE','Kenya',6),
('TH','Thailand',3),('VN','Vietnam',3),('ID','Indonesia',3),('MY','Malaysia',3);

-- LOCATIONS
INSERT INTO locations (street_address,postal_code,city,state_province,country_id) VALUES
('Via Cola','00989','Rome',NULL,'IT'),
('Shinjuku','1689','Tokyo','Tokyo','JP'),
('Jabberwocky','26192','Dallas','Texas','US'),
('Clementi','540198','Singapore',NULL,'SG'),
('Av Paulista','01310','Sao Paulo',NULL,'BR'),
('Nelson Rd','2001','Johannesburg',NULL,'ZA'),
('Queen St','1010','Auckland',NULL,'NZ'),
('Reforma','06600','Mexico City',NULL,'MX'),
('Champs Elysees','75008','Paris',NULL,'FR'),
('Alexanderplatz','10178','Berlin',NULL,'DE'),
('Florida St','10001','Buenos Aires',NULL,'AR'),
('Santiago Rd','8320000','Santiago',NULL,'CL'),
('Bogota Central','110111','Bogota',NULL,'CO'),
('Cairo Tower','11511','Cairo',NULL,'EG'),
('Lagos Island','101223','Lagos',NULL,'NG'),
('Nairobi CBD','00100','Nairobi',NULL,'KE'),
('Bangkok Rd','10200','Bangkok',NULL,'TH'),
('Saigon St','70000','Ho Chi Minh City',NULL,'VN'),
('Jakarta Central','10110','Jakarta',NULL,'ID'),
('KL Tower','50088','Kuala Lumpur',NULL,'MY');

-- DEPARTMENTS
INSERT INTO departments VALUES
(10,'Admin',200,1),(20,'Marketing',201,2),(30,'Purchasing',114,3),
(40,'HR',203,4),(50,'Shipping',121,5),(60,'IT',103,5),
(70,'Finance',108,6),(80,'Sales',145,7),(90,'Executive',100,1),
(100,'Research',201,8),(110,'Support',150,9),(120,'Logistics',151,10),
(130,'Operations',152,11),(140,'Legal',153,12),(150,'Analytics',154,13),
(160,'AI Research',155,14),(170,'Security',156,15),(180,'Cloud',157,16),
(190,'DevOps',158,17),(200,'Product',159,18);

-- JOBS
INSERT INTO jobs VALUES
('AD_PRES','President',20000,40000),
('IT_PROG','Programmer',4000,10000),
('HR_REP','HR Rep',4000,9000),
('DATA_ANA','Data Analyst',7000,15000),
('AI_SCI','AI Scientist',12000,25000),
('DEVOPS_ENG','DevOps Engineer',9000,17000),
('CLOUD_ENG','Cloud Engineer',9000,18000),
('SA_REP','Sales Rep',3000,12000),
('OPS_MGR','Operations Manager',9000,16000),
('PROD_MGR','Product Manager',11000,22000);

-- EMPLOYEES
INSERT INTO employees VALUES
(100,'Steve','King','SKING','111',STR_TO_DATE('17-JUN-1987','%d-%b-%Y'),'AD_PRES',24000,NULL,NULL,90),
(101,'Neena','Kochhar','NKOCH','112',STR_TO_DATE('21-SEP-1989','%d-%b-%Y'),'IT_PROG',17000,NULL,100,90),
(102,'Lex','De Haan','LEX','113',STR_TO_DATE('13-JAN-1993','%d-%b-%Y'),'IT_PROG',17000,NULL,100,90),
(103,'Alex','Hunold','ALEX','114',STR_TO_DATE('03-JAN-1990','%d-%b-%Y'),'IT_PROG',9000,NULL,102,60),

(104,'Bruce','Wayne','BRUCE','115',STR_TO_DATE('01-FEB-1995','%d-%b-%Y'),'HR_REP',6000,NULL,101,40),
(105,'Clark','Kent','CLARK','116',STR_TO_DATE('12-MAR-1996','%d-%b-%Y'),'DATA_ANA',12000,NULL,101,150),
(106,'Diana','Prince','DIANA','117',STR_TO_DATE('22-APR-1997','%d-%b-%Y'),'SA_REP',8000,0.10,105,80),
(107,'Tony','Stark','TONY','118',STR_TO_DATE('10-MAY-1998','%d-%b-%Y'),'CLOUD_ENG',9500,NULL,103,180),
(108,'Steve','Rogers','STEVE','119',STR_TO_DATE('15-JUN-1999','%d-%b-%Y'),'OPS_MGR',14000,NULL,100,70),

(109,'Natasha','Romanoff','NAT','120','2000-01-01','DEVOPS_ENG',7000,NULL,103,170),
(110,'Bruce','Banner','BANNER','121','2001-02-02','AI_SCI',18000,NULL,103,160),
(111,'Peter','Parker','PETER','122','2002-03-03','DATA_ANA',8000,NULL,105,150),
(112,'Wanda','Maximoff','WANDA','123','2003-04-04','DEVOPS_ENG',12000,NULL,107,190),
(113,'Stephen','Strange','STEPHEN','124','2004-05-05','CLOUD_ENG',15000,NULL,107,180),
(114,'Nick','Fury','NICK','125','2005-06-06','OPS_MGR',16000,NULL,100,130),
(115,'Carol','Danvers','CAROL','126','2006-07-07','PROD_MGR',20000,NULL,100,200),
(116,'Scott','Lang','SCOTT','127','2007-08-08','HR_REP',5000,NULL,101,110),
(117,'Hope','Van Dyne','HOPE','128','2008-09-09','OPS_MGR',13000,NULL,105,120),
(118,'Tchalla','Black','TCH','129','2009-10-10','DATA_ANA',19000,NULL,100,140);

-- JOB HISTORY
INSERT INTO job_history VALUES
(110,'2001-02-02','2005-02-02','AI_SCI',160),
(111,'2002-03-03','2006-03-03','DATA_ANA',150),
(112,'2003-04-04','2007-04-04','DEVOPS_ENG',190),
(113,'2004-05-05','2008-05-05','CLOUD_ENG',180),
(114,'2005-06-06','2009-06-06','OPS_MGR',130);

SET FOREIGN_KEY_CHECKS = 1;

COMMIT;
