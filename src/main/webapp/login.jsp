<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Sign in | CampusConnect</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
    </head>

    <body class="auth-page">
        <nav class="nav"><a class="brand" href="${pageContext.request.contextPath}/">Campus<span>Connect</span></a><a
                href="${pageContext.request.contextPath}/">Home</a></nav>
        <main class="auth-wrap">
            <section class="auth-aside"><span class="eyebrow">WELCOME BACK</span>
                <h1>Your next chapter<br><em>starts here.</em></h1>
                <p>Sign in to continue learning, manage your registrations, or access the campus administration
                    workspace.</p>
                <div class="aside-note">One account · Role-based access · One connected campus</div>
            </section>
            <section class="auth-card"><span class="eyebrow">CAMPUS PORTAL</span>
                <h2>Sign in to your account</h2>
                <p class="muted">Enter your registered email and password.</p>
                <% if(request.getAttribute("error")!=null){ %>
                    <div class="alert error">${error}</div>
                    <% } %>
                        <% if("1".equals(request.getParameter("registered"))){ %>
                            <div class="alert success">Account created. You can sign in now.</div>
                            <% } %>
                                <form action="${pageContext.request.contextPath}/login" method="post"><label>Email
                                        address</label><input type="email" name="email" placeholder="you@example.com"
                                        required><label>Password</label><input type="password" name="password"
                                        placeholder="Enter your password" required><button class="btn primary full">Sign
                                        in <span>→</span></button></form>
                                <p class="form-bottom">New to CampusConnect? <a
                                        href="${pageContext.request.contextPath}/register.jsp">Create an account</a></p>
            </section>
        </main>
    </body>

    </html>