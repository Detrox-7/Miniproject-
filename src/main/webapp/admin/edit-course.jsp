<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html>

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">

            <title>Edit Course | CampusConnect</title>

            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
        </head>

        <body>

            <nav class="nav">

                <a class="brand" href="${pageContext.request.contextPath}/">
                    Campus<span>Connect</span>
                </a>

                <a href="${pageContext.request.contextPath}/admin/dashboard">
                    Back to Dashboard
                </a>

            </nav>

            <main class="page-shell">

                <span class="eyebrow">ADMIN WORKSPACE</span>

                <h1>Update <em>course details.</em></h1>

                <p class="muted">
                    Modify course information and manage its seat capacity.
                </p>

                <section class="form-card">

                    <h2>Edit Course</h2>

                    <c:if test="${param.error == 'SeatsBelowRegistrations'}">
                        <div class="error-message">
                            Total seats cannot be less than the number of students
                            already registered for this course.
                        </div>
                    </c:if>

                    <c:if test="${param.error == 'InvalidInput'}">
                        <div class="error-message">
                            Please enter valid course details.
                        </div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/admin/update-course">

                        <input type="hidden" name="id" value="${course.id}">

                        <label>Course Name</label>

                        <input type="text" name="name" value="${course.name}" required>

                        <label>Instructor</label>

                        <input type="text" name="instructor" value="${course.instructor}" required>

                        <label>Duration</label>

                        <input type="text" name="duration" value="${course.duration}" required>

                        <label>Category</label>

                        <input type="text" name="category" value="${course.category}" required>

                        <label>Total Seats</label>

                        <input type="number" name="totalSeats" value="${course.totalSeats}"
                            min="${course.totalSeats - course.availableSeats}" required>

                        <small class="table-sub">
                            Currently registered:
                            ${course.totalSeats - course.availableSeats}
                            students
                        </small>

                        <br><br>

                        <label>Currently Available Seats</label>

                        <input type="number" value="${course.availableSeats}" disabled>

                        <label>Description</label>

                        <textarea name="description" rows="4">${course.description}</textarea>

                        <div style="display:flex; gap:12px; margin-top:20px;">

                            <button type="submit" class="btn primary full">
                                Save Changes
                            </button>

                            <a class="btn secondary full" href="${pageContext.request.contextPath}/admin/dashboard">
                                Cancel
                            </a>

                        </div>

                    </form>

                </section>

            </main>

        </body>

        </html>