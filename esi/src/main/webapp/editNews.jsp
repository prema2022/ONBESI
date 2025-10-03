<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8"%>
<%@ page import="net.esi.dao.NewsDAO, net.esi.model.News" %>

<%
    if(session == null || session.getAttribute("adminId") == null) {
        response.sendRedirect("Alogin_form.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    NewsDAO newsDAO = new NewsDAO();
    News news = newsDAO.selectNewsById(id);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit News</title>

    <!-- External Font for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <style>
        /* General Body Styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* Container Styles */
        .container {
            width: 60%;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2rem;
            color: #333;
        }

        /* Form Elements */
        label {
            font-weight: 500;
            color: #555;
            margin-bottom: 5px;
            display: block;
        }

        input[type="text"], textarea, select {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 1rem;
        }

        input[type="text"]:focus, textarea:focus, select:focus {
            outline: none;
            border-color: #4CAF50;
        }

        textarea {
            resize: vertical;
            min-height: 150px;
        }

        /* Button Styling */
        button {
            background-color: #28a745; /* Green color */
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 1rem;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #218838;
        }

        /* Back to Manage News Button */
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 20px;
            background-color: #555;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 1rem;
        }

        .back-btn:hover {
            background-color: #333;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 80%;
                padding: 20px;
            }

            h2 {
                font-size: 1.8rem;
            }
        }

    </style>
</head>
<body>

    <div class="container">
        <h2>Edit News Article</h2>

        <form action="manageNews" method="post">
            <input type="hidden" name="id" value="<%= news.getId() %>">

            <label for="title">Title:</label>
            <input type="text" name="title" value="<%= news.getTitle() %>" required>

            <label for="content">Content:</label>
            <textarea name="content" rows="6" required><%= news.getContent() %></textarea>

            <label for="category">Category:</label>
            <select name="category" required>
                <option value="ICT" <%= news.getCategory().equals("ICT") ? "selected" : "" %>>ICT</option>
                <option value="Finance" <%= news.getCategory().equals("Finance") ? "selected" : "" %>>Finance</option>
                <option value="Lifestyle" <%= news.getCategory().equals("Lifestyle") ? "selected" : "" %>>Lifestyle</option>
                <option value="General" <%= news.getCategory().equals("General") ? "selected" : "" %>>General</option>
            </select>

            <button type="submit">Update News</button>
        </form>

        <a href="manageNews.jsp" class="back-btn">Back to Manage News</a>
    </div>

</body>
</html>
