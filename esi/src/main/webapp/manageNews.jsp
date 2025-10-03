<%@ page language="java" contentType="text/html; charset=ISO-8859-1" 
    pageEncoding="ISO-8859-1"%>
<%@ page import="net.esi.dao.NewsDAO, net.esi.model.News, java.util.List" %>

<%
    if(session == null || session.getAttribute("adminId") == null) {
        response.sendRedirect("Alogin_form.jsp");
        return;
    }

    NewsDAO newsDAO = new NewsDAO();
    List<News> newsList = newsDAO.selectAllNews();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Manage News</title>

    <!-- External Fonts -->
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

        /* Container */
        .container {
            width: 80%;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 2rem;
        }

        /* Table Styles */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
            font-weight: 500;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        /* Action Links (Edit/Delete) */
        a {
            text-decoration: none;
            padding: 8px 15px;
            color: #fff;
            border-radius: 5px;
            font-weight: 500;
            transition: background-color 0.3s ease;
        }

        a:hover {
            opacity: 0.8;
        }

        .edit-btn {
            background-color: #28a745;
        }

        .delete-btn {
            background-color: #dc3545;
        }

        /* Back Button */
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
                width: 95%;
                padding: 20px;
            }

            th, td {
                padding: 8px;
            }
        }

    </style>
</head>
<body>

    <div class="container">
        <h2>Manage News Articles</h2>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Date Added</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% for(News n : newsList) { %>
                    <tr>
                        <td><%= n.getId() %></td>
                        <td><%= n.getTitle() %></td>
                        <td><%= n.getCategory() %></td>
                        <td><%= n.getDateAdded() %></td>
                        <td>
                            <a href="editNews.jsp?id=<%= n.getId() %>" class="edit-btn">Edit</a>
                            <a href="manageNews?action=delete&id=<%= n.getId() %>" class="delete-btn" 
                               onclick="return confirm('Are you sure you want to delete this article?');">Delete</a>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>

        <a href="admin_dashboard.jsp" class="back-btn">Back to Dashboard</a>
    </div>

</body>
</html>
