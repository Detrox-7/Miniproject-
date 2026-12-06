<%@ page contentType="text/html;charset=UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>CampusConnect | Learn without limits</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css?v=2">
    </head>

    <body>
        <nav class="nav"><a class="brand" href="${pageContext.request.contextPath}/">Campus<span>Connect</span></a>
            <div><a href="${pageContext.request.contextPath}/login.jsp">Sign in</a><a class="nav-cta"
                    href="${pageContext.request.contextPath}/register.jsp">Create account</a></div>
        </nav>
        <main class="hero">
            <section><span class="eyebrow">YOUR LEARNING JOURNEY STARTS HERE</span>
                <h1>Learn new skills.<br><em>Build your future.</em></h1>
                <p class="lead">Discover expert-led courses, reserve your seat, and keep your learning journey organised
                    in one campus portal.</p>
                <div class="hero-actions"><a class="btn primary"
                        href="${pageContext.request.contextPath}/register.jsp">Explore the portal <span>→</span></a><a
                        class="text-link" href="${pageContext.request.contextPath}/login.jsp">I already have an
                        account</a></div>
                <div class="trust">
                    <div class="avatars">✦　✧　✺</div><span>One portal · Student and admin access</span>
                </div>
            </section>
            <aside class="hero-card">
                <div class="orb">✦</div><span class="eyebrow">CAMPUS LEARNING</span>
                <h2>Make your next<br>skill your strongest.</h2>
                <div class="mini-stat"><strong>12+</strong><span>Curated learning paths</span></div>
                <div class="mini-stat"><strong>01</strong><span>Unified campus portal</span></div>
                <div class="card-foot">Discover. Register. Grow. <span>↗</span></div>
            </aside>
        </main>
        <footer>© 2026 CampusConnect · Student Course Registration Portal</footer>
    </body>

    </html>