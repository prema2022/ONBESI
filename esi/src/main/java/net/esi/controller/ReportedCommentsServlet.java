package net.esi.controller;

import net.esi.dao.FeedbackDAO;
import net.esi.model.ReportedComment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/reportedComments")
public class ReportedCommentsServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("Alogin_form.jsp?error=loginRequired");
            return;
        }

        List<ReportedComment> reportedComments = feedbackDAO.getAllReportedComments();
        request.setAttribute("reportedComments", reportedComments);
        request.getRequestDispatcher("/reportedComments.jsp").forward(request, response);
    }

    // POST for admin actions (optional)
}
