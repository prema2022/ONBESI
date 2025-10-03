package net.esi.controller;

import net.esi.dao.UserDAO;
import net.esi.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("signup".equals(action)) {
            signup(request, response);
        } else if ("login".equals(action)) {
            login(request, response);
        }
    }

    private void signup(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("txt");
        String email = request.getParameter("email");
        String password = request.getParameter("pswd");

        if (username == null || email == null || password == null || username.isEmpty() || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("signup.jsp?error=Missing fields");
            return;
        }

        // Invalidate any existing session to prevent conflicts
        request.getSession().invalidate();

        User newUser = new User(username, email, password);
        boolean isInserted = userDAO.insertUser(newUser);

        if (isInserted) {
            User savedUser = userDAO.selectUserByEmail(email); // Fetch user to get the user ID
            HttpSession session = request.getSession();
            session.setAttribute("user_id", savedUser.getId()); // Store user ID
            session.setAttribute("username", savedUser.getUsername());
            session.setAttribute("email", savedUser.getEmail());

            response.sendRedirect("login_form.jsp");
        } else {
            response.sendRedirect("signup.jsp?error=Signup failed");
        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("pswd");

        if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
            response.sendRedirect("login_form.jsp?error=Missing credentials");
            return;
        }

        User user = userDAO.selectUserByEmail(email);

        if (user != null && user.getPassword().equals(password)) {
            // Invalidate old session before creating a new one
            request.getSession().invalidate();

            HttpSession session = request.getSession();
            session.setAttribute("userId", user.getId()); // Store user ID
            session.setAttribute("username", user.getUsername());
            session.setAttribute("email", user.getEmail());

            response.sendRedirect("user_dashboard.jsp");
        } else {
            response.sendRedirect("login_form.jsp?error=Invalid credentials");
        }
    }
}
