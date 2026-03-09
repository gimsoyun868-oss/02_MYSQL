CREATE USER 'practice'@'%' IDENTIFIED BY 'practice';
CREATE DATABASE employeedb;
GRANT ALL PRIVILEGES ON employeedb.* TO 'practice'@'%';
SHOW GRANTS FOR 'practice'@'%';