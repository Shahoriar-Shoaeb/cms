package com.coursemanagement.controller;

import java.io.IOException;
import java.util.List;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.dao.EnrollmentDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.Enrollment;
import com.coursemanagement.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/teacher/course-students")
public class CourseStudentsServlet extends HttpServlet {
    private EnrollmentDAO enrollmentDAO;
    private CourseDAO courseDAO;

    @Override
    public void init() {
        enrollmentDAO = new EnrollmentDAO();
        courseDAO = new CourseDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(true);
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != User.UserType.TEACHER) {
            response.sendRedirect("../login");
            return;
        }

        String courseIdParam = request.getParameter("courseId");
        if (courseIdParam == null) {
            response.sendRedirect("dashboard");
            return;
        }

        int courseId = Integer.parseInt(courseIdParam);
        Course course = courseDAO.getCourseById(courseId);

        if (course == null || course.getTeacherId() != user.getId()) {
            response.sendRedirect("dashboard");
            return;
        }

        List<Enrollment> students = enrollmentDAO.getStudentsByCourse(courseId);

        request.setAttribute("course", course);
        request.setAttribute("students", students);
        request.setAttribute("user", user); // for JSP header welcome text
        request.getRequestDispatcher("/WEB-INF/views/teacher/course-students.jsp").forward(request, response);
    }
}
