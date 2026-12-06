package com.college.servlet;

import com.college.dao.StudentDAO;
import com.college.model.Student;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest q, HttpServletResponse p) throws ServletException, IOException {
        try {
            Student s = new StudentDAO().login(q.getParameter("email"), q.getParameter("password"));
            if (s == null) {
                q.setAttribute("error", "Incorrect email or password.");
                q.getRequestDispatcher("/login.jsp").forward(q, p);
                return;
            }
            HttpSession session = q.getSession(true);
            session.setAttribute("user", s);
            session.setAttribute("role", s.getRole());
            session.setMaxInactiveInterval(30 * 60);
            if ("ADMIN".equals(s.getRole()))
                p.sendRedirect(q.getContextPath() + "/admin/dashboard");
            else
                p.sendRedirect(q.getContextPath() + "/student/dashboard");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}