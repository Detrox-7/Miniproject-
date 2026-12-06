# Student Course Registration & Management Portal

A single Java web application with one shared registration/login experience and role-based dashboards.

## Stack
Java 17+, Maven, Tomcat 10.1+, Jakarta Servlets/JSP, JSTL/EL, JDBC, MySQL 8+, jQuery.

## Setup
1. Run `database/schema.sql` in MySQL Workbench.
2. Set DB credentials in `src/main/java/com/college/util/DBConnection.java` (defaults: root/root).
3. From this folder run `mvn clean package`.
4. Copy `target/StudentCourseRegistrationSystem.war` to Tomcat `webapps`, start Tomcat.
5. Open `http://localhost:8080/StudentCourseRegistrationSystem/`.

Register a student through the portal. To grant administrator access, run:
```sql
UPDATE students SET role='ADMIN' WHERE email='your-email@example.com';
```
Log out and sign in again. The same login page redirects STUDENT to the student dashboard and ADMIN to the admin dashboard.

## Main URLs
- Home/login: `/StudentCourseRegistrationSystem/`
- Register: `/StudentCourseRegistrationSystem/register`
- Student dashboard: `/StudentCourseRegistrationSystem/student/dashboard`
- Courses: `/StudentCourseRegistrationSystem/courses`
- My courses: `/StudentCourseRegistrationSystem/my-courses`
- Admin dashboard: `/StudentCourseRegistrationSystem/admin/dashboard`

Passwords use SHA-256 for this educational demonstration. For production, use a salted adaptive password hash such as Argon2id or BCrypt, CSRF protection, HTTPS, connection pooling, and externalized secrets.
