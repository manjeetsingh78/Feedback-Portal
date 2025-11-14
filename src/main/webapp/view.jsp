<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.FeedbackPortal" %>
<%@ page import="com.example.Feedback" %>

<html>
<head>
    <title>All Feedback</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            margin: 0;
        }
        .container {
            width: 60%;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,.2);
        }
        h2 { text-align: center; }
        .count {
            text-align: center;
            font-weight: bold;
            margin-bottom: 20px;
        }
        .search-box {
            text-align: center;
            margin-bottom: 20px;
        }
        .card {
            background: #fafafa;
            padding: 15px;
            margin-bottom: 12px;
            border-left: 5px solid #4a90e2;
            border-radius: 8px;
            box-shadow: 0 0 5px rgba(0,0,0,.1);
        }
        .stars {
            color: #f4b400;
            font-size: 18px;
        }
        .delete-btn {
            color: white;
            background: red;
            padding: 5px 10px;
            border-radius: 6px;
            text-decoration: none;
            float: right;
        }
        .btn {
            display: block;
            width: 200px;
            margin: 20px auto;
            text-align: center;
            background: #4a90e2;
            color: white;
            padding: 10px;
            border-radius: 6px;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>All Feedback</h2>

<%
    FeedbackPortal portal = new FeedbackPortal();

    // Handle deletion
    if (request.getParameter("delete") != null) {
        int index = Integer.parseInt(request.getParameter("delete"));
        portal.deleteFeedback(index);
    }

    // Handle search
    String searchKey = request.getParameter("search");
    List<Feedback> list;

    if (searchKey != null && !searchKey.trim().isEmpty()) {
        list = portal.search(searchKey);
    } else {
        list = portal.getAllFeedback();
    }
%>

    <div class="count">Total Feedback: <%= portal.getTotalCount() %></div>

    <div class="search-box">
        <form>
            <input type="text" name="search" placeholder="Search by name, reg no, message" style="width:60%;padding:8px;">
            <button type="submit">Search</button>
        </form>
    </div>

<%
    int index = 0;
    for (Feedback fb : list) {
%>

    <div class="card">
        <a class="delete-btn" href="view.jsp?delete=<%= index %>">Delete</a>

        <p><b>Name:</b> <%= fb.getName() %></p>
        <p><b>Reg No:</b> <%= fb.getRegNo() %></p>

        <p class="stars">
            <% for (int i = 1; i <= fb.getRating(); i++) { %>
                ⭐
            <% } %>
        </p>

        <p><b>Feedback:</b> <%= fb.getMessage() %></p>
        <p style="color:gray;font-size:13px;">
            <b>Submitted:</b> <%= fb.getTimestamp() %>
        </p>
    </div>

<%
        index++;
    }
%>

    <a class="btn" href="feedback.jsp">Submit More Feedback</a>
</div>

</body>
</html>
