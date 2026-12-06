package com.college.model;

public class Course {
    private int id, totalSeats, availableSeats;
    private String name, instructor, duration, description, category;

    public int getId() {
        return id;
    }

    public void setId(int v) {
        id = v;
    }

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int v) {
        totalSeats = v;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }

    public void setAvailableSeats(int v) {
        availableSeats = v;
    }

    public String getName() {
        return name;
    }

    public void setName(String v) {
        name = v;
    }

    public String getInstructor() {
        return instructor;
    }

    public void setInstructor(String v) {
        instructor = v;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String v) {
        duration = v;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String v) {
        description = v;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String v) {
        category = v;
    }
}