package net.esi.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import net.esi.dao.AnalysisDAO;
import net.esi.model.AnalysisResult;

@WebServlet("/UserViewAnalysisServlet")
public class UserViewAnalysisServlet extends HttpServlet {
    private AnalysisDAO analysisDAO;

    public void init() {
        analysisDAO = new AnalysisDAO(); // reuse existing DAO
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Session check: ensure the user is logged in
        HttpSession session = request.getSession(false); // don't create a new session
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login_form.jsp?error=Please login to continue");
            return;
        }

        // ✅ Optionally get user info (if needed for filtering by userId)
        int userId = (int) session.getAttribute("userId");

        // ✅ Fetch analysis results (for all or specific user depending on your logic)
        List<AnalysisResult> results = analysisDAO.getAllResults(); // or filter by userId if needed

        request.setAttribute("results", results);

        // ✅ Forward to JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("user_view_analysis.jsp");
        dispatcher.forward(request, response);
    }
}
