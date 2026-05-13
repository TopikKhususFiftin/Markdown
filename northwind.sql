SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;

DROP SCHEMA IF EXISTS `management_system`;
CREATE SCHEMA IF NOT EXISTS `management_system`;
USE `management_system`;

-- -----------------------------------------------------
-- Table departments
-- -----------------------------------------------------
CREATE TABLE departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- -----------------------------------------------------
-- Table employees
-- -----------------------------------------------------
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(25),
    job_title VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id) 
    REFERENCES departments(id)
);

-- -----------------------------------------------------
-- Table roles
-- -----------------------------------------------------
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50)
);

-- -----------------------------------------------------
-- Table employee_roles
-- -----------------------------------------------------
CREATE TABLE employee_roles (
    employee_id INT,
    role_id INT,
    PRIMARY KEY (employee_id, role_id),

    FOREIGN KEY (employee_id)
    REFERENCES employees(id),

    FOREIGN KEY (role_id)
    REFERENCES roles(id)
);

-- -----------------------------------------------------
-- Table clients
-- -----------------------------------------------------
CREATE TABLE clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(25),
    address TEXT
);

-- -----------------------------------------------------
-- Table project_status
-- -----------------------------------------------------
CREATE TABLE project_status (
    id INT PRIMARY KEY,
    status_name VARCHAR(50)
);

-- -----------------------------------------------------
-- Table projects
-- -----------------------------------------------------
CREATE TABLE projects (
    id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT,
    project_name VARCHAR(100),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12,2),
    status_id INT,

    FOREIGN KEY (client_id)
    REFERENCES clients(id),

    FOREIGN KEY (status_id)
    REFERENCES project_status(id)
);

-- -----------------------------------------------------
-- Table project_members
-- -----------------------------------------------------
CREATE TABLE project_members (
    project_id INT,
    employee_id INT,
    role VARCHAR(50),

    PRIMARY KEY (project_id, employee_id),

    FOREIGN KEY (project_id)
    REFERENCES projects(id),

    FOREIGN KEY (employee_id)
    REFERENCES employees(id)
);

-- -----------------------------------------------------
-- Table task_status
-- -----------------------------------------------------
CREATE TABLE task_status (
    id INT PRIMARY KEY,
    status_name VARCHAR(50)
);

-- -----------------------------------------------------
-- Table tasks
-- -----------------------------------------------------
CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    assigned_to INT,
    task_name VARCHAR(100),
    description TEXT,
    start_date DATE,
    due_date DATE,
    status_id INT,
    priority VARCHAR(20),

    FOREIGN KEY (project_id)
    REFERENCES projects(id),

    FOREIGN KEY (assigned_to)
    REFERENCES employees(id),

    FOREIGN KEY (status_id)
    REFERENCES task_status(id)
);

-- -----------------------------------------------------
-- Table timesheets
-- -----------------------------------------------------
CREATE TABLE timesheets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    task_id INT,
    work_date DATE,
    hours_worked DECIMAL(5,2),

    FOREIGN KEY (employee_id)
    REFERENCES employees(id),

    FOREIGN KEY (task_id)
    REFERENCES tasks(id)
);

-- -----------------------------------------------------
-- Table payments
-- -----------------------------------------------------
CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT,
    amount DECIMAL(12,2),
    payment_date DATE,
    payment_method VARCHAR(50),

    FOREIGN KEY (project_id)
    REFERENCES projects(id)
);

SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;