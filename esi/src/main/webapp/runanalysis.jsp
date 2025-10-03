<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="net.esi.model.AnalysisResult" %>
<!DOCTYPE html>
<html>
<head>
    <title>Run Analysis</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        h2 { color: #ff4f5a; }
        .btn { padding: 10px 15px; background: #ff4f5a; color: white; text-decoration: none; border-radius: 5px; }
        .btn:hover { background: #e23e4a; }
    </style>
</head>
<body>
    <h2>News Analysis Results</h2>

    <a href="admin_dashboard.jsp" class="btn">Back to Dashboard</a>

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
            List<AnalysisResult> results = (List<AnalysisResult>) request.getAttribute("results");
            if (results != null) {
                for (AnalysisResult r : results) {
        %>
        <tr>
            <td><%= r.getId() %></td>
            <td><%= r.getNewsTitle() %></td>
            <td><%= r.getCluster() %></td>
            <td><%= r.getSentimentScore() %></td>
            <td><%= r.getRelevanceScore() %></td>
            <td><%= r.getEsiValue() %></td>
            <td><%= r.getAnalyzedOn() %></td>
        </tr>
        <%      }
            }
        %>
    </table>
</body>
</html>
