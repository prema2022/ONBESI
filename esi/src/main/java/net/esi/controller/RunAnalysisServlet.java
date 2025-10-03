package net.esi.controller;

import net.esi.dao.AnalysisDAO;
import net.esi.model.AnalysisResult;
import net.esi.model.News;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/runAnalysis")
public class RunAnalysisServlet extends HttpServlet {
    private AnalysisDAO analysisDAO;

    public void init() {
        analysisDAO = new AnalysisDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Run analysis on all news
    	analysisDAO.clearAllResults();
        List<News> newsList = analysisDAO.getAllNews();
        for (News news : newsList) {
            AnalysisResult result = analysisDAO.analyzeNews(news);
            analysisDAO.saveAnalysis(result);
        }

        // Fetch results
        List<AnalysisResult> results = analysisDAO.getAllAnalysisResults();
        request.setAttribute("results", results);

        request.getRequestDispatcher("runanalysis.jsp").forward(request, response);
    }
}
