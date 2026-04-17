<%-- 
    Document   : viewAll
    Created on : 17 Apr 2026, 12:23:31 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.student.entity.Student, java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>All Students</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #b91c1c 0%, #1a1a1a 100%);
            min-height: 100vh;
            padding: 16px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: #fff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            overflow-x: auto;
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
            padding: 12px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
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
        }
        .badge {
            background: #e5e7eb;
            padding: 2px 6px;
            border-radius: 20px;
            font-family: monospace;
            font-size: 0.8rem;
        }
        .no-data {
            text-align: center;
            padding: 24px;
            color: #6b7280;
            font-style: italic;
        }
        .total {
            margin-top: 12px;
            font-size: 0.8rem;
            text-align: right;
            color: #4b5563;
        }
        @media (max-width: 640px) {
            table, thead, tbody, th, td, tr { display: block; }
            thead { display: none; }
            tr {
                margin-bottom: 10px;
                border: 1px solid #e5e7eb;
                border-radius: 8px;
                padding: 8px;
                background: white;
            }
            td {
                display: flex;
                justify-content: space-between;
                padding: 6px;
                border-bottom: none;
                font-size: 0.8rem;
            }
            td:before {
                content: attr(data-label);
                font-weight: 600;
                width: 40%;
                color: #374151;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="${pageContext.request.contextPath}/" class="back-btn">← Back to Dashboard</a>
        <h2>All Students</h2>
        <div class="card">
            <% List<Student> students = (List<Student>) request.getAttribute("students");
               if (students == null || students.isEmpty()) { %>
                <div class="no-data">No students registered yet.</div>
            <% } else { %>
                <table>
                    <thead>
                        <tr><th>Student #</th><th>Name</th><th>Surname</th><th>Age</th><th>Gender</th><th>Course</th><th>Duration</th></tr>
                    </thead>
                    <tbody>
                        <% for (Student s : students) { %>
                        <tr>
                            <td data-label="Student #"><span class="badge"><%= s.getStudentNumber() %></span></td>
                            <td data-label="Name"><%= s.getName() %></td>
                            <td data-label="Surname"><%= s.getSurname() %></td>
                            <td data-label="Age"><%= s.getAge() %></td>
                            <td data-label="Gender"><%= s.getGender() %></td>
                            <td data-label="Course"><%= s.getCourse().getCourseCode() %> - <%= s.getCourse().getCourseName() %></td>
                            <td data-label="Duration"><%= s.getCourse().getDuration() %> yr</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <div class="total">Total: <strong><%= students.size() %></strong> students</div>
            <% } %>
        </div>
    </div>
</body>
</html>