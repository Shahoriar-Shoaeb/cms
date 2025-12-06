<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Student Dashboard</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">Course Management</a>
        <div class="navbar-nav ms-auto">
            <span class="navbar-text text-white me-3">Welcome, ${user.firstName} (Student)</span>
            <a href="../logout" class="btn btn-outline-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container my-4">
    <h3 class="fw-semibold mb-4">Student Dashboard</h3>

    <c:if test="${not empty message}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4">
        <!-- Available Courses -->
        <div class="col-md-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-primary text-white fw-semibold">Available Courses</div>
                <div class="card-body">
                    <c:if test="${empty availableCourses}">
                        <p class="text-muted">No available courses for enrollment.</p>
                    </c:if>
                    <c:forEach var="course" items="${availableCourses}">
                        <div class="border rounded p-3 mb-3 bg-white">
                            <h6 class="fw-bold">${course.courseCode} - ${course.courseName}</h6>
                            <p class="mb-1 text-muted small">${course.description}</p>
                            <p class="text-secondary small mb-2">
                                Teacher: ${course.teacherName} | Credits: ${course.credits}
                            </p>
                            <form action="enroll" method="post" class="d-inline">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <button class="btn btn-sm btn-primary">Enroll</button>
                            </form>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>

        <!-- Enrolled Courses -->
        <div class="col-md-6">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-header bg-success text-white fw-semibold">My Enrolled Courses</div>
                <div class="card-body">
                    <c:if test="${empty enrolledCourses}">
                        <p class="text-muted">You are not enrolled in any courses yet.</p>
                    </c:if>
                    <c:forEach var="course" items="${enrolledCourses}">
                        <div class="border rounded p-3 mb-3 bg-white">
                            <h6 class="fw-bold">${course.courseCode} - ${course.courseName}</h6>
                            <p class="mb-1 text-muted small">${course.description}</p>
                            <p class="text-secondary small">
                                Teacher: ${course.teacherName} | Credits: ${course.credits}
                            </p>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
