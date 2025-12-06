<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
</html>
