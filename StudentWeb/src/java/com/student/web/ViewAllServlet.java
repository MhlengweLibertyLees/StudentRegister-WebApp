package com.student.web;

import com.student.entity.Student;
import com.student.session.StudentFacadeLocal;
import java.io.IOException;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewAll")
public class ViewAllServlet extends HttpServlet {

    @EJB
    private StudentFacadeLocal studentFacade;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentFacade.findAll();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/pages/viewAll.jsp").forward(request, response);
    }
}
