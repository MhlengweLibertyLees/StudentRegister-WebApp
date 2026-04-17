<%-- 
    Document   : searchStudent
    Created on : 17 Apr 2026, 12:22:44 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.student.entity.Student"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Search Student</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #b91c1c 0%, #1a1a1a 100%);
            min-height: 100vh;
            padding: 16px;
        }
        .container {
            max-width: 700px;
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
            font-weight: 600;
            font-size: 0.85rem;
            display: block;
            margin-bottom: 4px;
        }
        .search-group {
            display: flex;
            gap: 8px;
            align-items: flex-end;
        }
        .search-group > div:first-child { flex: 1; }
        input, button {
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 0.9rem;
        }
        input { width: 100%; }
        button {
            background: #b91c1c;
            color: white;
            font-weight: 600;
            border: none;
            cursor: pointer;
            white-space: nowrap;
        }
        button:hover { background: #991b1b; }
        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin: 12px 0;
            border-left: 3px solid #dc2626;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
            font-size: 0.85rem;
        }
        th, td {
            padding: 8px 6px;
            text-align: left;
            border-bottom: 1px solid #e5e7eb;
        }
        th {
            background: #f3f4f6;
            font-weight: 600;
            width: 35%;
        }
        .badge {
            background: #e5e7eb;
            padding: 2px 8px;
            border-radius: 20px;
            font-family: monospace;
        }
        @media (max-width: 480px) {
            .search-group { flex-direction: column; align-items: stretch; gap: 8px; }
            button { width: 100%; }
            th, td { padding: 6px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="${pageContext.request.contextPath}/" class="back-btn">← Back to Dashboard</a>
        <h2>Search Student by Number</h2>
        <div class="card">
            <form method="post" action="${pageContext.request.contextPath}/SearchStudentServlet">
                <label>Student Number</label>
                <div class="search-group">
                    <div><input type="text" name="studentNumber" placeholder="STU001" value="<%= request.getAttribute("searchNumber") != null ? request.getAttribute("searchNumber") : "" %>" required></div>
                    <div><button type="submit">Search</button></div>
                </div>
            </form>
        </div>
        <% String message = (String) request.getAttribute("message");
           Student student = (Student) request.getAttribute("student");
           if (message != null) { %>
            <div class="alert-error"><%= message %></div>
        <% }
           if (student != null) { %>
        <div class="card">
            <h3 style="color:#991b1b; margin-bottom:12px; font-size:1.1rem;">Student Details</h3>
            <table>
                <tr><th>Student Number</th><td><span class="badge"><%= student.getStudentNumber() %></span></td></tr>
                <tr><th>First Name</th><td><%= student.getName() %></td></tr>
                <tr><th>Surname</th><td><%= student.getSurname() %></td></tr>
                <tr><th>Age</th><td><%= student.getAge() %></td></tr>
                <tr><th>Gender</th><td><%= student.getGender() %></td></tr>
                <tr><th>Course</th><td><%= student.getCourse().getCourseCode() %> - <%= student.getCourse().getCourseName() %></td></tr>
                <tr><th>Duration</th><td><%= student.getCourse().getDuration() %> year(s)</td></tr>
            </table>
        </div>
        <% } %>
    </div>
</body>
</html>