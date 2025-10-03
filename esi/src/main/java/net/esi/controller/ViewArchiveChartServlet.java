package net.esi.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import net.esi.dao.AnalysisDAO;
import net.esi.model.AnalysisResult;

import java.io.IOException;
import java.util.List;

@WebServlet("/ViewArchiveChartServlet")
public class ViewArchiveChartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private AnalysisDAO analysisDAO;

    @Override
    public void init() throws ServletException {
        analysisDAO = new AnalysisDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<AnalysisResult> archiveResults = analysisDAO.getAllArchiveResults();

        // store results in request scope
        request.setAttribute("archiveResults", archiveResults);

        // forward to JSP
        request.getRequestDispatcher("adminOverallCharts.jsp").forward(request, response);
    }
}
