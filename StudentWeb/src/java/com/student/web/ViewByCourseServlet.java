package com.student.web;

import com.student.entity.Course;
import com.student.entity.Student;
import com.student.session.CourseFacadeLocal;
import com.student.session.StudentFacadeLocal;
import java.io.IOException;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewByCourse")
public class ViewByCourseServlet extends HttpServlet {

    @EJB
    private StudentFacadeLocal studentFacade;

    @EJB
    private CourseFacadeLocal courseFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Course> courses = courseFacade.findAll();
        request.setAttribute("courses", courses);

        String courseCode = request.getParameter("courseCode");
        if (courseCode != null && !courseCode.isEmpty()) {
            List<Student> students = studentFacade.findByCourse(courseCode);
            request.setAttribute("students", students);
            request.setAttribute("selectedCourse", courseCode);
        }

        request.getRequestDispatcher("/pages/viewByCourse.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
