package net.esi.controller;

import net.esi.dao.AdminDAO;
import net.esi.model.Admin;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/adminauth")
public class AdminServlet extends HttpServlet {
    private AdminDAO adminDAO;

    public void init() {
        adminDAO = new AdminDAO();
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
            throws IOException {
        String username = request.getParameter("txt");
        String email = request.getParameter("email");
        String password = request.getParameter("pswd");

        Admin newAdmin = new Admin(username, email, password);
        adminDAO.insertUser(newAdmin);

        // ✅ Redirect to same admin login/register page after signup
        response.sendRedirect("Alogin_form.jsp?success=registered");
    }

    private void login(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("pswd");

        Admin admin = adminDAO.selectUserByEmail(email);

        if (admin != null && admin.getPassword().equals(password)) {
            // ✅ Invalidate old session
            request.getSession().invalidate();

            // ✅ Create new session
            HttpSession session = request.getSession(true);
            session.setAttribute("adminId", admin.getId());
            session.setAttribute("adminName", admin.getUsername());
            session.setAttribute("adminEmail", admin.getEmail());

            response.sendRedirect("admin_dashboard.jsp"); 
        } else {
            response.sendRedirect("Alogin_form.jsp?error=1"); 
        }
    }
}
