
package com.college.servlet;

import com.college.dao.CourseDAO;
import com.college.dao.RegistrationDAO;
import com.college.model.Course;
import com.college.model.Student;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/courses")
public class CourseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get all courses from database
            List<Course> courses = new CourseDAO().all();

            // Read filter parameters
            String duration = request.getParameter("duration");
            String availableOnly = request.getParameter("availableOnly");
            String sortBy = request.getParameter("sort");

            // Apply Stream API filtering
            List<Course> filteredCourses = courses.stream()

                    // Filter by duration
                    .filter(course -> duration == null ||
                            duration.trim().isEmpty() ||
                            course.getDuration().toLowerCase()
                                    .contains(duration.trim().toLowerCase()))

                    // Show only courses with available seats
                    .filter(course -> !"true".equals(availableOnly) ||
                            course.getAvailableSeats() > 0)

                    // Sort courses
                    .sorted(getComparator(sortBy))

                    // Collect filtered results
                    .collect(Collectors.toList());

            // Send data to JSP
            request.setAttribute("courses", filteredCourses);
            request.setAttribute("duration", duration);
            request.setAttribute("availableOnly",
                    "true".equals(availableOnly));
            request.setAttribute("sortBy", sortBy);

            request.getRequestDispatcher("/courses.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    // Comparator for sorting
    private Comparator<Course> getComparator(String sortBy) {

        if ("name".equals(sortBy)) {
            return Comparator.comparing(
                    Course::getName,
                    String.CASE_INSENSITIVE_ORDER);
        }

        if ("duration".equals(sortBy)) {
            return Comparator.comparing(
                    Course::getDuration,
                    String.CASE_INSENSITIVE_ORDER);
        }

        if ("seats".equals(sortBy)) {
            return Comparator.comparingInt(
                    Course::getAvailableSeats).reversed();
        }

        // Default sorting
        return Comparator.comparing(
                Course::getCategory,
                String.CASE_INSENSITIVE_ORDER).thenComparing(
                        Course::getName,
                        String.CASE_INSENSITIVE_ORDER);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Student student = (Student) request.getSession()
                    .getAttribute("user");

            String message = new RegistrationDAO().register(
                    student.getId(),
                    Integer.parseInt(request.getParameter("courseId")));

            request.getSession().setAttribute("flash", message);

            response.sendRedirect(
                    request.getContextPath() + "/courses");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
