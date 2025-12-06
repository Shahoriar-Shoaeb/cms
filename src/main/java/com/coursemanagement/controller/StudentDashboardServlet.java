package com.coursemanagement.controller;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.dao.EnrollmentDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {
    private CourseDAO courseDAO;
    private EnrollmentDAO enrollmentDAO;

    @Override
    public void init() {
        courseDAO = new CourseDAO();
        enrollmentDAO = new EnrollmentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null || user.getUserType() != User.UserType.STUDENT) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {
            List<Course> availableCourses = courseDAO.getAvailableCourseForStudent(user.getId());
            List<Course> enrolledCourses = enrollmentDAO.getStudentCourses(user.getId());

            // Move session messages to request scope so they show once
            if (session.getAttribute("message") != null) {
                request.setAttribute("message", session.getAttribute("message"));
                session.removeAttribute("message");
            }
            if (session.getAttribute("error") != null) {
                request.setAttribute("error", session.getAttribute("error"));
                session.removeAttribute("error");
            }

            request.setAttribute("availableCourses", availableCourses);
            request.setAttribute("enrolledCourses", enrolledCourses);
            request.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred while loading your dashboard.");
            request.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(request, response);
        }
    }
}
