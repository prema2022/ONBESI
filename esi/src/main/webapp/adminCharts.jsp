<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,net.esi.dao.AnalysisDAO,net.esi.model.AnalysisResult" %>
<%
    AnalysisDAO dao = new AnalysisDAO();
    List<AnalysisResult> results = dao.getAllResults();

    // Prepare datasets
    Map<String, Integer> clusterCount = new HashMap<>();
    int positive = 0, negative = 0, neutral = 0;

    for (AnalysisResult r : results) {
        // cluster distribution
        clusterCount.put(r.getCluster(), clusterCount.getOrDefault(r.getCluster(), 0) + 1);

        // sentiment distribution
        if (r.getSentimentScore() > 0) positive++;
        else if (r.getSentimentScore() < 0) negative++;
        else neutral++;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Charts</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <!-- External font for better typography -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            color: #333;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
            font-size: 2rem;
        }

        a {
            text-decoration: none;
            color: #007bff;
            font-size: 1rem;
        }

        /* Back button styles */
        .back-btn {
            display: inline-block;
            padding: 12px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 1rem;
            transition: background-color 0.3s ease;
            margin-bottom: 30px;
        }

        .back-btn:hover {
            background-color: #0056b3;
        }

        /* Table layout for charts */
        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }

        td {
            padding: 20px;
            text-align: center;
            vertical-align: middle;
            width: 50%;  /* Ensures both columns take equal width */
        }

        .chart-container {
            height: 400px;  /* Fixed height for equal sizing */
            width: 100%;  /* Take up full width within the table cell */
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            background-color: #fff;
            padding: 20px;
        }

        /* Responsive Design for smaller screens */
        @media (max-width: 768px) {
            table {
                width: 100%;  /* Full width for smaller screens */
            }

            td {
                display: block;
                width: 100%; /* Ensures the table cells stack vertically */
                margin-bottom: 20px;
            }

            .chart-container {
                width: 90%; /* Take up most of the screen width */
                margin: 0 auto;
            }

            h2 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>

    <h2>News Analysis Charts</h2>

    <!-- Back to Dashboard Button -->
    <a href="admin_dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <!-- Table for charts -->
    <table>
        <tr>
            <td>
                <!-- Cluster Distribution Chart (Pie chart on the left) -->
                <div class="chart-container">
                    <canvas id="clusterChart"></canvas>
                </div>
            </td>
            <td>
                <!-- Sentiment Distribution Chart (Bar chart on the right) -->
                <div class="chart-container">
                    <canvas id="sentimentChart"></canvas>
                </div>
            </td>
        </tr>
    </table>

    <script>
        // --- Cluster Distribution ---
        const clusterLabels = [<% for (String c : clusterCount.keySet()) { %> "<%= c %>", <% } %>];
        const clusterData = [<% for (String c : clusterCount.keySet()) { %> <%= clusterCount.get(c) %>, <% } %>];

        new Chart(document.getElementById("clusterChart"), {
            type: "pie",
            data: {
                labels: clusterLabels,
                datasets: [{
                    data: clusterData,
                    backgroundColor: ["#36A2EB", "#FF6384", "#FFCE56", "#4BC0C0", "#9966FF"],
                    borderColor: "#fff",
                    borderWidth: 2
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    title: { 
                        display: true, 
                        text: "Cluster Distribution", 
                        font: { size: 18 } 
                    }
                }
            }
        });

        // --- Sentiment Distribution ---
        new Chart(document.getElementById("sentimentChart"), {
            type: "bar",
            data: {
                labels: ["Positive", "Negative", "Neutral"],
                datasets: [{
                    label: "Sentiment Count",
                    data: [<%= positive %>, <%= negative %>, <%= neutral %>],
                    backgroundColor: ["#4CAF50", "#F44336", "#9E9E9E"],
                    borderColor: ["#4CAF50", "#F44336", "#9E9E9E"],
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    title: { 
                        display: true, 
                        text: "Sentiment Distribution", 
                        font: { size: 18 } 
                    }
                },
                scales: {
                    y: { 
                        beginAtZero: true,
                        ticks: {
                            stepSize: 1
                        }
                    }
                }
            }
        });
    </script>

</body>
</html>
