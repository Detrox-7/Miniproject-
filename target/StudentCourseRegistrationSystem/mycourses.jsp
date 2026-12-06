<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>My learning | CampusConnect</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
        </head>

        <body>
            <nav class="nav"><a class="brand" href="${pageContext.request.contextPath}/">Campus<span>Connect</span></a>
                <div><a href="${pageContext.request.contextPath}/courses">Explore courses</a><a
                        href="${pageContext.request.contextPath}/logout">Sign out</a></div>
            </nav>
            <main class="page-shell"><span class="eyebrow">YOUR LEARNING SPACE</span>
                <h1>My <em>registered courses.</em></h1>
                <p class="muted">Your current course registrations in one place.</p>
                <div class="table-card">
                    <table>
                        <thead>
                            <tr>
                                <th>Course</th>
                                <th>Instructor</th>
                                <th>Duration</th>
                                <th>Registered on</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${registrations}">
                                <tr>
                                    <td>${r.name}</td>
                                    <td>${r.instructor}</td>
                                    <td>${r.duration}</td>
                                    <td>${r.registration_date}</td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty registrations}">
                                <tr>
                                    <td colspan="4">No courses registered yet. <a
                                            href="${pageContext.request.contextPath}/courses">Explore courses</a>.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </main>
        </body>

        </html>