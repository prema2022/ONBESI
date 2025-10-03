<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    
    <!-- Include Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">

    <style>
        /* General Body Styles */
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
            color: #333;
        }

        /* Container for Dashboard */
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #444;
            margin-bottom: 30px;
            font-size: 2rem;
        }

        /* Navigation List */
        ul {
            list-style: none;
            padding: 0;
            margin: 0;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 15px;
            text-align: center;
        }

        li {
            background-color: #007bff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        li a {
            display: block;
            padding: 20px;
            color: white;
            text-decoration: none;
            font-size: 1.1rem;
            font-weight: 500;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }

        li a:hover {
            background-color: #0056b3;
            transform: translateY(-5px);
        }

        li a:active {
            background-color: #004085;
        }

        li i {
            font-size: 1.5rem;
            margin-right: 10px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            ul {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 480px) {
            ul {
                grid-template-columns: 1fr;
            }
        }

    </style>
</head>
<body>

    <div class="container">
        <h2>Admin Dashboard</h2>

        <ul>
            <li>
                <a href="addNews.jsp">
                    <i class="fas fa-plus-circle"></i> Add News Article
                </a>
            </li>
            <li>
                <a href="manageNews.jsp">
                    <i class="fas fa-edit"></i> Manage Articles
                </a>
            </li>
            <li>
                <a href="runAnalysis">
                    <i class="fas fa-cogs"></i> Run Analysis
                </a>
            </li>
            <li>
                <a href="ViewAnalysisServlet">
                    <i class="fas fa-chart-line"></i> View Analysis Results
                </a>
            </li>
            <li>
                <a href="adminCharts.jsp">
                    <i class="fas fa-chart-bar"></i> View Charts
                </a>
            </li>
            <li>
                <a href="ViewArchiveChartServlet">
                    <i class="fas fa-chart-pie"></i> View Overall Charts
                </a>
            </li>
            <li>
                <a href="reportedComments" >
                    <i class="fas fa-flag"></i> Reported Comments Actions
                </a>
            </li>
            <li style="background-color: red";>
                <a href="Alogin_form.jsp" >
                    <i class="fa-solid fa-right-from-bracket"></i>Logout
                </a>
            </li>
        </ul>
    </div>

</body>
</html>
