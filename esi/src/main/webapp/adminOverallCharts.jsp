<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,net.esi.dao.AnalysisDAO,net.esi.model.AnalysisResult" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Overall Chart Analysis (Archive)</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- External font for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <style>
        /* Global Styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            color: #333;
        }

        h2 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: #333;
        }

        a {
            display: inline-block;
            margin-bottom: 20px;
            font-size: 1rem;
            text-decoration: none;
            color: #fff;
            background-color: #007bff;
            padding: 10px 20px;
            border-radius: 6px;
            transition: background-color 0.3s;
        }

        a:hover {
            background-color: #0056b3;
        }

        /* Table Styles */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
            font-size: 1rem;
            color: #333;
        }

        th {
            background-color: #007bff;
            color: white;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        /* Chart Container Styles */
        .chart-container {
            width: 100%;
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
        }

        .chart-container canvas {
            width: 100%;
            height: 400px;
            max-width: 100%;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            h2 {
                font-size: 1.5rem;
                text-align: center;
            }

            table {
                font-size: 12px;
            }

            .chart-container {
                width: 90%;
            }

            a {
                width: 100%;
                text-align: center;
                padding: 12px 0;
            }
        }

    </style>
</head>
<body>

    <h2>Overall Chart Analysis (Archive)</h2>
    <a href="admin_dashboard.jsp">Back to Dashboard</a>

    <%
        AnalysisDAO dao = new AnalysisDAO();
        List<AnalysisResult> archiveResults = dao.getAllArchiveResults();
    %>

    <!-- Table of archived results -->
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>News Title</th>
                <th>Cluster</th>
                <th>Sentiment Score</th>
                <th>Relevance Score</th>
                <th>ESI Value</th>
                <th>Analyzed On</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (AnalysisResult res : archiveResults) {
            %>
                <tr>
                    <td><%= res.getId() %></td>
                    <td><%= (res.getNewsTitle() != null && !res.getNewsTitle().trim().isEmpty()) ? res.getNewsTitle() : "Untitled" %></td>
                    <td><%= res.getCluster() %></td>
                    <td><%= res.getSentimentScore() %></td>
                    <td><%= res.getRelevanceScore() %></td>
                    <td><%= res.getEsiValue() %></td>
                    <td><%= res.getAnalyzedOn() %></td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <!-- Chart visualization -->
    <div class="chart-container">
        <canvas id="archiveChart"></canvas>
    </div>

    <script>
        const ctx = document.getElementById('archiveChart').getContext('2d');

        const archiveData = {
            labels: [<%
                for (int i = 0; i < archiveResults.size(); i++) {
                    String title = archiveResults.get(i).getNewsTitle();
                    if (title == null || title.trim().isEmpty()) {
                        title = "Untitled";
                    }
                    out.print("\"" + title.replace("\"", "'") + "\"");
                    if (i < archiveResults.size() - 1) out.print(", ");
                }
            %>],
            datasets: [
                {
                    label: 'Sentiment Score',
                    data: [<%
                        for (int i = 0; i < archiveResults.size(); i++) {
                            out.print(archiveResults.get(i).getSentimentScore());
                            if (i < archiveResults.size() - 1) out.print(", ");
                        }
                    %>],
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                },
                {
                    label: 'Relevance Score',
                    data: [<%
                        for (int i = 0; i < archiveResults.size(); i++) {
                            out.print(archiveResults.get(i).getRelevanceScore());
                            if (i < archiveResults.size() - 1) out.print(", ");
                        }
                    %>],
                    backgroundColor: 'rgba(255, 99, 132, 0.6)',
                    borderColor: 'rgba(255, 99, 132, 1)',
                    borderWidth: 1
                },
                {
                    label: 'ESI Value',
                    data: [<%
                        for (int i = 0; i < archiveResults.size(); i++) {
                            out.print(archiveResults.get(i).getEsiValue());
                            if (i < archiveResults.size() - 1) out.print(", ");
                        }
                    %>],
                    backgroundColor: 'rgba(75, 192, 192, 0.6)',
                    borderColor: 'rgba(75, 192, 192, 1)',
                    borderWidth: 1
                }
            ]
        };

        new Chart(ctx, {
            type: 'bar',
            data: archiveData,
            options: {
                responsive: true,
                plugins: {
                    title: {
                        display: true,
                        text: 'Overall Archived Analysis Results'
                    },
                    legend: {
                        position: 'bottom'
                    }
                },
                scales: {
                    x: {
                        stacked: true,
                        ticks: {
                            maxRotation: 45,
                            minRotation: 45
                        }
                    },
                    y: { 
                        beginAtZero: true
                    }
                }
            }
        });
    </script>

</body>
</html>
