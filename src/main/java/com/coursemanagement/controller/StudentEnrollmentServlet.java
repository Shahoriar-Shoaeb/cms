package com.coursemanagement.controller;

import com.coursemanagement.dao.EnrollmentDAO;
import com.coursemanagement.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/student/enroll")
public class StudentEnrollmentServlet extends HttpServlet {
    private EnrollmentDAO enrollmentDAO;

    @Override
    public void init() {
        enrollmentDAO = new EnrollmentDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null || user.getUserType() != User.UserType.STUDENT) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String courseIdParam = request.getParameter("courseId");
        if (courseIdParam == null || courseIdParam.isEmpty()) {
            session.setAttribute("error", "Invalid course selection.");
            response.sendRedirect("dashboard");
            return;
        }

        try {
            int courseId = Integer.parseInt(courseIdParam);

            if (enrollmentDAO.isStudentEnrolled(user.getId(), courseId)) {
                session.setAttribute("error", "You are already enrolled in this course.");
            } else if (enrollmentDAO.enrollStudent(user.getId(), courseId)) {
                session.setAttribute("message", "Successfully enrolled in the course!");
            } else {
                session.setAttribute("error", "Enrollment failed. Please try again later.");
            }
        } catch (NumberFormatException e) {
            session.setAttribute("error", "Invalid course ID format.");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "An error occurred while enrolling.");
        }

        response.sendRedirect("dashboard");
    }
}
