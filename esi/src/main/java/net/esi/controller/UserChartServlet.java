package net.esi.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import net.esi.dao.AnalysisDAO;
import net.esi.model.AnalysisResult;

@WebServlet("/UserChartServlet")
public class UserChartServlet extends HttpServlet {
    private AnalysisDAO analysisDAO;

    public void init() {
        analysisDAO = new AnalysisDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Session check: user must be logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login_form.jsp?error=Please login first");
            return;
        }

        // ✅ Fetch archived analysis results for the user (or all if no user-specific filtering)
        List<AnalysisResult> archiveResults = analysisDAO.getAllArchiveResults();

        // ✅ Set results in request scope as expected by JSP
        request.setAttribute("results", archiveResults);

        // ✅ Forward to the user-facing JSP
        RequestDispatcher dispatcher = request.getRequestDispatcher("userCharts.jsp");
        dispatcher.forward(request, response);
    }
}
