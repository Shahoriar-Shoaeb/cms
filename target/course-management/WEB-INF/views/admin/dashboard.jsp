<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8f9fa;
            min-height: 100vh;
        }

        .navbar {
            background: linear-gradient(135deg, #2d3748 0%, #1a202c 100%) !important;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 1rem 0;
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: white !important;
        }

        .navbar-text {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 500;
        }

        .nav-link {
            color: white !important;
            font-weight: 500;
            padding: 0.5rem 1rem !important;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .nav-link:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .dashboard-header {
            background: white;
            padding: 2rem;
            margin-bottom: 2rem;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .dashboard-header h2 {
            color: #2d3748;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .btn-action {
            padding: 1rem 1.5rem;
            border-radius: 12px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            border: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .btn-add-course {
            background: linear-gradient(135deg, #2d3748, #1a202c);
            color: white;
        }

        .btn-add-course:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(45, 55, 72, 0.4);
            color: white;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 2rem;
            overflow: hidden;
        }

        .card-header {
            background: linear-gradient(135deg, #2d3748, #1a202c);
            color: white;
            padding: 1.25rem 1.5rem;
            border: none;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .card-header h5 {
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .card-body {
            padding: 1.5rem;
        }

        .form-label {
            color: #4a5568;
            font-weight: 600;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
        }

        .form-control, .form-select {
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            padding: 0.75rem;
            transition: all 0.3s ease;
            background: #f7fafc;
        }

        .form-control:focus, .form-select:focus {
            border-color: #2d3748;
            background: white;
            box-shadow: 0 0 0 4px rgba(45, 55, 72, 0.1);
        }

        .btn-primary {
            background: linear-gradient(135deg, #2d3748, #1a202c);
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(45, 55, 72, 0.4);
        }

        .btn-close-form {
            background: #e2e8f0;
            color: #4a5568;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-close-form:hover {
            background: #cbd5e0;
        }

        .table {
            margin: 0;
        }

        .table thead th {
            background: #f8f9fa;
            color: #2d3748;
            font-weight: 600;
            border: none;
            padding: 1rem;
            font-size: 0.9rem;
        }

        .table tbody td {
            padding: 1rem;
            vertical-align: middle;
            border-color: #e2e8f0;
            color: #4a5568;
        }

        .table-striped tbody tr:nth-of-type(odd) {
            background-color: #f8f9fa;
        }

        .alert {
            border: none;
            border-radius: 12px;
            padding: 1rem 1.25rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border-left: 4px solid #28a745;
        }

        .alert-danger {
            background: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }

        #addCourseForm {
            display: none;
            animation: slideDown 0.3s ease-out;
        }

        #addCourseForm.show {
            display: block;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #718096;
        }

        .empty-state i {
            font-size: 3rem;
            color: #cbd5e0;
            margin-bottom: 1rem;
        }

        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .stat-icon.courses {
            background: linear-gradient(135deg, #2d3748, #1a202c);
            color: white;
        }

        .stat-icon.teachers {
            background: linear-gradient(135deg, #4a5568, #2d3748);
            color: white;
        }

        .stat-info h3 {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2d3748;
            margin: 0;
        }

        .stat-info p {
            color: #718096;
            font-size: 0.9rem;
            margin: 0;
        }

        @media (max-width: 768px) {
            .action-buttons {
                flex-direction: column;
            }

            .stats-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">
                <i class="fas fa-graduation-cap"></i>
                Course Management System
            </a>
            <div class="navbar-nav ms-auto">
                <span class="navbar-text me-3">
                    <i class="fas fa-user-shield"></i> Welcome, ${user.firstName} (Admin)
                </span>
                <a class="nav-link" href="../logout">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="dashboard-header">
            <h2><i class="fas fa-chart-line"></i> Admin Dashboard</h2>
        </div>

        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                <span>${message}</span>
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
            </div>
        </c:if>

        <div class="stats-cards">
            <div class="stat-card">
                <div class="stat-icon courses">
                    <i class="fas fa-book"></i>
                </div>
                <div class="stat-info">
                    <h3>${courses.size()}</h3>
                    <p>Total Courses</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon teachers">
                    <i class="fas fa-chalkboard-teacher"></i>
                </div>
                <div class="stat-info">
                    <h3>${teachers.size()}</h3>
                    <p>Total Teachers</p>
                </div>
            </div>
        </div>

        <div class="action-buttons">
            <button class="btn btn-action btn-add-course" onclick="toggleAddCourseForm()">
                <i class="fas fa-plus-circle"></i> Add New Course
            </button>
        </div>

        <div id="addCourseForm">
            <div class="card">
                <div class="card-header">
                    <h5><i class="fas fa-plus"></i> Add New Course</h5>
                    <button class="btn-close-form" onclick="toggleAddCourseForm()">
                        <i class="fas fa-times"></i> Close
                    </button>
                </div>
                <div class="card-body">
                    <form action="dashboard" method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="courseCode" class="form-label">
                                    <i class="fas fa-hashtag"></i> Course Code
                                </label>
                                <input type="text" class="form-control" id="courseCode" name="courseCode" placeholder="e.g., CSE101" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="credits" class="form-label">
                                    <i class="fas fa-star"></i> Credits
                                </label>
                                <input type="number" class="form-control" id="credits" name="credits" min="1" max="5" placeholder="1-5" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="courseName" class="form-label">
                                <i class="fas fa-book"></i> Course Name
                            </label>
                            <input type="text" class="form-control" id="courseName" name="courseName" placeholder="Enter course name" required>
                        </div>
                        <div class="mb-3">
                            <label for="description" class="form-label">
                                <i class="fas fa-align-left"></i> Description
                            </label>
                            <textarea class="form-control" id="description" name="description" rows="3" placeholder="Enter course description"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="teacherId" class="form-label">
                                <i class="fas fa-user-tie"></i> Assign Teacher
                            </label>
                            <select class="form-select" id="teacherId" name="teacherId" required>
                                <option value="">Select Teacher</option>
                                <c:forEach var="teacher" items="${teachers}">
                                    <option value="${teacher.id}">${teacher.firstName} ${teacher.lastName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Add Course
                            </button>
                            <button type="button" class="btn btn-close-form" onclick="toggleAddCourseForm()">
                                Cancel
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h5><i class="fas fa-list"></i> All Courses</h5>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty courses}">
                        <div class="empty-state">
                            <i class="fas fa-book-open"></i>
                            <h5>No courses yet</h5>
                            <p>Click "Add New Course" to create your first course</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th><i class="fas fa-hashtag"></i> Code</th>
                                        <th><i class="fas fa-book"></i> Name</th>
                                        <th><i class="fas fa-user-tie"></i> Teacher</th>
                                        <th><i class="fas fa-star"></i> Credits</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="course" items="${courses}">
                                        <tr>
                                            <td><strong>${course.courseCode}</strong></td>
                                            <td>${course.courseName}</td>
                                            <td>${course.teacherName}</td>
                                            <td>${course.credits}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleAddCourseForm() {
            const form = document.getElementById('addCourseForm');
            form.classList.toggle('show');
            
            if (form.classList.contains('show')) {
                form.scrollIntoView({ behavior: 'smooth', block: 'start' });
            }
        }
    </script>
</body>
</html>