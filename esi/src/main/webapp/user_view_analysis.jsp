<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,net.esi.model.AnalysisResult" %>
<%
    // 🚨 SESSION VALIDATION
    HttpSession session1 = request.getSession(false); // Don't create new session
    if (session == null || session.getAttribute("userId") == null) {
        response.sendRedirect("login_form.jsp?error=Please login first");
        return;
    }

    // ✅ Continue if user is authenticated
    List<AnalysisResult> results = (List<AnalysisResult>) request.getAttribute("results");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User - View Analysis Results</title>

    <style>
        /* -------------------------------------------------
           1️⃣ Global Styles
           ------------------------------------------------- */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f7f6;
            margin: 40px;
            color: #333;
        }

        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 2rem;
            font-size: 2rem;
        }

        /* -------------------------------------------------
           2️⃣ Table Styles
           ------------------------------------------------- */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            font-size: 0.9rem;
            border: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        /* -------------------------------------------------
           3️⃣ Button Styles
           ------------------------------------------------- */
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 15px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 1rem;
            text-align: center;
            transition: background-color 0.3s ease;
        }

        .back-btn:hover {
            background-color: #0056b3;
        }

        /* -------------------------------------------------
           4️⃣ Responsive Design
           ------------------------------------------------- */
        @media (max-width: 768px) {
            table {
                font-size: 0.8rem;
            }

            th, td {
                padding: 8px;
            }

            .back-btn {
                width: 100%;
                padding: 12px 0;
                text-align: center;
            }
        }

    </style>
</head>
<body>
    <h2>📊 News Analysis Results</h2>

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
            if (results != null && !results.isEmpty()) {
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
            } else {
        %>
        <tr><td colspan="7">No analysis results available</td></tr>
        <% } %>
    </table>

    <a href="user_dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>
</body>
</html>
