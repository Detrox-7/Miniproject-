package com.college.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest q, HttpServletResponse p) throws IOException {
        p.sendRedirect(q.getContextPath() + "/courses");
    }
}