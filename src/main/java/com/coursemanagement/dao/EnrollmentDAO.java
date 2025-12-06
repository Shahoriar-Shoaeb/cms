package com.coursemanagement.dao;

import java.sql.*;
import java.util.*;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.Enrollment;
import com.coursemanagement.util.DatabaseConnection;

public class EnrollmentDAO {

    public boolean enrollStudent(int studentId, int courseId) {
        String sql = "INSERT INTO student_courses (student_id, course_id) VALUES (?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            stmt.setInt(2, courseId);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Course> getStudentCourses(int studentId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.first_name, u.last_name " +
                     "FROM courses c " +
                     "JOIN student_courses sc ON c.id = sc.course_id " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "WHERE sc.student_id = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Course course = new Course();
                course.setId(rs.getInt("id"));
                course.setCourseCode(rs.getString("course_code"));
                course.setCourseName(rs.getString("course_name"));
                course.setDescription(rs.getString("description"));
                course.setCredits(rs.getInt("credits"));
                Timestamp createdAt = rs.getTimestamp("created_at");
                if (createdAt != null)
                    course.setCreatedAt(createdAt.toLocalDateTime());
                course.setTeacherName(rs.getString("first_name") + " " + rs.getString("last_name"));
                courses.add(course);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return courses;
    }

    public List<Enrollment> getStudentsByCourse(int courseId) {
        List<Enrollment> enrollments = new ArrayList<>();
        String sql = "SELECT sc.*, u.first_name, u.last_name, c.course_name " +
                     "FROM student_courses sc " +
                     "JOIN users u ON sc.student_id = u.id " +
                     "JOIN courses c ON sc.course_id = c.id " +
                     "WHERE sc.course_id = ?";

        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, courseId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Enrollment enrollment = new Enrollment();
                enrollment.setId(rs.getInt("id"));
                enrollment.setStudentId(rs.getInt("student_id"));
                enrollment.setCourseId(rs.getInt("course_id"));
                enrollment.setStudentName(rs.getString("first_name") + " " + rs.getString("last_name"));
                enrollment.setCourseName(rs.getString("course_name"));
                Timestamp enrolledAt = rs.getTimestamp("created_at");
                if (enrolledAt != null)
                    enrollment.setEnrolledAt(enrolledAt.toLocalDateTime());
                enrollments.add(enrollment);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return enrollments;
    }

    public boolean isStudentEnrolled(int studentId, int courseId) {
        String sql = "SELECT 1 FROM student_courses WHERE student_id = ? AND course_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, studentId);
            stmt.setInt(2, courseId);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
