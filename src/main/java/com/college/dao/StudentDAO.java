
package com.college.dao;

import com.college.model.Student;
import com.college.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class StudentDAO {

    // =====================================
    // STUDENT REGISTRATION
    // =====================================

    public boolean register(String name, String email,
            String password, String mobile)
            throws SQLException {

        String sql = "INSERT INTO students(name,email,password,mobile) "
                + "VALUES(?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, PasswordUtil.hash(password));
            ps.setString(4, mobile);

            return ps.executeUpdate() == 1;
        }
    }

    // =====================================
    // STUDENT LOGIN
    // =====================================

    public Student login(String email, String password)
            throws SQLException {

        String sql = "SELECT id,name,email,mobile,role "
                + "FROM students WHERE email=? AND password=?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, PasswordUtil.hash(password));

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    return null;
                }

                Student student = new Student();

                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setEmail(rs.getString("email"));
                student.setMobile(rs.getString("mobile"));
                student.setRole(rs.getString("role"));

                return student;
            }
        }
    }

    // =====================================
    // GET ALL STUDENTS WITH REGISTERED COURSES
    // =====================================

    public List<Map<String, Object>> getAllStudents()
            throws SQLException {

        List<Map<String, Object>> students = new ArrayList<>();

        String sql = "SELECT "
                + "s.id, "
                + "s.name, "
                + "s.email, "
                + "s.mobile, "
                + "COALESCE(GROUP_CONCAT(DISTINCT c.name "
                + "SEPARATOR ', '), 'Not registered') "
                + "AS registeredCourses "
                + "FROM students s "
                + "LEFT JOIN registrations r "
                + "ON s.id = r.student_id "
                + "LEFT JOIN courses c "
                + "ON r.course_id = c.id "
                + "GROUP BY s.id, s.name, s.email, s.mobile "
                + "ORDER BY s.id";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> student = new HashMap<>();

                student.put("id", rs.getInt("id"));
                student.put("name", rs.getString("name"));
                student.put("email", rs.getString("email"));
                student.put("mobile", rs.getString("mobile"));

                student.put(
                        "registeredCourses",
                        rs.getString("registeredCourses"));

                students.add(student);
            }
        }

        return students;
    }
}
