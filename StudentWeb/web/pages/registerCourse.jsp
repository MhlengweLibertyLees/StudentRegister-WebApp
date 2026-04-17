<%-- 
    Document   : registerCourse
    Created on : 17 Apr 2026, 12:21:10 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Register Course</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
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
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            padding: 20px;
            position: relative;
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
            transition: 0.2s;
        }
        .back-btn:hover {
            background: #1f2937;
        }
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
        input, button {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 14px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 0.9rem;
        }
        input:focus {
            outline: none;
            border-color: #b91c1c;
            box-shadow: 0 0 0 2px rgba(185,28,28,0.1);
        }
        button {
            background: #b91c1c;
            color: white;
            font-weight: 600;
            border: none;
            cursor: pointer;
            margin-bottom: 0;
            transition: 0.2s;
        }
        button:hover {
            background: #991b1b;
        }
        .alert-success, .alert-error {
            padding: 8px 12px;
            border-radius: 6px;
            font-size: 0.8rem;
            margin-bottom: 16px;
        }
        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border-left: 3px solid #10b981;
        }
        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border-left: 3px solid #dc2626;
        }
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
        <h2>Register New Course</h2>
        <% String msg = (String) request.getAttribute("message");
           String msgType = (String) request.getAttribute("msgType");
           if (msg != null) { %>
            <div class="alert-<%= msgType %>"><%= msg %></div>
        <% } %>
        <div class="card">
            <form method="post" action="${pageContext.request.contextPath}/RegisterCourse">
                <label>Course Name</label>
                <input type="text" name="courseName" placeholder="e.g. Computer Science" required>
                <label>Course Code</label>
                <input type="text" name="courseCode" placeholder="e.g. CS101" required>
                <label>Duration (years)</label>
                <input type="number" name="duration" placeholder="3" min="1" max="10" required>
                <button type="submit">Register Course</button>
            </form>
        </div>
    </div>
</body>
</html>