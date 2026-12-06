<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

            <!DOCTYPE html>
            <html>

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Admin Workspace | CampusConnect</title>

                <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
            </head>

            <body>

                <nav class="nav">
                    <a class="brand" href="${pageContext.request.contextPath}/">
                        Campus<span>Connect</span>
                    </a>

                    <div>
                        <span class="admin-pill">ADMIN WORKSPACE</span>
                        <a href="${pageContext.request.contextPath}/logout">Sign out</a>
                    </div>
                </nav>

                <main class="page-shell">

                    <span class="eyebrow">CAMPUS MANAGEMENT</span>

                    <h1>Manage the <em>learning experience.</em></h1>

                    <p class="muted">
                        Manage courses, monitor registrations and track student activity.
                    </p>

                    <!-- DASHBOARD STATISTICS -->

                    <div class="admin-stats">

                        <div class="stat-card">
                            <span>COURSES LISTED</span>
                            <strong>${courses.size()}</strong>
                        </div>

                        <div class="stat-card">
                            <span>TOTAL REGISTRATIONS</span>
                            <strong>${registrations.size()}</strong>
                        </div>

                        <div class="stat-card">
                            <span>TOTAL STUDENTS</span>
                            <strong>${students.size()}</strong>
                        </div>

                    </div>

                    <div class="admin-grid">

                        <!-- ADD COURSE -->

                        <section class="form-card">

                            <span class="eyebrow">COURSE CATALOGUE</span>
                            <h2>Add a new course</h2>

                            <form method="post" action="${pageContext.request.contextPath}/admin/add-course">

                                <label>Course name</label>
                                <input type="text" name="name" required>

                                <label>Instructor</label>
                                <input type="text" name="instructor" required>

                                <label>Duration</label>
                                <input type="text" name="duration" placeholder="e.g. 6 Weeks" required>

                                <label>Category</label>
                                <input type="text" name="category" placeholder="e.g. Programming" required>

                                <label>Total seats</label>
                                <input type="number" name="totalSeats" min="1" required>

                                <label>Description</label>
                                <textarea name="description" rows="3"></textarea>

                                <button type="submit" class="btn primary full">
                                    Add course +
                                </button>

                            </form>
                        </section>

                        <!-- COURSE INVENTORY -->

                        <section>

                            <div class="table-card">

                                <h2>Course inventory</h2>

                                <table>
                                    <thead>
                                        <tr>
                                            <th>Course</th>
                                            <th>Instructor</th>
                                            <th>Seats</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <c:forEach var="c" items="${courses}">
                                            <tr>
                                                <td>
                                                    ${c.name}
                                                    <small class="table-sub">${c.category}</small>
                                                </td>

                                                <td>${c.instructor}</td>

                                                <td>
                                                    ${c.availableSeats}/${c.totalSeats}
                                                </td>

                                                <td>
                                                    <a class="btn secondary"
                                                        href="${pageContext.request.contextPath}/admin/edit-course?id=${c.id}">
                                                        Edit
                                                    </a>

                                                    <form method="post"
                                                        action="${pageContext.request.contextPath}/admin/delete-course"
                                                        onsubmit="return confirm('Are you sure you want to delete this course?')">

                                                        <input type="hidden" name="id" value="${c.id}">

                                                        <button type="submit" class="delete-btn">
                                                            Delete
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>

                                        <c:if test="${empty courses}">
                                            <tr>
                                                <td colspan="4">No courses available.</td>
                                            </tr>
                                        </c:if>

                                    </tbody>
                                </table>
                            </div>

                        </section>
                    </div>

                    <!-- ALL STUDENTS -->

                    <section class="table-card">

                        <span class="eyebrow">STUDENT DIRECTORY</span>
                        <h2>All registered students</h2>

                        <table>
                            <thead>
                                <tr>
                                    <th>Student ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Mobile</th>
                                    <th>Registered courses</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="s" items="${students}">
                                    <tr>
                                        <td>${s.id}</td>
                                        <td>${s.name}</td>
                                        <td>${s.email}</td>
                                        <td>${s.mobile}</td>
                                        <td>${s.registeredCourses}</td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty students}">
                                    <tr>
                                        <td colspan="5">No students found.</td>
                                    </tr>
                                </c:if>

                            </tbody>
                        </table>
                    </section>

                    <!-- RECENT REGISTRATIONS -->

                    <section class="table-card">

                        <span class="eyebrow">ACTIVITY</span>
                        <h2>Recent registrations</h2>

                        <table>
                            <thead>
                                <tr>
                                    <th>Student</th>
                                    <th>Course</th>
                                    <th>Email</th>
                                    <th>Registration date</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="r" items="${registrations}">
                                    <tr>
                                        <td>${r.student}</td>
                                        <td>${r.course}</td>
                                        <td>${r.email}</td>
                                        <td>${r.registration_date}</td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty registrations}">
                                    <tr>
                                        <td colspan="4">No registrations yet.</td>
                                    </tr>
                                </c:if>

                            </tbody>
                        </table>
                    </section>

                    <!-- COURSE-WISE REPORT -->

                    <section class="table-card">

                        <span class="eyebrow">ANALYTICS</span>
                        <h2>Course-wise registration report</h2>

                        <p class="muted">
                            Monitor enrollment, available seats and registration percentage.
                        </p>

                        <table>
                            <thead>
                                <tr>
                                    <th>Course</th>
                                    <th>Instructor</th>
                                    <th>Total seats</th>
                                    <th>Registered</th>
                                    <th>Available</th>
                                    <th>Registration %</th>
                                </tr>
                            </thead>

                            <tbody>

                                <c:forEach var="r" items="${report}">
                                    <tr>
                                        <td>${r.courseName}</td>
                                        <td>${r.instructor}</td>
                                        <td>${r.totalSeats}</td>
                                        <td>${r.registered}</td>
                                        <td>${r.availableSeats}</td>
                                        <td>
                                            <fmt:formatNumber value="${r.percentage}" maxFractionDigits="2" />%
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty report}">
                                    <tr>
                                        <td colspan="6">No course report available.</td>
                                    </tr>
                                </c:if>

                            </tbody>
                        </table>
                    </section>

                </main>

            </body>

            </html>