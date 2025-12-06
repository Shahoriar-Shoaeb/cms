package com.coursemanagement.controller;

import java.io.IOException;
import java.util.List;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.dao.UserDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private CourseDAO courseDAO;
    private UserDAO userDAO;

    @Override
    public void init() {
        courseDAO = new CourseDAO();
        userDAO = new UserDAO();
    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(true);
        User user = (User) session.getAttribute("user");

        if (user == null || user.getUserType() != User.UserType.ADMIN) {
            response.sendRedirect("../login");
            return;
        }

        List<Course> courses = courseDAO.getAllCourses();
        List<User> teachers = userDAO.getAllTeachers();

        request.setAttribute("courses", courses);
        request.setAttribute("teachers", teachers);
        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String courseCode = request.getParameter("courseCode");
        String courseName = request.getParameter("courseName");
        String description = request.getParameter("description");
        int credits = Integer.parseInt(request.getParameter("credits"));
        int teacherId = Integer.parseInt(request.getParameter("teacherId"));

        Course course = new Course(courseCode, courseName, description, credits, teacherId);
        boolean success = courseDAO.addCourse(course);

        if (success) {
            request.setAttribute("message", "Course added successfully!");
        } else {
            request.setAttribute("error", "Failed to add course. Course code might already exist.");
        }

        doGet(request, response);
    }
}
