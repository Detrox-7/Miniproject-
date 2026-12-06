package com.college.servlet;

import com.college.dao.StudentDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest q, HttpServletResponse p) throws ServletException, IOException {
        q.setCharacterEncoding("UTF-8");
        String name = q.getParameter("name"), email = q.getParameter("email"), pass = q.getParameter("password"),
                mobile = q.getParameter("mobile");
        if (name == null || name.isBlank() || email == null || !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")
                || pass == null || pass.length() < 8) {
            q.setAttribute("error", "Please enter valid details. Password must contain at least 8 characters.");
            q.getRequestDispatcher("/register.jsp").forward(q, p);
            return;
        }
        try {
            new StudentDAO().register(name.trim(), email.trim().toLowerCase(), pass, mobile);
            p.sendRedirect(q.getContextPath() + "/login.jsp?registered=1");
        } catch (SQLException e) {
            q.setAttribute("error", "That email may already be registered. Please try another.");
            q.getRequestDispatcher("/register.jsp").forward(q, p);
        }
    }
}