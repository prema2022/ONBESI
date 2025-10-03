<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Flip Card Auth</title>
    <style>
        :root {
            --primary-color: #ff4f5a;
            --white: #ffffff;
            --gray: #f2f2f2;
            --gray-2: #757575;
        }

        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            background-color: var(--gray);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card-container {
            width: 400px;
            height: 480px;
            perspective: 1000px;
        }

        .card {
            width: 100%;
            height: 100%;
            position: relative;
            transform-style: preserve-3d;
            transition: transform 0.8s ease-in-out;
        }

        .card.flipped {
            transform: rotateY(180deg);
        }

        .card-side {
            position: absolute;
            width: 100%;
            height: 100%;
            backface-visibility: hidden;
            background-color: var(--white);
            border-radius: 1rem;
            box-shadow: rgba(0, 0, 0, 0.1) 0px 10px 25px;
            padding: 2rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .card-side.back {
            transform: rotateY(180deg);
        }

        .form-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .input-group {
            margin-bottom: 1rem;
        }

        .input-group input {
            width: 100%;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            border: 1px solid var(--gray-2);
            border-radius: 0.5rem;
            outline: none;
        }

        button {
            margin-top: 1rem;
            padding: 0.75rem;
            background-color: var(--primary-color);
            color: var(--white);
            font-size: 1rem;
            border: none;
            border-radius: 0.5rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #e23e4a;
            color: white;
        }

        .toggle-btn {
            margin-top: 1rem;
            background: none;
            color: var(--primary-color);
            border: none;
            font-weight: 500;
            cursor: pointer;
            text-decoration: underline;
        }

    </style>
</head>
<body>

    <div class="card-container">
        <div class="card" id="auth-card">

            <!-- FRONT SIDE: Sign Up -->
            <div class="card-side front">
                <div class="form-title">Sign Up</div>
                <form action="auth" method="post">
                    <input type="hidden" name="action" value="signup">
                    <div class="input-group">
                        <input type="text" name="txt" placeholder="Username" required>
                    </div>
                    <div class="input-group">
                        <input type="email" name="email" placeholder="Email" required>
                    </div>
                    <div class="input-group">
                        <input type="password" name="pswd" placeholder="Password" required>
                    </div>
                    <button type="submit">Create Account</button>
                </form>
                <button class="toggle-btn" onclick="flipCard()">Already have an account? Sign in</button>
            </div>

            <!-- BACK SIDE: Sign In -->
            <div class="card-side back">
                <div class="form-title">Sign In</div>
                <form action="auth" method="post">
                    <input type="hidden" name="action" value="login">
                    <div class="input-group">
                        <input type="email" name="email" placeholder="Email" required>
                    </div>
                    <div class="input-group">
                        <input type="password" name="pswd" placeholder="Password" required>
                    </div>
                    <button type="submit">Login</button>
                </form>
                <button class="toggle-btn" onclick="flipCard()">Don't have an account? Sign up</button>
            </div>

        </div>
    </div>

    <script>
        const card = document.getElementById('auth-card');

        function flipCard() {
            card.classList.toggle('flipped');
        }
    </script>

</body>
</html>

