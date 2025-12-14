<!-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${course.courseCode} - Enrolled Students</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="dashboard">Course Management</a>
        <div class="d-flex">
            <span class="navbar-text text-white me-3">
                Welcome, ${user.firstName} (Teacher)
            </span>
            <a href="../logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <div class="text-center mb-5">
        <h3 class="fw-semibold">${course.courseCode} - ${course.courseName}</h3>
        <p class="text-muted">List of enrolled students</p>
    </div>

    <c:if test="${empty students}">
        <div class="alert alert-warning text-center shadow-sm">
            No students are enrolled in this course yet.
        </div>
    </c:if>

    <c:if test="${not empty students}">
        <div class="card shadow-sm border-0 rounded-4">
            <div class="card-body">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th scope="col">#</th>
                            <th scope="col">Student Name</th>
                            <th scope="col">Enrolled Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="student" items="${students}" varStatus="status">
                            <tr>
                                <th scope="row">${status.index + 1}</th>
                                <td>${student.studentName}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty student.enrolledAt}">
                                            ${student.enrolledAt}
                                        </c:when>
                                        <c:otherwise>
                                            -
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </c:if>

    <div class="text-center mt-4">
        <a href="dashboard" class="btn btn-secondary rounded-pill px-4">← Back to Dashboard</a>
    </div>
</div>

</body>
</html> -->


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${course.courseCode} - Enrolled Students</title>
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

        .btn-outline-light {
            border: 2px solid white;
            font-weight: 600;
            padding: 0.5rem 1.5rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .btn-outline-light:hover {
            background: white;
            color: #2d3748;
            transform: translateY(-2px);
        }

        .course-header {
            background: white;
            padding: 2.5rem 2rem;
            margin-bottom: 2rem;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            text-align: center;
        }

        .course-title {
            color: #2d3748;
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
        }

        .course-subtitle {
            color: #718096;
            font-size: 1.05rem;
            margin: 0;
        }

        .alert {
            border: none;
            border-radius: 12px;
            padding: 1.25rem 1.5rem;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .alert-warning {
            background: #fff8e1;
            color: #856404;
            border-left: 4px solid #ffc107;
        }

        .students-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .card-header-custom {
            background: linear-gradient(135deg, #2d3748 0%, #1a202c 100%);
            color: white;
            padding: 1.25rem 1.5rem;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .table {
            margin: 0;
        }

        .table thead th {
            background: #f8f9fa;
            color: #2d3748;
            font-weight: 600;
            border: none;
            padding: 1.25rem 1.5rem;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .table tbody td {
            padding: 1.25rem 1.5rem;
            vertical-align: middle;
            border-color: #e2e8f0;
            color: #4a5568;
        }

        .table tbody tr {
            transition: all 0.3s ease;
        }

        .table tbody tr:hover {
            background: #f8f9fa;
        }

        .student-number {
            background: #2d3748;
            color: white;
            width: 35px;
            height: 35px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 0.9rem;
        }

        .student-name {
            font-weight: 600;
            color: #2d3748;
        }

        .btn-back {
            background: #2d3748;
            color: white;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
        }

        .btn-back:hover {
            background: #1a202c;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(45, 55, 72, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
        }

        .empty-state i {
            font-size: 4rem;
            color: #cbd5e0;
            margin-bottom: 1.5rem;
        }

        .empty-state h4 {
            color: #2d3748;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            color: #718096;
            margin: 0;
        }

        .student-count {
            background: rgba(255, 255, 255, 0.2);
            padding: 0.35rem 0.9rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-left: 0.5rem;
        }

        @media (max-width: 768px) {
            .course-title {
                font-size: 1.5rem;
                flex-direction: column;
            }

            .table thead th,
            .table tbody td {
                padding: 1rem;
                font-size: 0.85rem;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="dashboard">
                <i class="fas fa-graduation-cap"></i>
                Course Management System
            </a>
            <div class="d-flex align-items-center">
                <span class="navbar-text me-3">
                    <i class="fas fa-chalkboard-teacher"></i> Welcome, ${user.firstName} (Teacher)
                </span>
                <a href="../logout" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="course-header">
            <h3 class="course-title">
                <i class="fas fa-book"></i>
                ${course.courseCode} - ${course.courseName}
            </h3>
            <p class="course-subtitle">List of enrolled students</p>
        </div>

        <c:choose>
            <c:when test="${empty students}">
                <div class="students-card">
                    <div class="empty-state">
                        <i class="fas fa-user-slash"></i>
                        <h4>No Students Enrolled</h4>
                        <p>No students have enrolled in this course yet.</p>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <div class="students-card">
                    <div class="card-header-custom">
                        <i class="fas fa-users"></i>
                        Enrolled Students
                        <span class="student-count">${students.size()} Students</span>
                    </div>
                    <div class="table-responsive">
                        <table class="table mb-0">
                            <thead>
                                <tr>
                                    <th style="width: 80px;">#</th>
                                    <th>Student Name</th>
                                    <th style="width: 200px;">Enrolled Date</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="student" items="${students}" varStatus="status">
                                    <tr>
                                        <td>
                                            <span class="student-number">${status.index + 1}</span>
                                        </td>
                                        <td>
                                            <span class="student-name">
                                                <i class="fas fa-user-graduate" style="color: #718096; margin-right: 0.5rem;"></i>
                                                ${student.studentName}
                                            </span>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty student.enrolledAt}">
                                                    <i class="fas fa-calendar-alt" style="color: #718096; margin-right: 0.5rem;"></i>
                                                    ${student.enrolledAt}
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="color: #cbd5e0;">-</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>

        <div class="text-center mt-4">
            <a href="dashboard" class="btn-back">
                <i class="fas fa-arrow-left"></i>
                Back to Dashboard
            </a>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>