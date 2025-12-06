<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Course Management System</title>
    <meta http-equiv="refresh" content="3;url=login">
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
        }
        .container {
            text-align: center;
            background: rgba(255,255,255,0.1);
            padding: 2rem;
            border-radius: 10px;
            backdrop-filter: blur(10px);
        }
        .demo-accounts {
            margin-top: 2rem;
            text-align: left;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Course Management System</h1>
        <p>Redirecting to login page in 3 seconds...</p>
        <a href="login" style="color: white; text-decoration: underline;">Click here if not redirected</a>
        
        <div class="demo-accounts">
            <h3>Demo Accounts:</h3>
            <p><strong>Admin:</strong> admin / admin123</p>
            <p><strong>Teacher:</strong> teacher1 / teacher123</p>
            <p><strong>Student:</strong> student1 / student123</p>
        </div>
    </div>
</body>
</html>