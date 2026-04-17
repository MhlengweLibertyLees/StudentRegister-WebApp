<%-- 
    Document   : index
    Created on : 17 Apr 2026, 1:22:13 PM
    Author     : Liberty Chauke
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Student Management System</title>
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
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 16px;
        }

        .dashboard {
            max-width: 1200px;
            width: 100%;
            background: white;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            overflow: hidden;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #991b1b;
            margin-bottom: 8px;
            font-size: 1.8rem;
            font-weight: 600;
        }

        .subtitle {
            text-align: center;
            color: #4b5563;
            margin-bottom: 24px;
            font-size: 0.9rem;
            border-bottom: 1px solid #e5e7eb;
            padding-bottom: 16px;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .card {
            background: #f9fafb;
            border-radius: 10px;
            padding: 18px 12px;
            transition: all 0.2s ease;
            text-align: center;
            text-decoration: none;
            color: #1f2937;
            display: block;
            border: 1px solid #e5e7eb;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
            background: white;
            border-color: #d1d5db;
        }

        .card h3 {
            font-size: 1.2rem;
            margin-bottom: 8px;
            color: #b91c1c;
            font-weight: 600;
        }

        .card p {
            color: #6b7280;
            font-size: 0.85rem;
            line-height: 1.3;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            padding-top: 12px;
            border-top: 1px solid #e5e7eb;
            color: #9ca3af;
            font-size: 0.75rem;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .dashboard {
                padding: 16px;
            }
            h1 {
                font-size: 1.5rem;
            }
            .subtitle {
                font-size: 0.8rem;
                margin-bottom: 20px;
            }
            .grid {
                gap: 12px;
            }
            .card {
                padding: 14px 10px;
            }
            .card h3 {
                font-size: 1rem;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 12px;
            }
            .dashboard {
                padding: 12px;
            }
            h1 {
                font-size: 1.3rem;
            }
            .card h3 {
                font-size: 0.95rem;
            }
            .card p {
                font-size: 0.75rem;
            }
        }

        /* Touch-friendly */
        @media (hover: none) and (pointer: coarse) {
            .card {
                padding: 14px 10px;
            }
            .card:active {
                background-color: #f3f4f6;
                transform: scale(0.98);
            }
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <h1>Student Management System</h1>
        <div class="subtitle">Manage courses, students, and enrollments</div>

        <div class="grid">
            <a href="${pageContext.request.contextPath}/RegisterStudent" class="card">
                <h3>Register Student</h3>
                <p>Add a new student to the system</p>
            </a>

            <a href="${pageContext.request.contextPath}/RegisterCourse" class="card">
                <h3>Register Course</h3>
                <p>Create a new course offering</p>
            </a>

            <a href="${pageContext.request.contextPath}/SearchStudentServlet" class="card">
                <h3>Search Student</h3>
                <p>Find student by ID or name</p>
            </a>

            <a href="${pageContext.request.contextPath}/ViewAllServlet" class="card">
                <h3>View All Students</h3>
                <p>Display complete student list</p>
            </a>

            <a href="${pageContext.request.contextPath}/ViewByCourseServlet" class="card">
                <h3>View by Course</h3>
                <p>List students enrolled in a specific course</p>
            </a>
        </div>

        <div class="footer">
            Student Registration System | © 2026
        </div>
    </div>
</body>
</html>