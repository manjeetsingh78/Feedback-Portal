package com.example;

import java.util.ArrayList;
import java.util.List;

public class FeedbackPortal {

    private static final List<Feedback> feedbackList = new ArrayList<>();

    public boolean addFeedback(String name, String regNo, int rating, String message) {
        if (name == null || name.trim().isEmpty()) return false;
        if (regNo == null || regNo.trim().isEmpty()) return false;
        if (message == null || message.trim().isEmpty()) return false;
        if (rating < 1 || rating > 5) return false;

        feedbackList.add(new Feedback(name, regNo, rating, message));
        return true;
    }

    public List<Feedback> getAllFeedback() {
        return feedbackList;
    }

    public int getTotalCount() {
        return feedbackList.size();
    }

    // Delete by index
    public void deleteFeedback(int index) {
        if (index >= 0 && index < feedbackList.size()) {
            feedbackList.remove(index);
        }
    }

    // Search by name or registration number
    public List<Feedback> search(String keyword) {
        List<Feedback> result = new ArrayList<>();
        for (Feedback f : feedbackList) {
            if (f.getName().toLowerCase().contains(keyword.toLowerCase()) ||
                    f.getRegNo().toLowerCase().contains(keyword.toLowerCase()) ||
                    f.getMessage().toLowerCase().contains(keyword.toLowerCase())) {
                result.add(f);
            }
        }
        return result;
    }
}
