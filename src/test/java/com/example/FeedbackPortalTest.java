package com.example;

import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class FeedbackPortalTest {

    FeedbackPortal portal = new FeedbackPortal();

    @BeforeEach
    void clearList() {
        portal.getAllFeedback().clear();  // Reset the list before each test
    }

    @Test
    void testAddValidFeedback() {
        boolean result = portal.addFeedback(
                "Ram Baghel",
                "REG123",
                5,
                "Excellent course!"
        );
        Assertions.assertTrue(result);
    }

    @Test
    void testRejectEmptyName() {
        boolean result = portal.addFeedback(
                "",
                "REG001",
                4,
                "Good course"
        );
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectEmptyRegNo() {
        boolean result = portal.addFeedback(
                "Manjeet",
                "",
                4,
                "Nice teaching"
        );
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectInvalidRating() {
        boolean result = portal.addFeedback(
                "Aman",
                "REG777",
                0,
                "Bad rating test"
        );
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectEmptyMessage() {
        boolean result = portal.addFeedback(
                "Rohit",
                "REG900",
                5,
                ""
        );
        Assertions.assertFalse(result);
    }

    @Test
    void testFeedbackRetrieval() {
        portal.addFeedback("Aarav", "REG001", 4, "Very helpful");
        Assertions.assertFalse(portal.getAllFeedback().isEmpty());
    }

    @Test
    void testDeleteFeedback() {
        portal.addFeedback("Test", "REG100", 5, "To be deleted");

        int initialSize = portal.getAllFeedback().size();

        portal.deleteFeedback(0);

        int newSize = portal.getAllFeedback().size();

        Assertions.assertEquals(initialSize - 1, newSize);
    }

    @Test
    void testTimestampFormat() {
        portal.addFeedback("Ravi", "REG500", 4, "Nice course");

        Feedback fb = portal.getAllFeedback().get(0);

        String timestamp = fb.getTimestamp();

        // Example Format: 14 Nov 2025 | 10:42 AM
        Assertions.assertTrue(
                timestamp.matches("\\d{2} [A-Za-z]{3} \\d{4} \\| \\d{2}:\\d{2} [AP]M"),
                "Timestamp format is incorrect!"
        );
    }

    @Test
    void testRejectNullName() {
        boolean result = portal.addFeedback(null, "REG123", 4, "Good");
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectNullRegNo() {
        boolean result = portal.addFeedback("Amit", null, 3, "Nice");
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectNullMessage() {
        boolean result = portal.addFeedback("Sam", "REG900", 5, null);
        Assertions.assertFalse(result);
    }

    @Test
    void testRejectNullRating() {
        boolean result = portal.addFeedback("Karan", "REG567", -1, "Bad rating");
        Assertions.assertFalse(result);
    }

    @Test
    void testMultipleFeedback() {
        portal.addFeedback("A", "REG1", 5, "Excellent");
        portal.addFeedback("B", "REG2", 4, "Good");
        portal.addFeedback("C", "REG3", 3, "Average");

        Assertions.assertEquals(3, portal.getAllFeedback().size());
    }
}
