package com.college.dao;

import com.college.util.DBConnection;
import java.sql.*;
import java.util.*;

public class RegistrationDAO {
    public String register(int studentId, int courseId) throws SQLException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                try (PreparedStatement dup = c
                        .prepareStatement("SELECT id FROM registrations WHERE student_id=? AND course_id=?")) {
                    dup.setInt(1, studentId);
                    dup.setInt(2, courseId);
                    try (ResultSet r = dup.executeQuery()) {
                        if (r.next()) {
                            c.rollback();
                            return "You are already registered for this course.";
                        }
                    }
                }
                int seats;
                try (PreparedStatement lock = c
                        .prepareStatement("SELECT available_seats FROM courses WHERE id=? FOR UPDATE")) {
                    lock.setInt(1, courseId);
                    try (ResultSet r = lock.executeQuery()) {
                        if (!r.next()) {
                            c.rollback();
                            return "Course not found.";
                        }
                        seats = r.getInt(1);
                    }
                }
                if (seats <= 0) {
                    c.rollback();
                    return "Sorry, this course is full.";
                }
                try (PreparedStatement u = c
                        .prepareStatement("UPDATE courses SET available_seats=available_seats-1 WHERE id=?")) {
                    u.setInt(1, courseId);
                    u.executeUpdate();
                }
                try (PreparedStatement in = c
                        .prepareStatement("INSERT INTO registrations(student_id,course_id) VALUES(?,?)")) {
                    in.setInt(1, studentId);
                    in.setInt(2, courseId);
                    in.executeUpdate();
                }
                c.commit();
                return "Registration successful!";
            } catch (SQLException e) {
                c.rollback();
                throw e;
            } finally {
                c.setAutoCommit(true);
            }
        }
    }

    public List<Map<String, Object>> mine(int sid) throws SQLException {
        return query(
                "SELECT c.name,c.instructor,c.duration,r.registration_date FROM registrations r JOIN courses c ON r.course_id=c.id WHERE r.student_id=? ORDER BY r.registration_date DESC",
                sid);
    }

    public List<Map<String, Object>> all() throws SQLException {
        return query(
                "SELECT s.name student,c.name course,s.email,r.registration_date FROM registrations r JOIN students s ON r.student_id=s.id JOIN courses c ON r.course_id=c.id ORDER BY r.registration_date DESC",
                null);
    }

    private List<Map<String, Object>> query(String sql, Integer sid) throws SQLException {
        List<Map<String, Object>> out = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            if (sid != null)
                p.setInt(1, sid);
            try (ResultSet r = p.executeQuery()) {
                ResultSetMetaData m = r.getMetaData();
                while (r.next()) {
                    Map<String, Object> x = new LinkedHashMap<>();
                    for (int i = 1; i <= m.getColumnCount(); i++)
                        x.put(m.getColumnLabel(i), r.getObject(i));
                    out.add(x);
                }
            }
        }
        return out;
    }
}