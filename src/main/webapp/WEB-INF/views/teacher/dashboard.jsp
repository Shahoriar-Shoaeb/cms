<!-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Teacher Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">Course Management</a>
        <div class="d-flex">
            <span class="navbar-text text-white me-3">
                Welcome, ${user.firstName} (Teacher)
            </span>
            <a href="../logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <div class="mb-4 text-center">
        <h2 class="fw-semibold">My Courses</h2>
        <p class="text-muted">Manage your courses and view enrolled students</p>
    </div>

    <c:if test="${empty courses}">
        <div class="alert alert-info text-center shadow-sm">
            You haven’t created any courses yet.
        </div>
    </c:if>

    <c:if test="${not empty courses}">
        <div class="row g-4">
            <c:forEach var="course" items="${courses}">
                <div class="col-md-4">
                    <div class="card shadow-sm border-0 rounded-4 h-100">
                        <div class="card-body">
                            <h5 class="card-title fw-semibold">${course.courseCode}</h5>
                            <p class="card-text text-muted mb-3">${course.courseName}</p>
                            <a href="course-students?courseId=${course.id}" 
                               class="btn btn-primary btn-sm rounded-pill px-3">
                                View Enrolled Students
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>
</div>

</body>
</html> -->


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Teacher Dashboard</title>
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

        .dashboard-header {
            background: white;
            padding: 2.5rem 2rem;
            margin-bottom: 2rem;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            text-align: center;
        }

        .dashboard-header h2 {
            color: #2d3748;
            font-weight: 700;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
        }

        .dashboard-header p {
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

        .alert-info {
            background: #e6f3ff;
            color: #1a5490;
            border-left: 4px solid #4299e1;
        }

        .course-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            border: 2px solid transparent;
            height: 100%;
            overflow: hidden;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            border-color: #2d3748;
        }

        .course-card-header {
            background: linear-gradient(135deg, #2d3748 0%, #1a202c 100%);
            padding: 1.5rem;
            color: white;
        }

        .course-code {
            font-size: 1.3rem;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .course-card-body {
            padding: 1.5rem;
        }

        .course-name {
            color: #4a5568;
            font-size: 1rem;
            margin-bottom: 1.5rem;
            min-height: 3rem;
        }

        .btn-view-students {
            background: #2d3748;
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            font-weight: 600;
            width: 100%;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-view-students:hover {
            background: #1a202c;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(45, 55, 72, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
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

        .stats-badge {
            background: rgba(255, 255, 255, 0.2);
            padding: 0.35rem 0.75rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 0.35rem;
            margin-top: 0.5rem;
        }

        @media (max-width: 768px) {
            .dashboard-header h2 {
                font-size: 1.5rem;
            }

            .course-card {
                margin-bottom: 1rem;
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
        <div class="dashboard-header">
            <h2><i class="fas fa-book-open"></i> My Courses</h2>
            <p>Manage your courses and view enrolled students</p>
        </div>

        <c:choose>
            <c:when test="${empty courses}">
                <div class="empty-state">
                    <i class="fas fa-book-open"></i>
                    <h4>No Courses Assigned Yet</h4>
                    <p>You haven't been assigned to any courses yet. Please contact the administrator.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <c:forEach var="course" items="${courses}">
                        <div class="col-md-4 col-lg-3">
                            <div class="course-card">
                                <div class="course-card-header">
                                    <h5 class="course-code">
                                        <i class="fas fa-bookmark"></i>
                                        ${course.courseCode}
                                    </h5>
                                </div>
                                <div class="course-card-body">
                                    <p class="course-name">${course.courseName}</p>
                                    <a href="course-students?courseId=${course.id}" class="btn-view-students">
                                        <i class="fas fa-users"></i>
                                        View Students
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
</body>
</html>