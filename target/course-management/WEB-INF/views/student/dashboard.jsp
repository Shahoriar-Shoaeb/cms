<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Student Dashboard</title>
    <meta charset="UTF-8">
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
        }

        .dashboard-header h3 {
            color: #2d3748;
            font-weight: 700;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .alert {
            border: none;
            border-radius: 12px;
            padding: 1rem 1.25rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideDown 0.3s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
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

        .section-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .section-header {
            background: linear-gradient(135deg, #2d3748 0%, #1a202c 100%);
            color: white;
            padding: 1.25rem 1.5rem;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .section-header-title {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .course-count {
            background: rgba(255, 255, 255, 0.2);
            padding: 0.35rem 0.9rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .section-body {
            padding: 1.5rem;
        }

        .course-item {
            background: white;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 1.25rem;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .course-item:hover {
            border-color: #2d3748;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transform: translateY(-2px);
        }

        .course-item.expanded {
            border-color: #2d3748;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        .course-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            cursor: pointer;
        }

        .course-title {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            flex: 1;
        }

        .course-code {
            background: #2d3748;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.9rem;
        }

        .course-name {
            color: #2d3748;
            font-weight: 600;
            font-size: 1.05rem;
            margin: 0;
        }

        .expand-icon {
            color: #718096;
            transition: transform 0.3s ease;
            font-size: 1.2rem;
        }

        .course-item.expanded .expand-icon {
            transform: rotate(180deg);
        }

        .course-details {
            display: none;
            padding-top: 1rem;
            margin-top: 1rem;
            border-top: 2px solid #e2e8f0;
            animation: expandDown 0.3s ease-out;
        }

        .course-item.expanded .course-details {
            display: block;
        }

        @keyframes expandDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .course-info-row {
            display: flex;
            gap: 2rem;
            margin-bottom: 1rem;
            flex-wrap: wrap;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: #4a5568;
            font-size: 0.95rem;
        }

        .info-item i {
            color: #718096;
        }

        .info-label {
            font-weight: 600;
            color: #2d3748;
        }

        .course-description {
            color: #4a5568;
            line-height: 1.6;
            margin-bottom: 1rem;
            padding: 1rem;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .btn-enroll {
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
        }

        .btn-enroll:hover {
            background: #1a202c;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(45, 55, 72, 0.3);
        }

        .enrolled-badge {
            background: #d4edda;
            color: #155724;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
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

        .empty-state h5 {
            color: #4a5568;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        @media (max-width: 768px) {
            .course-header-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.75rem;
            }

            .course-title {
                flex-direction: column;
                align-items: flex-start;
                width: 100%;
            }

            .expand-icon {
                align-self: flex-end;
            }

            .course-info-row {
                flex-direction: column;
                gap: 0.75rem;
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
                    <i class="fas fa-user-graduate"></i> Welcome, ${user.firstName} (Student)
                </span>
                <a href="../logout" class="btn btn-outline-light btn-sm">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container my-4">
        <div class="dashboard-header">
            <h3><i class="fas fa-th-large"></i> Student Dashboard</h3>
        </div>

        <c:if test="${not empty message}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                <span>${message}</span>
                <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle"></i>
                <span>${error}</span>
                <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="row g-4">
            <!-- Available Courses -->
            <div class="col-lg-6">
                <div class="section-card">
                    <div class="section-header">
                        <div class="section-header-title">
                            <i class="fas fa-book"></i>
                            Available Courses
                        </div>
                        <span class="course-count">${availableCourses.size()} Courses</span>
                    </div>
                    <div class="section-body">
                        <c:choose>
                            <c:when test="${empty availableCourses}">
                                <div class="empty-state">
                                    <i class="fas fa-inbox"></i>
                                    <h5>No Available Courses</h5>
                                    <p>There are no courses available for enrollment at the moment.</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="course" items="${availableCourses}" varStatus="status">
                                    <div class="course-item" onclick="toggleCourse('available-${status.index}')">
                                        <div class="course-header-row">
                                            <div class="course-title">
                                                <span class="course-code">${course.courseCode}</span>
                                                <h6 class="course-name">${course.courseName}</h6>
                                            </div>
                                            <i class="fas fa-chevron-down expand-icon"></i>
                                        </div>
                                        <div class="course-details" id="available-${status.index}">
                                            <c:if test="${not empty course.description}">
                                                <div class="course-description">
                                                    <strong><i class="fas fa-info-circle"></i> Description:</strong><br>
                                                    ${course.description}
                                                </div>
                                            </c:if>
                                            <div class="course-info-row">
                                                <div class="info-item">
                                                    <i class="fas fa-chalkboard-teacher"></i>
                                                    <span><span class="info-label">Teacher:</span> ${course.teacherName}</span>
                                                </div>
                                                <div class="info-item">
                                                    <i class="fas fa-star"></i>
                                                    <span><span class="info-label">Credits:</span> ${course.credits}</span>
                                                </div>
                                            </div>
                                            <form action="enroll" method="post" class="d-inline" onclick="event.stopPropagation()">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <button type="submit" class="btn-enroll">
                                                    <i class="fas fa-plus-circle"></i> Enroll Now
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>

            <!-- Enrolled Courses -->
            <div class="col-lg-6">
                <div class="section-card">
                    <div class="section-header">
                        <div class="section-header-title">
                            <i class="fas fa-check-circle"></i>
                            My Enrolled Courses
                        </div>
                        <span class="course-count">${enrolledCourses.size()} Enrolled</span>
                    </div>
                    <div class="section-body">
                        <c:choose>
                            <c:when test="${empty enrolledCourses}">
                                <div class="empty-state">
                                    <i class="fas fa-bookmark"></i>
                                    <h5>No Enrolled Courses</h5>
                                    <p>You haven't enrolled in any courses yet. Browse available courses to get started!</p>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="course" items="${enrolledCourses}" varStatus="status">
                                    <div class="course-item" onclick="toggleCourse('enrolled-${status.index}')">
                                        <div class="course-header-row">
                                            <div class="course-title">
                                                <span class="course-code">${course.courseCode}</span>
                                                <h6 class="course-name">${course.courseName}</h6>
                                            </div>
                                            <i class="fas fa-chevron-down expand-icon"></i>
                                        </div>
                                        <div class="course-details" id="enrolled-${status.index}">
                                            <c:if test="${not empty course.description}">
                                                <div class="course-description">
                                                    <strong><i class="fas fa-info-circle"></i> Description:</strong><br>
                                                    ${course.description}
                                                </div>
                                            </c:if>
                                            <div class="course-info-row">
                                                <div class="info-item">
                                                    <i class="fas fa-chalkboard-teacher"></i>
                                                    <span><span class="info-label">Teacher:</span> ${course.teacherName}</span>
                                                </div>
                                                <div class="info-item">
                                                    <i class="fas fa-star"></i>
                                                    <span><span class="info-label">Credits:</span> ${course.credits}</span>
                                                </div>
                                            </div>
                                            <span class="enrolled-badge">
                                                <i class="fas fa-check"></i> Enrolled
                                            </span>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleCourse(courseId) {
            const courseItem = document.getElementById(courseId).parentElement;
            const allCourses = document.querySelectorAll('.course-item');
            
            // Close other courses
            allCourses.forEach(item => {
                if (item !== courseItem && item.classList.contains('expanded')) {
                    item.classList.remove('expanded');
                }
            });
            
            // Toggle current course
            courseItem.classList.toggle('expanded');
        }
    </script>
</body>
</html>