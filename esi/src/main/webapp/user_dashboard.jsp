<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <!-- Mobile‑first responsive viewport -->
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard</title>

    <style>
        /* -------------------------------------------------
           1️⃣ Reset & Base Styles
           ------------------------------------------------- */
        *, *::before, *::after {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            padding: 20px;
        }

        h3 {
            margin-bottom: 2rem;
            text-align: center;
            color: #333;
        }

        /* -------------------------------------------------
           2️⃣ Layout - Dashboard
           ------------------------------------------------- */
        .dashboard {
            display: grid;
            grid-template-columns: 250px 1fr;
            gap: 2rem;
            width: 100%;
            max-width: 1200px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            padding: 2rem;
        }

        @media (max-width: 768px) {
            .dashboard {
                grid-template-columns: 1fr;
                text-align: center;
            }
        }

        /* -------------------------------------------------
           3️⃣ Navigation Styling
           ------------------------------------------------- */
        .nav-wrapper {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        nav.menu {
            display: flex;
            flex-direction: column;
            width: 100%;
            gap: 1rem;
        }

        nav.menu a {
            display: flex;
            align-items: center;
            padding: 1rem;
            background-color: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            transition: background-color 0.3s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        nav.menu a:hover, nav.menu a:focus-visible {
            background-color: #1d4ed8;
        }

        nav.menu a:focus-visible {
            outline: 2px solid #1d4ed8;
            outline-offset: 4px;
        }

        /* -------------------------------------------------
           4️⃣ Media Styling
           ------------------------------------------------- */
        .media-wrapper {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 1.5rem;
}

.media-wrapper img {
    width: 600px;
    height: auto;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    object-fit: cover; /* Ensure the image covers the area properly */
    max-height: 500px; /* Prevent image from becoming too large */
}

        /* -------------------------------------------------
           5️⃣ Dark Mode (Optional)
           ------------------------------------------------- */
        @media (prefers-color-scheme: dark) {
            body {
                background-color: #1a202c;
                color: #e2e8f0;
            }

            .dashboard {
                background-color: #2d3748;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
            }

            nav.menu a {
                background-color: #3182ce;
            }

            nav.menu a:hover {
                background-color: #2b6cb0;
            }
        }
    </style>
</head>

<body>
    <section class="dashboard" aria-labelledby="dashboard-title">

        <!-- LEFT: Navigation ---------------------------------------------------> 
        <div class="nav-wrapper">
            <h3 id="dashboard-title">User Dashboard</h3>
            <nav class="menu" aria-label="User actions">
                <a href="UserViewAnalysisServlet">📊 View Analysis Results</a>
                <a href="UserChartServlet">📈 View Charts</a>
                <a href="feedback">💬 Feedback / Public Conversation</a>
                <a href="login_form.jsp">🚪 Logout</a>
            </nav>
        </div>

        <!-- RIGHT: Media (GIF / Video) ---------------------------------------->
        <div class="media-wrapper">
            <img src="css\ud2.png"
                 alt="Animated illustration related to the dashboard">
        </div>

    </section>
</body>
</html>
