<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("adminId") == null) {
        response.sendRedirect("Alogin_form.jsp?error=loginRequired");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<title>Add News Article</title>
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

    /* Container Styles */
    .container {
        width: 60%;
        margin: 50px auto;
        background: #fff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.1);
    }

    /* Header Styles */
    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 2rem;
        color: #333;
    }

    /* Form Label Styling */
    label {
        font-weight: 500;
        color: #555;
        margin-bottom: 5px;
        display: block;
    }

    /* Form Input Fields */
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

    /* Button Styles */
    button {
        background-color: #4CAF50; /* Green color */
        color: white;
        border: none;
        padding: 12px 20px;
        border-radius: 6px;
        cursor: pointer;
        font-size: 1rem;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #45a049;
    }

    .back-btn {
        background-color: #555;
        margin-top: 15px;
        padding: 12px 20px;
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
        <h2>Add News Article</h2>
        
        <form action="addNews" method="post">
            <label for="title">News Title:</label>
            <input type="text" id="title" name="title" required placeholder="Enter the news title">

            <label for="content">Content:</label>
            <textarea id="content" name="content" rows="5" required placeholder="Enter the content of the article"></textarea>

            <label for="category">Category:</label>
            <select id="category" name="category" required>
                <option value="">-- Select Category --</option>
                <option value="Economy">Economy</option>
                <option value="Finance">Finance</option>
                <option value="Market">Market</option>
                <option value="Policy">Policy</option>
            </select>

            <button type="submit">Add News</button>
        </form>

        <form action="admin_dashboard.jsp">
            <button type="submit" class="back-btn">Back to Dashboard</button>
        </form>
    </div>

</body>
</html>
