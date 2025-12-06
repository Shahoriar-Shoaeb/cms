-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS student_courses;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS users;

-- Create users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    user_type ENUM('ADMIN', 'TEACHER', 'STUDENT') NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create courses table
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    credits INT NOT NULL,
    teacher_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Create student_courses table for enrollment
CREATE TABLE student_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id)
);

-- Insert sample data
-- Default admin user (password: admin123)
INSERT INTO users (username, password, email, user_type, first_name, last_name)
VALUES ('admin', 'admin123', 'admin@school.edu', 'ADMIN', 'System', 'Administrator');

-- Sample teachers
INSERT INTO users (username, password, email, user_type, first_name, last_name) 
VALUES 
('teacher1', 'teacher123', 'john.doe@school.edu', 'TEACHER', 'John', 'Doe'),
('teacher2', 'teacher123', 'jane.smith@school.edu', 'TEACHER', 'Jane', 'Smith');

-- Sample students
INSERT INTO users (username, password, email, user_type, first_name, last_name) 
VALUES 
('student1', 'student123', 'hasan.sheikh@school.edu', 'STUDENT', 'Hasan', 'Sheikh'),
('student2', 'student123', 'bob.williams@school.edu', 'STUDENT', 'Bob', 'Williams'),
('student3', 'student123', 'anik.pramanik@school.edu', 'STUDENT', 'Anik', 'Pramanik');

-- Sample courses
INSERT INTO courses (course_code, course_name, description, credits, teacher_id)
VALUES
('CS101', 'Introduction to Computer Science', 'Basic programming concepts and algorithms', 3, 2),
('MATH201', 'Calculus I', 'Differential and integral calculus', 4, 3),
('PHY101', 'Physics Fundamentals', 'Classical mechanics and thermodynamics', 4, 2);

-- Sample enrollments
INSERT INTO student_courses (student_id, course_id)
VALUES
(4, 1),
(4, 2),
(5, 1),
(5, 3),
(6, 2);