package net.esi.controller;

import net.esi.dao.FeedbackDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/deleteComment")
public class DeleteCommentServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect(request.getContextPath() + "/Alogin_form.jsp?error=loginRequired");
            return;
        }

        String commentIdStr = request.getParameter("commentId");
        if (commentIdStr == null || commentIdStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/admin/reportedComments?error=missingCommentId");
            return;
        }

        try {
            int commentId = Integer.parseInt(commentIdStr.trim());
            boolean deleted = feedbackDAO.deleteComment(commentId);
            if (deleted) {
                response.sendRedirect(request.getContextPath() + "/admin/reportedComments?success=commentDeleted");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/reportedComments?error=deleteFailed");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/reportedComments?error=invalidCommentId");
        }
    }
}
