package com.coursemanagement.controller;

import java.io.IOException;
import java.util.List;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/teacher/dashboard")
public class TeacherDashboardServlet extends HttpServlet {
    private CourseDAO courseDAO;

    @Override
    public void init() {
        courseDAO = new CourseDAO();
    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(true);
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != User.UserType.TEACHER) {
            response.sendRedirect("../login");
            return;
        }

        List<Course> courses = courseDAO.getCourseByTeacher(user.getId());
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("/WEB-INF/views/teacher/dashboard.jsp").forward(request, response);
    }
}
