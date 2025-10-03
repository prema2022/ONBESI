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

@WebServlet("/ArchiveAnalysisServlet")
public class ArchiveAnalysisServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AnalysisDAO dao = new AnalysisDAO();
        List<AnalysisResult> results = dao.getAllResults();

        dao.archiveResults(results);

        request.setAttribute("message", "Analysis results archived successfully!");
        response.sendRedirect("viewAnalysis.jsp");
    }
}
