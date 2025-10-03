package net.esi.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import net.esi.dao.FeedbackDAO;

import java.io.IOException;

@WebServlet("/resolveReport")
public class ResolveReportServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() throws ServletException {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("Alogin_form.jsp?error=loginRequired");
            return;
        }

        String commentIdStr = request.getParameter("commentId");
        String newStatus = request.getParameter("newStatus");

        if (commentIdStr == null || newStatus == null) {
            response.sendRedirect("reportedComments?error=missingData");
            return;
        }

        try {
            int commentId = Integer.parseInt(commentIdStr);
            boolean updated = feedbackDAO.updateCommentStatus(commentId, newStatus);

            if (updated) {
                response.sendRedirect("reportedComments?success=statusUpdated");
            } else {
                response.sendRedirect("reportedComments?error=updateFailed");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("reportedComments?error=invalidCommentId");
        }
    }
}
