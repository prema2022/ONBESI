package net.esi.controller;

import net.esi.dao.NewsDAO;
import net.esi.model.News;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/manageNews")
public class ManageNewsServlet extends HttpServlet {
    private NewsDAO newsDAO;

    public void init() {
        newsDAO = new NewsDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("Alogin_form.jsp");
            return;
        }

        String action = request.getParameter("action");
        int id;
        switch(action) {
            case "delete":
                id = Integer.parseInt(request.getParameter("id"));
                newsDAO.deleteNews(id);
                response.sendRedirect("manageNews.jsp");
                break;
            case "edit":
                id = Integer.parseInt(request.getParameter("id"));
                News news = newsDAO.selectNewsById(id);
                request.setAttribute("news", news);
                request.getRequestDispatcher("editNews.jsp").forward(request, response);
                break;
            default:
                response.sendRedirect("manageNews.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // This handles the update form submission
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("Alogin_form.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String category = request.getParameter("category");

        News news = new News(id, title, content, category);
        newsDAO.updateNews(news);

        response.sendRedirect("manageNews.jsp");
    }
}
