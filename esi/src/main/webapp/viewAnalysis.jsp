<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="net.esi.model.AnalysisResult" %>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    if (session.getAttribute("adminId") == null) {
        response.sendRedirect("Alogin_form.jsp");
        return;
    }
    List<AnalysisResult> results = (List<AnalysisResult>) request.getAttribute("results");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Analysis Results</title>

    <!-- External Font for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <style>
        /* General Body Styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* Container for Content */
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

        /* Table Styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
            font-size: 1rem;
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

        /* Button Styling */
        button {
            background-color: #28a745;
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

        /* Success Message */
        .success-message {
            color: green;
            text-align: center;
            font-size: 1rem;
            margin-bottom: 20px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                width: 90%;
                padding: 20px;
            }

            h2 {
                font-size: 1.8rem;
            }

            th, td {
                padding: 8px;
                font-size: 0.9rem;
            }
        }
    </style>

</head>
<body>

    <div class="container">
        <h2>News Analysis Results</h2>

        <!-- Back to Dashboard Button -->
        <a href="admin_dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

        <br/><br/>

        <!-- Display the Success Message -->
        <% String msg = request.getParameter("message");
        if (msg != null) { %>
            <p class="success-message"><%= msg %></p>
        <% } %>

        <!-- Results Table -->
        <table>
            <tr>
                <th>ID</th>
                <th>News Title</th>
                <th>Cluster</th>
                <th>Sentiment Score</th>
                <th>Relevance</th>
                <th>ESI Value</th>
                <th>Analyzed On</th>
            </tr>
            <%
                if (results != null) {
                    for (AnalysisResult res : results) {
            %>
            <tr>
                <td><%= res.getId() %></td>
                <td><%= res.getNewsTitle() %></td>
                <td><%= res.getCluster() %></td>
                <td><%= res.getSentimentScore() %></td>
                <td><%= res.getRelevanceScore() %></td>
                <td><%= res.getEsiValue() %></td>
                <td><%= res.getAnalyzedOn() %></td>
            </tr>
            <%
                    }
                }
            %>
        </table>

        <!-- Archive Button -->
        <form action="ArchiveAnalysisServlet" method="post">
            <button type="submit">Archive Current Results</button>
        </form>
    </div>

</body>
</html>
