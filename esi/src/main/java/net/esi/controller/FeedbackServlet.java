package net.esi.controller;

import net.esi.dao.FeedbackDAO;
import net.esi.model.Comment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/feedback")
public class FeedbackServlet extends HttpServlet {
    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Show all visible comments (anonymous)
        List<Comment> comments = feedbackDAO.getAllVisibleComments();
        request.setAttribute("comments", comments);
        request.getRequestDispatcher("feedback.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login_form.jsp?error=loginRequired");
            return;
        }
        String action = request.getParameter("action");

        if ("addComment".equals(action)) {
            addComment(request, response, session);
        } else if ("reportComment".equals(action)) {
            reportComment(request, response);  // no session/userId needed here
        } else {
            response.sendRedirect("feedback.jsp");
        }
    }

    private void addComment(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws ServletException, IOException {
        int userId = (Integer) session.getAttribute("userId");
        String content = request.getParameter("content");

        if (content == null || content.trim().isEmpty()) {
            response.sendRedirect("feedback.jsp?error=emptyComment");
            return;
        }

        Comment comment = new Comment();
        comment.setUserId(userId);
        comment.setContent(content.trim());

        boolean success = feedbackDAO.insertComment(comment);
        if (success) {
            // Fetch updated comments
            List<Comment> comments = feedbackDAO.getAllVisibleComments();
            request.setAttribute("comments", comments);
            request.setAttribute("success", "commentAdded");

            // Forward to feedback.jsp with updated comments
            request.getRequestDispatcher("feedback.jsp").forward(request, response);
        } else {
            response.sendRedirect("feedback.jsp?error=addFailed");
        }
    }


    private void reportComment(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int commentId;
        try {
            commentId = Integer.parseInt(request.getParameter("commentId"));
        } catch (NumberFormatException e) {
            response.sendRedirect("feedback?error=invalidCommentId");
            return;
        }
        String reason = request.getParameter("reason");

        if (reason == null || reason.trim().isEmpty()) {
            response.sendRedirect("feedback?error=emptyReason");
            return;
        }

        boolean success = feedbackDAO.reportComment(commentId, reason.trim()); // updated to anonymous report
        if (success) {
            response.sendRedirect("feedback?success=reported");
        } else {
            response.sendRedirect("feedback?error=reportFailed");
        }
    }

}
