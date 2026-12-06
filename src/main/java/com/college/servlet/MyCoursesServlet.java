package com.college.servlet;

import com.college.dao.RegistrationDAO;
import com.college.model.Student;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/my-courses")
public class MyCoursesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest q, HttpServletResponse p) throws ServletException, IOException {
        try {
            Student s = (Student) q.getSession().getAttribute("user");
            q.setAttribute("registrations", new RegistrationDAO().mine(s.getId()));
            q.getRequestDispatcher("/mycourses.jsp").forward(q, p);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}