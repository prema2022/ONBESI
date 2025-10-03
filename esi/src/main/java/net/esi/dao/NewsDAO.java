package net.esi.dao;

import net.esi.model.News;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class NewsDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/econsentiment";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    private static final String INSERT_NEWS_SQL = 
        "INSERT INTO news_articles (title, content, category, date_added) VALUES (?, ?, ?, NOW())";

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return connection;
    }

    public boolean insertNews(News news) {
        boolean rowInserted = false;
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(INSERT_NEWS_SQL)) {
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getCategory());
            rowInserted = ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowInserted;
    }
    
 // Fetch all news
    public List<News> selectAllNews() {
        List<News> newsList = new ArrayList<>();
        String sql = "SELECT * FROM news_articles ORDER BY date_added DESC";
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while(rs.next()) {
                News news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCategory(rs.getString("category"));
                news.setDateAdded(rs.getTimestamp("date_added"));
                newsList.add(news);
            }
        } catch(Exception e) { e.printStackTrace(); }
        return newsList;
    }

    // Delete news by id
    public boolean deleteNews(int id) {
        String sql = "DELETE FROM news_articles WHERE id=?";
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch(Exception e) { e.printStackTrace(); return false; }
    }

    // Fetch single news by id
    public News selectNewsById(int id) {
        News news = null;
        String sql = "SELECT * FROM news_articles WHERE id=?";
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCategory(rs.getString("category"));
                news.setDateAdded(rs.getTimestamp("date_added"));
            }
        } catch(Exception e) { e.printStackTrace(); }
        return news;
    }

    // Update news
    public boolean updateNews(News news) {
        String sql = "UPDATE news_articles SET title=?, content=?, category=? WHERE id=?";
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, news.getTitle());
            ps.setString(2, news.getContent());
            ps.setString(3, news.getCategory());
            ps.setInt(4, news.getId());
            return ps.executeUpdate() > 0;
        } catch(Exception e) { e.printStackTrace(); return false; }
    }
}
