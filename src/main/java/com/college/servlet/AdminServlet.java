
package com.college.servlet;

import com.college.dao.CourseDAO;
import com.college.dao.RegistrationDAO;
import com.college.dao.StudentDAO;
import com.college.model.Course;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet(urlPatterns = {
        "/admin/dashboard",
        "/admin/add-course",
        "/admin/delete-course",
        "/admin/edit-course",
        "/admin/update-course"
})
public class AdminServlet extends HttpServlet {

    private CourseDAO courseDAO;
    private RegistrationDAO registrationDAO;
    private StudentDAO studentDAO;

    @Override
    public void init() {
        courseDAO = new CourseDAO();
        registrationDAO = new RegistrationDAO();
        studentDAO = new StudentDAO();
    }

    // =========================
    // GET REQUESTS
    // =========================

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        try {

            // Open Edit Course Page
            if (path.equals("/admin/edit-course")) {

                int id = Integer.parseInt(request.getParameter("id"));

                Course course = courseDAO.findById(id);

                if (course == null) {
                    response.sendRedirect(
                            request.getContextPath()
                                    + "/admin/dashboard?error=CourseNotFound");
                    return;
                }

                request.setAttribute("course", course);

                request.getRequestDispatcher(
                        "/admin/edit-course.jsp").forward(request, response);

                return;
            }

            // Admin Dashboard
            if (path.equals("/admin/dashboard")) {

                // Get all courses
                List<Course> courses = courseDAO.all();

                // Get all registrations
                List<Map<String, Object>> registrations = registrationDAO.all();

                // Get all students and their registered courses
                List<Map<String, Object>> students = studentDAO.getAllStudents();

                // Count registrations course-wise using Streams
                Map<String, Long> registrationCount = registrations.stream()
                        .collect(Collectors.groupingBy(
                                r -> r.get("course").toString(),
                                Collectors.counting()));

                // Prepare course-wise report
                List<Map<String, Object>> report = new ArrayList<>();

                for (Course course : courses) {

                    long registered = registrationCount.getOrDefault(
                            course.getName(), 0L);

                    int totalSeats = course.getTotalSeats();

                    int availableSeats = course.getAvailableSeats();

                    double percentage = 0;

                    if (totalSeats > 0) {
                        percentage = (registered * 100.0) / totalSeats;
                    }

                    Map<String, Object> row = new HashMap<>();

                    row.put("courseName", course.getName());
                    row.put("instructor", course.getInstructor());
                    row.put("totalSeats", totalSeats);
                    row.put("availableSeats", availableSeats);
                    row.put("registered", registered);
                    row.put("percentage", percentage);

                    report.add(row);
                }

                // Send data to JSP
                request.setAttribute("courses", courses);
                request.setAttribute("registrations", registrations);
                request.setAttribute("students", students);
                request.setAttribute("report", report);

                request.getRequestDispatcher(
                        "/admin/dashboard.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/admin/dashboard?error=InvalidID");

        } catch (Exception e) {

            throw new ServletException(
                    "Error loading admin page", e);
        }
    }

    // =========================
    // POST REQUESTS
    // =========================

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String path = request.getServletPath();

        try {

            // ADD COURSE
            if (path.equals("/admin/add-course")) {

                Course course = new Course();

                course.setName(request.getParameter("name"));
                course.setInstructor(
                        request.getParameter("instructor"));
                course.setDuration(
                        request.getParameter("duration"));

                int totalSeats = Integer.parseInt(
                        request.getParameter("totalSeats"));

                course.setTotalSeats(totalSeats);
                course.setAvailableSeats(totalSeats);

                course.setDescription(
                        request.getParameter("description"));
                course.setCategory(
                        request.getParameter("category"));

                courseDAO.add(course);

                response.sendRedirect(
                        request.getContextPath()
                                + "/admin/dashboard?success=CourseAdded");

                return;
            }

            // DELETE COURSE
            if (path.equals("/admin/delete-course")) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                courseDAO.delete(id);

                response.sendRedirect(
                        request.getContextPath()
                                + "/admin/dashboard?success=CourseDeleted");

                return;
            }

            // UPDATE COURSE
            if (path.equals("/admin/update-course")) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                // Get existing course
                Course oldCourse = courseDAO.findById(id);

                if (oldCourse == null) {

                    response.sendRedirect(
                            request.getContextPath()
                                    + "/admin/dashboard?error=CourseNotFound");

                    return;
                }

                // Read updated form details
                Course course = new Course();

                course.setId(id);

                course.setName(
                        request.getParameter("name"));

                course.setInstructor(
                        request.getParameter("instructor"));

                course.setDuration(
                        request.getParameter("duration"));

                course.setDescription(
                        request.getParameter("description"));

                course.setCategory(
                        request.getParameter("category"));

                int newTotalSeats = Integer.parseInt(
                        request.getParameter("totalSeats"));

                // Calculate seats already occupied
                int registeredSeats = oldCourse.getTotalSeats()
                        - oldCourse.getAvailableSeats();

                // Do not allow total seats below existing registrations
                if (newTotalSeats < registeredSeats) {

                    response.sendRedirect(
                            request.getContextPath()
                                    + "/admin/edit-course?id="
                                    + id
                                    + "&error=SeatsBelowRegistrations");

                    return;
                }

                // Preserve existing registrations
                int newAvailableSeats = newTotalSeats - registeredSeats;

                course.setTotalSeats(newTotalSeats);
                course.setAvailableSeats(newAvailableSeats);

                courseDAO.update(course);

                response.sendRedirect(
                        request.getContextPath()
                                + "/admin/dashboard?success=CourseUpdated");

                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/admin/dashboard");

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                            + "/admin/dashboard?error=InvalidInput");

        } catch (Exception e) {

            throw new ServletException(
                    "Error processing admin request", e);
        }
    }
}
