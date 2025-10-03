<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,net.esi.model.AnalysisResult,net.esi.dao.AnalysisDAO"%>

<%
    AnalysisDAO dao = new AnalysisDAO();
    List<AnalysisResult> archiveResults = dao.getAllArchiveResults();
    Set<String> clusters = new HashSet<>();
    for (AnalysisResult r : archiveResults) {
        if (r.getCluster() != null) {
            clusters.add(r.getCluster());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>📊 Archive Chart Analysis</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; background: #f4f4f4; }
        h2 { color: #333; margin-bottom: 20px; text-align: center; font-size: 2rem; }

        .controls {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .controls select, .controls input {
            padding: 10px;
            margin-right: 10px;
            border-radius: 8px;
            border: 1px solid #ddd;
            background-color: #fff;
            font-size: 1rem;
            width: 200px;
        }

        .controls input {
            width: 250px;
        }

        .controls label {
            font-size: 1.1rem;
            color: #333;
            margin-right: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            font-size: 0.9rem;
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

        .chart-container {
            margin-top: 40px;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1rem;
            transition: background-color 0.3s ease;
            text-align: center;
        }

        .back-btn:hover {
            background-color: #0056b3;
        }

        /* Responsive styles */
        @media (max-width: 768px) {
            .controls {
                flex-direction: column;
                align-items: center;
            }
            .controls select, .controls input {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>
</head>
<body>

    <h2>📊 Archive Chart Analysis</h2>
    <a href="user_dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>

    <!-- Table -->
    <table id="dataTable">
        <thead>
            <tr>
                <th>ID</th>
                <th>News Title</th>
                <th>Cluster</th>
                <th>Sentiment</th>
                <th>Relevance</th>
                <th>ESI</th>
                <th>Analyzed On</th>
            </tr>
        </thead>
        <tbody>
        <% for (AnalysisResult res : archiveResults) { %>
            <tr>
                <td><%= res.getId() %></td>
                <td><%= res.getNewsTitle() != null ? res.getNewsTitle().replace("\"", "'") : "Untitled" %></td>
                <td><%= res.getCluster() %></td>
                <td><%= res.getSentimentScore() %></td>
                <td><%= res.getRelevanceScore() %></td>
                <td><%= res.getEsiValue() %></td>
                <td><%= res.getAnalyzedOn() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
    
    <br>
    <div class="controls">
        <label>Filter by Cluster:</label>
        <select id="clusterFilter">
            <option value="All">All</option>
            <% for (String c : clusters) { %>
                <option value="<%= c %>"><%= c %></option>
            <% } %>
        </select>

        <label>Sort by:</label>
        <select id="sortField">
            <option value="sentimentScore">Sentiment Score</option>
            <option value="relevanceScore">Relevance Score</option>
            <option value="esiValue">ESI Value</option>
            <option value="analyzedOn">Analyzed On</option>
        </select>
        <select id="sortOrder">
            <option value="desc">Descending</option>
            <option value="asc">Ascending</option>
        </select>

        <label>Search Title:</label>
        <input type="text" id="searchInput" placeholder="Search...">
    </div>

    <!-- Chart -->
    <div class="chart-container">
        <canvas id="archiveChart" height="200"></canvas>
    </div>

    <script>
        const table = document.getElementById('dataTable').getElementsByTagName('tbody')[0];
        const clusterFilter = document.getElementById('clusterFilter');
        const sortField = document.getElementById('sortField');
        const sortOrder = document.getElementById('sortOrder');
        const searchInput = document.getElementById('searchInput');
        let chart;

        function getTableData() {
            const rows = Array.from(table.getElementsByTagName('tr'));
            let data = rows.map(row => {
                const cells = row.getElementsByTagName('td');
                return {
                    id: cells[0].innerText,
                    title: cells[1].innerText,
                    cluster: cells[2].innerText,
                    sentimentScore: parseFloat(cells[3].innerText),
                    relevanceScore: parseFloat(cells[4].innerText),
                    esiValue: parseFloat(cells[5].innerText),
                    analyzedOn: new Date(cells[6].innerText)
                };
            });

            // Filter
            const selectedCluster = clusterFilter.value;
            if (selectedCluster !== "All") {
                data = data.filter(d => d.cluster === selectedCluster);
            }

            // Search
            const search = searchInput.value.toLowerCase();
            if (search) {
                data = data.filter(d => d.title.toLowerCase().includes(search));
            }

            // Sort
            const field = sortField.value;
            const order = sortOrder.value;

            data.sort((a, b) => {
                let aVal = a[field];
                let bVal = b[field];

                if (field === "analyzedOn") {
                    aVal = a.analyzedOn.getTime();
                    bVal = b.analyzedOn.getTime();
                }

                return order === 'asc' ? aVal - bVal : bVal - aVal;
            });

            return data;
        }

        function renderChart() {
            const data = getTableData();
            const labels = data.map(d => d.title);
            const sentiment = data.map(d => d.sentimentScore);
            const relevance = data.map(d => d.relevanceScore);
            const esi = data.map(d => d.esiValue);

            const ctx = document.getElementById('archiveChart').getContext('2d');
            if (chart) chart.destroy();

            chart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: labels,
                    datasets: [
                        {
                            label: 'Sentiment',
                            data: sentiment,
                            backgroundColor: ctx.createLinearGradient(0, 0, 0, 400),
                            borderColor: 'rgba(54, 162, 235, 1)',
                            borderWidth: 1
                        },
                        {
                            label: 'Relevance',
                            data: relevance,
                            backgroundColor: ctx.createLinearGradient(0, 0, 0, 400),
                            borderColor: 'rgba(255, 99, 132, 1)',
                            borderWidth: 1
                        },
                        {
                            label: 'ESI Value',
                            data: esi,
                            backgroundColor: ctx.createLinearGradient(0, 0, 0, 400),
                            borderColor: 'rgba(75, 192, 192, 1)',
                            borderWidth: 1
                        }
                    ]
                },
                options: {
                    responsive: true,
                    plugins: {
                        title: {
                            display: true,
                            text: '📊 Filtered Archive Analysis Chart',
                            font: { size: 20 }
                        },
                        legend: {
                            position: 'top'
                        }
                    },
                    scales: {
                        x: {
                            ticks: {
                                autoSkip: false,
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
        }

        clusterFilter.addEventListener('change', renderChart);
        sortField.addEventListener('change', renderChart);
        sortOrder.addEventListener('change', renderChart);
        searchInput.addEventListener('keyup', renderChart);

        // Initial chart
        renderChart();
    </script>

</body>
</html>
