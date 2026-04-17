package com.student.web;

import com.student.entity.Student;
import com.student.session.StudentFacadeLocal;
import java.io.IOException;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SearchStudent")
public class SearchStudentServlet extends HttpServlet {

    @EJB
    private StudentFacadeLocal studentFacade;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentNumber = request.getParameter("studentNumber").trim();
        Student student = null;
        String message = null;

        if (!studentNumber.isEmpty()) {
            student = studentFacade.findByStudentNumber(studentNumber);
            if (student == null) {
                message = "No student found with student number: " + studentNumber;
            }
        }

        request.setAttribute("student", student);
        request.setAttribute("message", message);
        request.setAttribute("searchNumber", studentNumber);
        request.getRequestDispatcher("/pages/searchStudent.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/pages/searchStudent.jsp").forward(request, response);
    }
}
