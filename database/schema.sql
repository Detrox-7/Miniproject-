CREATE DATABASE IF NOT EXISTS course_registration;
USE course_registration;
CREATE TABLE IF NOT EXISTS students (
 id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE,
 password VARCHAR(255) NOT NULL, mobile VARCHAR(20), role ENUM('STUDENT','ADMIN') NOT NULL DEFAULT 'STUDENT',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS courses (
 id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(120) NOT NULL, instructor VARCHAR(100) NOT NULL,
 duration VARCHAR(50) NOT NULL, total_seats INT NOT NULL, available_seats INT NOT NULL,
 description VARCHAR(500), category VARCHAR(60), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS registrations (
 id INT PRIMARY KEY AUTO_INCREMENT, student_id INT NOT NULL, course_id INT NOT NULL,
 registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_reg_student FOREIGN KEY(student_id) REFERENCES students(id) ON DELETE CASCADE,
 CONSTRAINT fk_reg_course FOREIGN KEY(course_id) REFERENCES courses(id) ON DELETE CASCADE,
 CONSTRAINT uq_student_course UNIQUE(student_id,course_id)
);
INSERT INTO courses(name,instructor,duration,total_seats,available_seats,description,category) VALUES
('Java Programming Masterclass','A. Sharma','8 Weeks',40,40,'Build a strong foundation in object-oriented Java and problem solving.','Programming'),
('Python for Data Science','R. Mehta','6 Weeks',35,35,'Explore Python, NumPy, pandas and practical data analysis.','Data Science'),
('Web Development with HTML, CSS & JS','S. Kapoor','6 Weeks',35,35,'Create responsive and interactive websites from scratch.','Web Development'),
('Advanced Java: JSP & Servlets','N. Verma','8 Weeks',30,30,'Learn MVC, Servlets, JSP, sessions and web application design.','Programming'),
('Database Management with MySQL','P. Singh','5 Weeks',40,40,'Design relational databases and write efficient SQL queries.','Database'),
('Data Structures & Algorithms','K. Rao','10 Weeks',45,45,'Practice core data structures, algorithms and complexity analysis.','Computer Science'),
('C Programming Fundamentals','M. Joshi','4 Weeks',40,40,'Understand programming fundamentals, pointers and memory.','Programming'),
('C++ and Object-Oriented Design','V. Nair','6 Weeks',35,35,'Apply OOP principles and modern C++ techniques.','Programming'),
('Machine Learning Essentials','D. Iyer','8 Weeks',25,25,'Understand supervised learning and model evaluation.','AI & ML'),
('Cloud Computing Basics','T. Das','5 Weeks',30,30,'Learn cloud concepts, deployment and scalable infrastructure.','Cloud'),
('Cybersecurity Foundations','A. Khan','6 Weeks',30,30,'Explore security principles, networks and safe practices.','Security'),
('UI/UX Design Fundamentals','P. Roy','4 Weeks',25,25,'Learn user research, wireframes and interface prototyping.','Design')
ON DUPLICATE KEY UPDATE name=VALUES(name);
