<%-- 
    Document   : viewByCourse
    Created on : 17 Apr 2026, 12:24:35 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.student.entity.Student, com.student.entity.Course, java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>View by Course</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #b91c1c 0%, #1a1a1a 100%);
            min-height: 100vh;
            padding: 16px;
        }
        .container {
            max-width: 1000px;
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
            padding: 16px;
            margin-top: 12px;
        }
        label {
            font-weight: 600;
            font-size: 0.85rem;
            display: block;
            margin-bottom: 4px;
        }
        .filter-group {
            display: flex;
            gap: 8px;
            align-items: flex-end;
        }
        .filter-group > div:first-child { flex: 1; }
        select, button {
            padding: 8px 10px;
            border-radius: 6px;
            font-size: 0.9rem;
        }
        select {
            width: 100%;
            border: 1px solid #ccc;
        }
        button {
            background: #b91c1c;
            color: white;
            font-weight: 600;
            border: none;
            cursor: pointer;
            white-space: nowrap;
        }
        button:hover { background: #991b1b; }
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
            .filter-group { flex-direction: column; gap: 8px; align-items: stretch; }
            button { width: 100%; }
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
        <h2>View Students by Course</h2>
        <div class="card">
            <form method="post" action="${pageContext.request.contextPath}/ViewByCourseServlet">
                <label>Select Course</label>
                <div class="filter-group">
                    <div>
                        <select name="courseCode" required>
                            <option value="">-- Select a Course --</option>
                            <% List<Course> courses = (List<Course>) request.getAttribute("courses");
                               String selected = (String) request.getAttribute("selectedCourse");
                               if (courses != null) {
                                   for (Course c : courses) {
                                       String sel = (selected != null && selected.equals(c.getCourseCode())) ? "selected" : "";
                            %>
                                <option value="<%= c.getCourseCode() %>" <%= sel %>><%= c.getCourseCode() %> - <%= c.getCourseName() %></option>
                            <% } } %>
                        </select>
                    </div>
                    <div><button type="submit">Filter</button></div>
                </div>
            </form>
        </div>
        <% List<Student> students = (List<Student>) request.getAttribute("students");
           if (students != null) { %>
        <div class="card">
            <% if (students.isEmpty()) { %>
                <div class="no-data">No students found for this course.</div>
            <% } else { %>
                <table>
                    <thead><tr><th>Student #</th><th>Name</th><th>Surname</th><th>Age</th><th>Gender</th><th>Course</th></tr></thead>
                    <tbody>
                        <% for (Student s : students) { %>
                        <tr>
                            <td data-label="Student #"><span class="badge"><%= s.getStudentNumber() %></span></td>
                            <td data-label="Name"><%= s.getName() %></td>
                            <td data-label="Surname"><%= s.getSurname() %></td>
                            <td data-label="Age"><%= s.getAge() %></td>
                            <td data-label="Gender"><%= s.getGender() %></td>
                            <td data-label="Course"><%= s.getCourse().getCourseCode() %> - <%= s.getCourse().getCourseName() %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
                <div class="total">Students: <strong><%= students.size() %></strong></div>
            <% } %>
        </div>
        <% } %>
    </div>
</body>
</html>