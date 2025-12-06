<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
</html>
