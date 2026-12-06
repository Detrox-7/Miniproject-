<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>

        <!DOCTYPE html>
        <html>

        <head>
            <title>Explore Courses | CampusConnect</title>

            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
        </head>

        <body>

            <nav class="nav">
                <a class="brand" href="${pageContext.request.contextPath}/">
                    Campus<span>Connect</span>
                </a>

                <div>
                    <a href="${pageContext.request.contextPath}/courses">Explore courses</a>
                    <a href="${pageContext.request.contextPath}/my-courses">My learning</a>
                    <a href="${pageContext.request.contextPath}/logout">Sign out</a>
                </div>
            </nav>

            <main class="page-shell">

                <!-- Page Heading -->
                <div class="page-heading">
                    <div>
                        <span class="eyebrow">STUDENT WORKSPACE</span>
                        <h1>Explore your <em>next skill.</em></h1>
                        <p class="muted">Choose a course and reserve your seat.</p>
                    </div>

                    <a class="btn secondary" href="${pageContext.request.contextPath}/my-courses">
                        My registered courses →
                    </a>
                </div>

                <!-- Registration Message -->
                <c:if test="${not empty sessionScope.flash}">
                    <div class="alert success">
                        <c:out value="${sessionScope.flash}" />
                    </div>

                    <c:remove var="flash" scope="session" />
                </c:if>

                <!-- Stream API Filter Form -->
                <form method="get" action="${pageContext.request.contextPath}/courses" class="filter-panel">

                    <div class="filter-field">
                        <label for="duration">Filter by duration</label>

                        <input type="text" id="duration" name="duration" placeholder="Example: 3 Months"
                            value="${duration}">
                    </div>

                    <div class="filter-field">
                        <label for="sort">Sort courses by</label>

                        <select id="sort" name="sort">
                            <option value="">Default</option>

                            <option value="name" ${sortBy=='name' ? 'selected' : '' }>
                                Course Name
                            </option>

                            <option value="duration" ${sortBy=='duration' ? 'selected' : '' }>
                                Duration
                            </option>

                            <option value="seats" ${sortBy=='seats' ? 'selected' : '' }>
                                Available Seats
                            </option>
                        </select>
                    </div>

                    <label class="filter-checkbox">
                        <input type="checkbox" name="availableOnly" value="true" ${availableOnly ? 'checked' : '' }>
                        Available courses only
                    </label>

                    <div class="filter-actions">
                        <button type="submit" class="btn primary">
                            Apply Filters
                        </button>

                        <a class="btn secondary" href="${pageContext.request.contextPath}/courses">
                            Reset
                        </a>
                    </div>

                </form>

                <!-- Course Search and Count -->
                <div class="course-toolbar">

                    <input id="courseSearch" placeholder="Search courses or instructors..." type="text">

                    <span>
                        ${courses.size()} learning paths
                    </span>

                </div>

                <!-- Course Cards -->
                <div class="course-grid">

                    <c:forEach var="c" items="${courses}">

                        <article class="course-card">

                            <div class="course-top">
                                <span class="category">
                                    <c:out value="${c.category}" />
                                </span>

                                <span class="course-icon">✦</span>
                            </div>

                            <h3>
                                <c:out value="${c.name}" />
                            </h3>

                            <p>
                                <c:out value="${c.description}" />
                            </p>

                            <div class="course-meta">
                                <span>◷
                                    <c:out value="${c.duration}" />
                                </span>
                                <span>◎
                                    <c:out value="${c.instructor}" />
                                </span>
                            </div>

                            <div class="seat-row">
                                <span>
                                    ${c.availableSeats} seats available
                                </span>

                                <span>
                                    ${c.totalSeats} total
                                </span>
                            </div>

                            <div class="seat-track">
                                <i data-available="${c.availableSeats}" data-total="${c.totalSeats}">
                                </i>
                            </div>

                            <!-- Registration Form -->
                            <form method="post" action="${pageContext.request.contextPath}/courses">

                                <input type="hidden" name="courseId" value="${c.id}">

                                <button class="btn ${c.availableSeats == 0 ? 'disabled' : 'primary'} full"
                                    ${c.availableSeats==0 ? 'disabled' : '' }>

                                    ${c.availableSeats == 0
                                    ? 'Course full'
                                    : 'Register for course →'}

                                </button>

                            </form>

                        </article>

                    </c:forEach>

                    <!-- Empty Result Message -->
                    <c:if test="${empty courses}">
                        <div class="empty-state">
                            <h3>No courses found</h3>
                            <p class="muted">
                                Try changing your filters or resetting them.
                            </p>

                            <a class="btn primary" href="${pageContext.request.contextPath}/courses">
                                View all courses
                            </a>
                        </div>
                    </c:if>

                </div>

            </main>

            <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

            <script src="${pageContext.request.contextPath}/assets/app.js"></script>

        </body>

        </html>