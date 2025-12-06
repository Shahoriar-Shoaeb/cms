# Course Management System - Complete Documentation

## Project Overview

A comprehensive web-based Course Management System built with Java Servlets, JSP, Maven, and H2 Database that provides role-based access for Administrators, Teachers, and Students to manage academic courses and enrollments.

## Architecture & Technology Stack

### Backend
- Java 21 - Programming language
- Jakarta Servlet 6.0 - Web framework
- Maven 3.8+ - Build automation & dependency management
- H2 Database 2.2.224 - In-memory database
- HikariCP 5.0.1 - Database connection pooling

### Frontend
- JSP (JavaServer Pages) - View templating
- JSTL (JSP Standard Tag Library) - Template logic
- Bootstrap 5.1.3 - CSS framework
- HTML5 & CSS3 - Markup and styling

### Server
- Apache Tomcat 11.0.14 - Servlet container
- Jakarta EE 10 - Enterprise edition specifications

## System Requirements

### Software Requirements
- Java Development Kit (JDK) 21 or higher
- Apache Tomcat 9.0+ (recommended: 11.0.14)
- Maven 3.8+
- Modern web browser (Chrome, Firefox, Safari, Edge)

### Hardware Requirements
- Minimum 2GB RAM
- 500MB free disk space
- 1GHz processor or higher

## Project Structure

```
course-management-system/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── coursemanagement/
│       │           ├── controller/          [Servlets]
│       │           ├── dao/                 [Data Access Objects]
│       │           ├── model/               [Entity Classes]
│       │           └── util/                [Utility Classes]
│       ├── resources/                       [Configuration Files]
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── web.xml                  [Deployment Descriptor]
│           │   └── views/                   [JSP Pages]
│           ├── index.jsp                    [Home Page]
│           └── META-INF/
└── pom.xml                                 [Maven Configuration]
```

## Database Schema

### Users Table
Stores all system users (Admin, Teachers, Students)
```sql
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
```

### Courses Table
Stores course information and teacher assignments
```sql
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
```

### Student_Courses Table
Manages student enrollments in courses
```sql
CREATE TABLE student_courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id)
);
```

## User Roles and Permissions

### Administrator
- Add new courses to the system
- Assign teachers to courses
- View all courses and their assignments
- Access: Full system access

### Teacher
- View assigned courses
- See list of students enrolled in each course
- Access: Course management for assigned courses only

### Student
- Browse available courses
- Enroll in available courses
- View enrolled courses
- Access: Self-service course registration

## Core Features

### Authentication System
- Role-based login system
- Session management
- Secure password handling
- Automatic redirect based on user role

### Course Management (Admin)
- Create new courses with details (code, name, description, credits)
- Assign courses to available teachers
- View all courses in the system

### Student Portal
- View available courses for enrollment
- Enroll in courses (prevent duplicate enrollment)
- View currently enrolled courses
- Course catalog browsing

### Teacher Portal
- View assigned courses
- Access student lists for each course
- Track enrollment statistics

## Installation & Deployment

### Prerequisites Setup

1. Install Java 21:
```bash
sudo apt update
sudo apt install openjdk-21-jdk
```

2. Download and install Apache Tomcat 11:
```bash
wget https://downloads.apache.org/tomcat/tomcat-11/v11.0.14/bin/apache-tomcat-11.0.14.tar.gz
tar -xzf apache-tomcat-11.0.14.tar.gz
sudo mv apache-tomcat-11.0.14 /opt/tomcat
```

3. Set environment variables:
```bash
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export CATALINA_HOME=/opt/tomcat
export PATH=$PATH:$CATALINA_HOME/bin
```

### Build and Deployment

1. Clone or create the project structure

2. Build the project:
```bash
mvn clean package
```

3. Deploy to Tomcat:
```bash
cp target/course-management.war $CATALINA_HOME/webapps/
```

4. Start Tomcat server:
```bash
$CATALINA_HOME/bin/startup.sh
```

5. Access the application:
```
http://localhost:8080/course-management/
```

### Configuration Files

#### pom.xml (Maven Configuration)
Key dependencies:
- jakarta.servlet-api 6.0.0
- jakarta.servlet.jsp-api 3.1.1
- h2database 2.2.224
- HikariCP 5.0.1

#### web.xml (Servlet Mapping)
Manual servlet configuration with:
- Servlet definitions
- URL pattern mappings
- Session configuration
- Welcome file setup

#### database.properties
Database connection configuration for H2 in-memory database

## Default User Accounts

The system comes with pre-configured demo accounts:

| Role | Username | Password | Access Level |
|------|----------|----------|-------------|
| Administrator | admin | admin123 | Full system access |
| Teacher | teacher1 | teacher123 | Course management |
| Teacher | teacher2 | teacher123 | Course management |
| Student | student1 | student123 | Course enrollment |
| Student | student2 | student123 | Course enrollment |
| Student | student3 | student123 | Course enrollment |

## API Endpoints and Servlets

### Authentication
- **LoginServlet**: /login (GET/POST)
  - GET: Display login form
  - POST: Process login credentials

- **LogoutServlet**: /logout (GET)
  - Invalidates user session

### Administrator Functions
- **AdminDashboardServlet**: /admin/dashboard (GET/POST)
  - GET: Display admin dashboard with courses and teachers
  - POST: Add new course to system

### Student Functions
- **StudentDashboardServlet**: /student/dashboard (GET)
  - Display available and enrolled courses

- **StudentEnrollmentServlet**: /student/enroll (POST)
  - Process course enrollment requests

### Teacher Functions
- **TeacherDashboardServlet**: /teacher/dashboard (GET)
  - Display assigned courses

- **CourseStudentsServlet**: /teacher/course-students (GET)
  - Display students enrolled in specific course

## Data Access Layer

### UserDAO
- authenticate(String username, String password)
- getAllTeachers()
- getUserById(int id)

### CourseDAO
- addCourse(Course course)
- getAllCourses()
- getCoursesByTeacher(int teacherId)
- getAvailableCoursesForStudent(int studentId)
- getCourseById(int courseId)

### EnrollmentDAO
- enrollStudent(int studentId, int courseId)
- getStudentCourses(int studentId)
- getStudentsByCourse(int courseId)
- isStudentEnrolled(int studentId, int courseId)

## Business Logic

### Course Creation Workflow
1. Admin logs in and accesses dashboard
2. Admin fills course creation form
3. System validates course code uniqueness
4. Course is created and assigned to selected teacher
5. Course becomes available for student enrollment

### Student Enrollment Workflow
1. Student logs in and views available courses
2. Student selects course for enrollment
3. System checks for duplicate enrollment
4. Enrollment record is created
5. Student can view enrolled courses

### Teacher Access Workflow
1. Teacher logs in and views assigned courses
2. Teacher selects course to view enrolled students
3. System displays student list for selected course

## Security Features

- Role-based access control
- Session management
- Input validation
- SQL injection prevention using PreparedStatement
- Password authentication
- Secure redirects after login

## Error Handling

- Custom error pages for 404 and 500 errors
- Database connection error handling
- User input validation
- Session timeout handling
- Duplicate entry prevention

## Testing the Application

### Step-by-Step Testing Guide

1. **Access Application**
   - Navigate to http://localhost:8080/course-management/
   - Verify redirect to login page

2. **Admin Testing**
   - Login as admin/admin123
   - Verify admin dashboard loads
   - Test course creation functionality
   - Verify teacher assignment works

3. **Teacher Testing**
   - Login as teacher1/teacher123
   - Verify assigned courses are visible
   - Test student list viewing functionality

4. **Student Testing**
   - Login as student1/student123
   - Verify course catalog is accessible
   - Test course enrollment process
   - Verify enrolled courses display correctly

### Sample Test Data

The system includes sample data:
- 3 sample courses (CS101, MATH201, PHY101)
- Pre-configured enrollments
- Multiple teacher and student accounts

## Troubleshooting

### Common Issues and Solutions

1. **404 Error on Application Access**
   - Verify WAR file deployment
   - Check Tomcat logs for deployment errors
   - Confirm web.xml configuration

2. **Database Connection Issues**
   - Verify H2 database dependency
   - Check database.properties configuration
   - Confirm init.sql execution

3. **Login Failures**
   - Verify user credentials in database
   - Check session configuration
   - Confirm servlet mappings

4. **Page Display Issues**
   - Verify JSTL dependencies
   - Check JSP file locations
   - Confirm Bootstrap CDN availability

### Log Files Location
- Tomcat logs: $CATALINA_HOME/logs/catalina.out
- Application logs: Check Tomcat console output
- Database logs: H2 in-memory (no persistent logs)

## Performance Considerations

- HikariCP connection pooling for database efficiency
- In-memory H2 database for development (switch to persistent for production)
- JSP compilation caching
- Session timeout configuration (30 minutes)

## Production Deployment Notes

### Database Migration
For production, replace H2 with:
- MySQL
- PostgreSQL
- Oracle Database

Update database.properties with production database details.

### Security Enhancements
- Implement password encryption
- Add SSL/TLS configuration
- Configure proper session management
- Implement CSRF protection

### Monitoring
- Enable Tomcat access logs
- Monitor application performance
- Set up database connection monitoring
- Implement application health checks

## Maintenance

### Regular Tasks
- Monitor application logs
- Check database performance
- Update dependencies regularly
- Backup application configuration

### Backup Strategy
- Regular database backups (when using persistent database)
- Configuration file backups
- Application WAR file versioning

## Future Enhancements

### Planned Features
- Email notifications for enrollments
- Course capacity limits
- Grade management system
- Attendance tracking
- Report generation
- REST API endpoints
- Mobile application interface

### Technical Improvements
- Implement Spring Framework
- Add unit testing coverage
- Containerization with Docker
- CI/CD pipeline implementation
- Microservices architecture

## Support and Contact

For technical support or issues with the Course Management System, refer to:
- Application logs in Tomcat directory
- System documentation
- Maven build output for dependency issues

This documentation provides comprehensive information for developers, administrators, and users to understand, deploy, and maintain the Course Management System effectively.
