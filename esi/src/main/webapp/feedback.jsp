<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="net.esi.model.Comment" %>

<%
    HttpSession session1 = request.getSession(false);
    Integer userId = null;
    if (session1 != null) {
        userId = (Integer) session1.getAttribute("userId");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Feedback / Public Conversation</title>

    <style>
        /* Global Styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }

        /* Container */
        .container {
            max-width: 800px;
            margin: 40px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        /* Feedback Form */
        .comment-box {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #fafafa;
            border-radius: 8px;
            border: 1px solid #ddd;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        textarea {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border-radius: 8px;
            border: 1px solid #ddd;
            font-size: 1rem;
            resize: vertical;
        }

        button {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            font-size: 1rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #0056b3;
        }

        .error, .success {
            text-align: center;
            font-size: 1.1rem;
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 5px;
        }

        .error {
            color: red;
            background-color: #ffe6e6;
        }

        .success {
            color: green;
            background-color: #e6ffe6;
        }

        /* Comment Section */
        .comment-author {
            font-weight: bold;
            color: #444;
        }

        .comment-content {
            margin: 10px 0;
            color: #555;
        }

        .comment-date {
            font-size: 0.9rem;
            color: #777;
        }

        .comment-box {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f7f7f7;
            border-radius: 8px;
            border: 1px solid #ddd;
        }

        .comment-box:hover {
            background-color: #fafafa;
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
        }

        /* Report Form */
        .report-form {
            margin-top: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .report-form input[type="text"] {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
            flex-grow: 1;
            font-size: 0.9rem;
        }

        .report-form button {
            background-color: #dc3545;
            padding: 8px 15px;
            font-size: 0.9rem;
            border: none;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .report-form button:hover {
            background-color: #c82333;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
                width: 90%;
            }

            textarea {
                font-size: 0.9rem;
            }

            button, .report-form button {
                width: 100%;
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Feedback / Public Conversation</h1>

    <% if (request.getParameter("error") != null) { %>
        <p class="error"><%= request.getParameter("error") %></p>
    <% } %>

    <% if (request.getParameter("success") != null) { %>
        <p class="success"><%= request.getParameter("success") %></p>
    <% } %>

    <% if (userId != null) { %>
        <form action="feedback" method="post">
            <input type="hidden" name="action" value="addComment" />
            <textarea name="content" rows="4" placeholder="Write your comment here..." required></textarea><br/>
            <button type="submit">Post Comment</button>
        </form>
    <% } else { %>
        <p><a href="login_form.jsp" style="color: #007bff;">Login</a> to post comments.</p>
    <% } %>

    <hr />

    <h2>Comments</h2>
    <%
        List<Comment> comments = (List<Comment>) request.getAttribute("comments");
        if (comments != null && !comments.isEmpty()) {
            for (Comment c : comments) {
    %>
        <div class="comment-box">
            <div class="comment-author">Anonymous says:</div>
            <div class="comment-content"><%= c.getContent() %></div>
            <div class="comment-date"><%= c.getCreatedAt() %></div>

            <% if (userId != null) { %>
                <form class="report-form" action="feedback" method="post" onsubmit="return confirm('Report this comment?');">
                    <input type="hidden" name="action" value="reportComment" />
                    <input type="hidden" name="commentId" value="<%= c.getId() %>" />
                    <input type="text" name="reason" placeholder="Reason for reporting" required />
                    <button type="submit">Report</button>
                </form>
            <% } %>
        </div>
    <%
            }
        } else {
    %>
        <p>No comments yet.</p>
    <% } %>
</div>
</body>
</html>
