package com.coursemanagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.coursemanagement.model.Course;
import com.coursemanagement.util.DatabaseConnection;

public class CourseDAO {
    public boolean addCourse(Course course) {
        String sql = "INSERT INTO courses (course_code, course_name, description, credits, teacher_id) VALUES(?, ?, ?, ?, ?)";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, course.getCourseCode());
            stmt.setString(2, course.getCourseName());
            stmt.setString(3, course.getDescription());
            stmt.setInt(4, course.getCredits());
            stmt.setInt(5, course.getTeacherId());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }

    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.first_name, u.last_name FROM courses c " +
                    "LEFT JOIN users u ON c.teacher_id = u.id";
               
        try (Connection conn = DatabaseConnection.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Course course = extractCourseFromResultSet(rs);
                course.setTeacherName(rs.getString("first_name") + " " + rs.getString("last_name"));
                courses.add(course);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return courses;
    }

    public List<Course> getCourseByTeacher(int teacherId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT * FROM courses WHERE teacher_id = ?";
               
        try (Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, teacherId);

            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                courses.add(extractCourseFromResultSet(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return courses;            

    }

    public List<Course> getAvailableCourseForStudent(int studentId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.first_name, u.last_name FROM courses c " +
                    "LEFT JOIN users u ON c.teacher_id = u.id " +
                    "WHERE c.id NOT IN (SELECT course_id FROM student_courses WHERE student_id = ?)";

        try (Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)) {
            
                stmt.setInt(1, studentId);
                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
                    Course course = extractCourseFromResultSet(rs);
                    course.setTeacherName(rs.getString("first_name") + " " + rs.getString("last_name"));

                    courses.add(course);
                }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return courses;
    }

    public Course getCourseById(int courseId) {
        String sql = "SELECT c.*, u.first_name, u.last_name FROM courses c " +
                    "LEFT JOIN users u ON c.teacher_id = u.id WHERE c.id = ?";

        try (Connection conn = DatabaseConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, courseId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Course course = extractCourseFromResultSet(rs);
                course.setTeacherName(rs.getString("first_name") + " " + rs.getString("last_name"));
                return course;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    private Course extractCourseFromResultSet(ResultSet rs) throws SQLException {
        Course course = new Course();

        course.setId(rs.getInt("id"));
        course.setCourseCode(rs.getString("course_code"));
        course.setCourseName(rs.getString("course_name"));
        course.setDescription(rs.getString("description"));
        course.setCredits(rs.getInt("credits"));
        course.setTeacherId(rs.getInt("teacher_id"));
        course.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        
        return course;
    }
}
