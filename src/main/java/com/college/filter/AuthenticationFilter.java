package com.college.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest q = (HttpServletRequest) req;
        HttpServletResponse p = (HttpServletResponse) res;
        String path = q.getRequestURI().substring(q.getContextPath().length());
        boolean publicPath = path.equals("/") || path.equals("/index.jsp") || path.equals("/login.jsp")
                || path.equals("/register.jsp") || path.equals("/login") || path.equals("/register")
                || path.startsWith("/assets/");
        HttpSession s = q.getSession(false);
        Object user = s == null ? null : s.getAttribute("user");
        if (publicPath) {
            chain.doFilter(req, res);
            return;
        }
        if (user == null) {
            p.sendRedirect(q.getContextPath() + "/login.jsp");
            return;
        }
        String role = (String) s.getAttribute("role");
        if (path.startsWith("/admin/") && !"ADMIN".equals(role)) {
            p.sendError(403, "Administrator access only.");
            return;
        }
        if (path.startsWith("/student/") && !"STUDENT".equals(role)) {
            p.sendRedirect(q.getContextPath() + "/admin/dashboard");
            return;
        }
        chain.doFilter(req, res);
    }
}