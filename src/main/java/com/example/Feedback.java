package com.example;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Feedback {
    private String name;
    private String regNo;
    private int rating;
    private String message;
    private String timestamp;

    public Feedback(String name, String regNo, int rating, String message) {
        this.name = name;
        this.regNo = regNo;
        this.rating = rating;
        this.message = message;

        LocalDateTime now = LocalDateTime.now();
        this.timestamp = now.format(DateTimeFormatter.ofPattern("dd MMM yyyy | hh:mm a"));
    }

    public String getName() { return name; }
    public String getRegNo() { return regNo; }
    public int getRating() { return rating; }
    public String getMessage() { return message; }
    public String getTimestamp() { return timestamp; }
}
