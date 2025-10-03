package net.esi.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import net.esi.dao.AnalysisDAO;
import net.esi.model.AnalysisResult;

@WebServlet("/ViewAnalysisServlet")
public class ViewAnalysisServlet extends HttpServlet {
    private AnalysisDAO analysisDAO;

    public void init() {
        analysisDAO = new AnalysisDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<AnalysisResult> results = analysisDAO.getAllResults();
        request.setAttribute("results", results);
        RequestDispatcher dispatcher = request.getRequestDispatcher("viewAnalysis.jsp");
        dispatcher.forward(request, response);
    }
}
