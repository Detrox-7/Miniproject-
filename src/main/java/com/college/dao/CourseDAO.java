package com.college.dao;

import com.college.model.Course;
import com.college.util.DBConnection;
import java.sql.*;
import java.util.*;
import java.util.stream.Collectors;

public class CourseDAO {

    public List<Course> all() throws SQLException {
        List<Course> a = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
                PreparedStatement p = c.prepareStatement("SELECT * FROM courses ORDER BY category,name");
                ResultSet r = p.executeQuery()) {
            while (r.next()) {
                Course x = new Course();
                x.setId(r.getInt("id"));
                x.setName(r.getString("name"));
                x.setInstructor(r.getString("instructor"));
                x.setDuration(r.getString("duration"));
                x.setTotalSeats(r.getInt("total_seats"));
                x.setAvailableSeats(r.getInt("available_seats"));
                x.setDescription(r.getString("description"));
                x.setCategory(r.getString("category"));
                a.add(x);
            }
        }
        return a.stream().sorted(Comparator.comparing(Course::getCategory).thenComparing(Course::getName))
                .collect(Collectors.toList());
    }

    public boolean add(String n, String i, String d, int seats, String desc, String cat) throws SQLException {
        try (Connection c = DBConnection.getConnection();
                PreparedStatement p = c.prepareStatement(
                        "INSERT INTO courses(name,instructor,duration,total_seats,available_seats,description,category) VALUES(?,?,?,?,?,?,?)")) {
            p.setString(1, n);
            p.setString(2, i);
            p.setString(3, d);
            p.setInt(4, seats);
            p.setInt(5, seats);
            p.setString(6, desc);
            p.setString(7, cat);
            return p.executeUpdate() == 1;
        }
    }

    public boolean add(Course course) throws SQLException {

        String sql = "INSERT INTO courses " +
                "(name, instructor, duration, total_seats, available_seats, description, category) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setInt(4, course.getTotalSeats());
            ps.setInt(5, course.getAvailableSeats());
            ps.setString(6, course.getDescription());
            ps.setString(7, course.getCategory());

            return ps.executeUpdate() == 1;
        }
    }

    public boolean delete(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection();
                PreparedStatement p = c.prepareStatement("DELETE FROM courses WHERE id=?")) {
            p.setInt(1, id);
            return p.executeUpdate() == 1;
        }
    }

    // Find a course using its ID
    public Course findById(int id) throws SQLException {

        String sql = "SELECT * FROM courses WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Course course = new Course();

                    course.setId(rs.getInt("id"));
                    course.setName(rs.getString("name"));
                    course.setInstructor(rs.getString("instructor"));
                    course.setDuration(rs.getString("duration"));
                    course.setTotalSeats(rs.getInt("total_seats"));
                    course.setAvailableSeats(rs.getInt("available_seats"));
                    course.setDescription(rs.getString("description"));
                    course.setCategory(rs.getString("category"));

                    return course;
                }
            }
        }

        return null;
    }

    // Update course details
    public boolean update(Course course) throws SQLException {

        String sql = "UPDATE courses SET name=?, instructor=?, duration=?, " +
                "total_seats=?, available_seats=?, description=?, category=? " +
                "WHERE id=?";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, course.getName());
            ps.setString(2, course.getInstructor());
            ps.setString(3, course.getDuration());
            ps.setInt(4, course.getTotalSeats());
            ps.setInt(5, course.getAvailableSeats());
            ps.setString(6, course.getDescription());
            ps.setString(7, course.getCategory());
            ps.setInt(8, course.getId());

            return ps.executeUpdate() > 0;
        }
    }
}