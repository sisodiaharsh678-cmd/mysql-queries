CREATE DATABASE Startersql;
USE Startersql;
CREATE TABLE users (
id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE NOT NULL,
 gender ENUM('Male', 'Female', 'Other'),
 date_of_birth DATE
);
SELECT * FROM users;
RENAME TABLE users to progarammers;
SELECT * FROM progarammers;
-- SELECT name , email , gender FROM progarammers;
RENAME TABLE  progarammers to users;
select * from users;
ALTER TABLE users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
select * from users;
ALTER TABLE users DROP COLUMN is_active;
select * from users;
ALTER TABLE users MODIFY COLUMN email VARCHAR(100) FIRST;
select * from users;
ALTER TABLE users MODIFY COLUMN name VARCHAR(100) FIRST;
select * from users;

-- INSERT TABLE
select * from users;
INSERT INTO users (name, email, gender, date_of_birth)
VALUES ('harsh', 'sisodiaharsh678@gmail.com', 'Male', '2001-06-24');

INSERT INTO users (name, email, gender, date_of_birth)
VALUES ('rohan ', 'sisodiaharsh6@gmail.com', 'Male', '2001-06-25');


select * from users;









