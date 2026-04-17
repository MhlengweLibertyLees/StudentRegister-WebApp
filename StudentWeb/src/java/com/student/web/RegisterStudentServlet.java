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

@WebServlet("/RegisterStudent")
public class RegisterStudentServlet extends HttpServlet {

    @EJB
    private StudentFacadeLocal studentFacade;

    @EJB
    private CourseFacadeLocal courseFacade;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentNumber = request.getParameter("studentNumber").trim();
        String name          = request.getParameter("name").trim();
        String surname       = request.getParameter("surname").trim();
        String ageStr        = request.getParameter("age").trim();
        String gender        = request.getParameter("gender");
        String courseCode    = request.getParameter("courseCode");

        String message;
        String type;

        try {
            if (studentFacade.findByStudentNumber(studentNumber) != null) {
                message = "Student number " + studentNumber + " already exists.";
                type = "error";
            } else {
                Course course = courseFacade.findByCourseCode(courseCode);
                if (course == null) {
                    message = "Selected course not found.";
                    type = "error";
                } else {
                    Student s = new Student();
                    s.setStudentNumber(studentNumber);
                    s.setName(name);
                    s.setSurname(surname);
                    s.setAge(Integer.parseInt(ageStr));
                    s.setGender(gender);
                    s.setCourse(course);
                    studentFacade.create(s);
                    message = "Student " + name + " " + surname + " registered successfully!";
                    type = "success";
                }
            }
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            type = "error";
        }

        List<Course> courses = courseFacade.findAll();
        request.setAttribute("courses", courses);
        request.setAttribute("message", message);
        request.setAttribute("msgType", type);
        request.getRequestDispatcher("/pages/registerStudent.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Course> courses = courseFacade.findAll();
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("/pages/registerStudent.jsp").forward(request, response);
    }
}
