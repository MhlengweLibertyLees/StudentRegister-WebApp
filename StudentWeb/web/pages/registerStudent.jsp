<%-- 
    Document   : registerStudent
    Created on : 17 Apr 2026, 12:21:57 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.student.entity.Course, java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Register Student</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #b91c1c 0%, #1a1a1a 100%);
            min-height: 100vh;
            padding: 16px;
        }
        .container {
            max-width: 500px;
            margin: 0 auto;
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }
        .back-btn {
            display: inline-block;
            background: #374151;
            color: white;
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin-bottom: 12px;
        }
        .back-btn:hover { background: #1f2937; }
        h2 {
            color: #991b1b;
            font-size: 1.4rem;
            margin-bottom: 16px;
            border-left: 4px solid #b91c1c;
            padding-left: 12px;
        }
        .card {
            background: #f9f9f9;
            border-radius: 10px;
            padding: 16px;
            margin-top: 12px;
        }
        label {
            display: block;
            font-weight: 600;
            font-size: 0.85rem;
            margin-bottom: 4px;
            color: #333;
        }
        input, select, button {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 0.9rem;
        }
        input:focus, select:focus {
            outline: none;
            border-color: #b91c1c;
        }
        button {
            background: #b91c1c;
            color: white;
            font-weight: 600;
            border: none;
            cursor: pointer;
            margin-bottom: 0;
        }
        button:hover { background: #991b1b; }
        .alert-success, .alert-error {
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin-bottom: 16px;
        }
        .alert-success { background: #d1fae5; color: #065f46; border-left: 3px solid #10b981; }
        .alert-error { background: #fee2e2; color: #991b1b; border-left: 3px solid #dc2626; }
        .warning {
            background: #ffedd5;
            color: #7c2d12;
            padding: 8px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin-top: 12px;
            text-align: center;
        }
        .warning a { color: #b91c1c; text-decoration: underline; }
        @media (max-width: 480px) {
            body { padding: 12px; }
            .container { padding: 14px; }
            h2 { font-size: 1.2rem; }
            .card { padding: 12px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="${pageContext.request.contextPath}/" class="back-btn">← Back to Dashboard</a>
        <h2>Register New Student</h2>
        <% String msg = (String) request.getAttribute("message");
           String msgType = (String) request.getAttribute("msgType");
           if (msg != null) { %>
            <div class="alert-<%= msgType %>"><%= msg %></div>
        <% } %>
        <div class="card">
            <form method="post" action="${pageContext.request.contextPath}/RegisterStudent">
                <label>Student Number</label>
                <input type="text" name="studentNumber" placeholder="STU001" required>
                <label>First Name</label>
                <input type="text" name="name" placeholder="First name" required>
                <label>Surname</label>
                <input type="text" name="surname" placeholder="Surname" required>
                <label>Age</label>
                <input type="number" name="age" placeholder="21" min="16" max="80" required>
                <label>Gender</label>
                <select name="gender" required>
                    <option value="">-- Select --</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
                <label>Course</label>
                <select name="courseCode" required>
                    <option value="">-- Select Course --</option>
                    <% List<Course> courses = (List<Course>) request.getAttribute("courses");
                       if (courses != null) {
                           for (Course c : courses) { %>
                            <option value="<%= c.getCourseCode() %>"><%= c.getCourseCode() %> - <%= c.getCourseName() %></option>
                    <% } } %>
                </select>
                <button type="submit">Register Student</button>
            </form>
            <% if (courses == null || courses.isEmpty()) { %>
                <div class="warning">No courses available. <a href="${pageContext.request.contextPath}/RegisterCourse">Register a course</a> first.</div>
            <% } %>
        </div>
    </div>
</body>
</html>