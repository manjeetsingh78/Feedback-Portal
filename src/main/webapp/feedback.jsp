<%@ page import="com.example.FeedbackPortal" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<html>
<head>
    <title>Submit Feedback</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            margin: 0;
        }
        .container {
            width: 45%;
            margin: 60px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        label {
            font-weight: bold;
            display: block;
            margin-top: 15px;
        }
        input, textarea, select {
            width: 95%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
            outline: none;
        }
        textarea {
            resize: none;
            height: 100px;
        }
        input:focus, textarea:focus, select:focus {
            border-color: #4a90e2;
            box-shadow: 0 0 8px rgba(0,0,0,0.1);
        }
        button {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            background: #4a90e2;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        button:hover {
            background: #357ABD;
        }
        .message {
            text-align: center;
            margin-top: 15px;
            font-size: 16px;
        }
        .btn {
            display: block;
            text-align: center;
            margin-top: 20px;
            background: #4a90e2;
            color: white;
            padding: 10px;
            border-radius: 8px;
            text-decoration: none;
        }
        .btn:hover {
            background: #357ABD;
        }
    </style>

</head>
<body>

<div class="container">
    <h2>Submit Feedback</h2>

    <form method="post">

        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Registration Number:</label>
        <input type="text" name="regno" required>

        <label>Rating:</label>
        <select name="rating" required>
            <option value="1">⭐</option>
            <option value="2">⭐⭐</option>
            <option value="3">⭐⭐⭐</option>
            <option value="4">⭐⭐⭐⭐</option>
            <option value="5">⭐⭐⭐⭐⭐</option>
        </select>

        <label>Feedback Message:</label>
        <textarea name="message" placeholder="Write your feedback..."></textarea>

        <button type="submit">Submit</button>
    </form>

<%
    if (request.getMethod().equalsIgnoreCase("POST")) {

        FeedbackPortal portal = new FeedbackPortal();

        String name = request.getParameter("name");
        String regNo = request.getParameter("regno");
        int rating = Integer.parseInt(request.getParameter("rating"));
        String message = request.getParameter("message");

        boolean status = portal.addFeedback(name, regNo, rating, message);

        if (status) {
%>
            <p class="message" style="color: green;">✓ Feedback submitted successfully!</p>
<%
        } else {
%>
            <p class="message" style="color: red;">✗ All fields are required (Rating must be 1–5).</p>
<%
        }
    }
%>

    <a class="btn" href="view.jsp">View All Feedback</a>
</div>

</body>
</html>
