<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Create account | CampusConnect</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
    </head>

    <body class="auth-page">
        <nav class="nav"><a class="brand" href="${pageContext.request.contextPath}/">Campus<span>Connect</span></a><a
                href="${pageContext.request.contextPath}/login.jsp">Already registered? Sign in</a></nav>
        <main class="register-layout">
            <section class="register-intro"><span class="eyebrow">START SOMETHING GREAT</span>
                <h1>Build skills that<br><em>move you forward.</em></h1>
                <p>Create your student account and get access to curated courses, seat availability, and your personal
                    learning dashboard.</p>
                <ul class="benefit-list">
                    <li><b>01</b> Discover courses across multiple domains</li>
                    <li><b>02</b> Register with live seat availability</li>
                    <li><b>03</b> Track all your enrolled courses</li>
                </ul>
            </section>
            <section class="form-card">
                <div class="form-heading">
                    <div><span class="eyebrow">STUDENT ENROLMENT</span>
                        <h2>Create your account</h2>
                        <p class="muted">It takes less than a minute to get started.</p>
                    </div>
                    <div class="step-chip">01 / 01</div>
                </div>
                <% if(request.getAttribute("error")!=null){ %>
                    <div class="alert error">${error}</div>
                    <% } %>
                        <form id="registerForm" action="${pageContext.request.contextPath}/register" method="post"
                            novalidate>
                            <div class="field-grid">
                                <div class="field full-field"><label>Full name</label><input type="text" name="name"
                                        id="name" placeholder="e.g. Aditi Sharma" minlength="2" required><small
                                        class="field-error" id="nameError"></small></div>
                                <div class="field"><label>Email address</label><input type="email" name="email"
                                        id="email" placeholder="you@example.com" required><small class="field-error"
                                        id="emailError"></small></div>
                                <div class="field"><label>Mobile number</label><input type="tel" name="mobile"
                                        id="mobile" placeholder="10-digit mobile" pattern="[0-9]{10}" maxlength="10"
                                        required><small class="field-error" id="mobileError"></small></div>
                                <div class="field full-field"><label>Create password</label>
                                    <div class="password-wrap"><input type="password" name="password" id="password"
                                            placeholder="At least 8 characters" minlength="8" required><button
                                            type="button" class="show-pass" id="togglePassword">Show</button></div>
                                    <div class="strength"><span id="strengthBar"></span></div><small id="passwordHint"
                                        class="hint">Use at least 8 characters with letters and numbers.</small><small
                                        class="field-error" id="passwordError"></small>
                                </div>
                                <div class="field full-field"><label>Confirm password</label><input type="password"
                                        id="confirmPassword" placeholder="Re-enter your password" required><small
                                        class="field-error" id="confirmError"></small></div>
                            </div><label class="check-row"><input type="checkbox" id="terms" required><span>I agree to
                                    the portal terms and confirm my details are correct.</span></label><small
                                class="field-error" id="termsError"></small><button class="btn primary full"
                                type="submit">Create student account <span>→</span></button>
                        </form>
                        <p class="form-bottom">Already have an account? <a
                                href="${pageContext.request.contextPath}/login.jsp">Sign in</a></p>
            </section>
        </main>
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="${pageContext.request.contextPath}/assets/app.js"></script>
    </body>

    </html>