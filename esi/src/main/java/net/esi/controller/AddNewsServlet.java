package net.esi.controller;

import net.esi.dao.NewsDAO;
import net.esi.model.News;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/addNews")
public class AddNewsServlet extends HttpServlet {
    private NewsDAO newsDAO;

    public void init() {
        newsDAO = new NewsDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("Alogin_form.jsp");
            return;
        }

        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String category = request.getParameter("category");

        News news = new News(title, content, category);
        boolean success = newsDAO.insertNews(news);

        if(success) {
            response.sendRedirect("addNews.jsp?success=1");
        } else {
            response.sendRedirect("addNews.jsp?error=1");
        }
    }
}
