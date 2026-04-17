package com.student.web;

import com.student.entity.Course;
import com.student.session.CourseFacadeLocal;
import java.io.IOException;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterCourse")
public class RegisterCourseServlet extends HttpServlet {

    @EJB
    private CourseFacadeLocal courseFacade;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String courseName = request.getParameter("courseName").trim();
        String courseCode = request.getParameter("courseCode").trim().toUpperCase();
        String durationStr = request.getParameter("duration").trim();

        String message;
        String type;

        try {
            // Check duplicate
            if (courseFacade.findByCourseCode(courseCode) != null) {
                message = "Course code " + courseCode + " already exists.";
                type = "error";
            } else {
                Course course = new Course();
                course.setCourseName(courseName);
                course.setCourseCode(courseCode);
                course.setDuration(Integer.parseInt(durationStr));
                courseFacade.create(course);
                message = "Course '" + courseName + "' registered successfully!";
                type = "success";
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            type = "error";
        }

        request.setAttribute("message", message);
        request.setAttribute("msgType", type);
        request.getRequestDispatcher("/pages/registerCourse.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/pages/registerCourse.jsp").forward(request, response);
    }
}
