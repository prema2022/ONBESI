package net.esi.dao;

import net.esi.model.AnalysisResult;
import net.esi.model.News;

import java.sql.*;
import java.util.*;

public class AnalysisDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/econsentiment";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    private static final String INSERT_ANALYSIS_SQL =
        "INSERT INTO analysis_results (news_id, cluster, sentiment_score, relevance_score, esi_value) VALUES (?, ?, ?, ?, ?)";

    private static final String SELECT_ALL_ANALYSIS =
        "SELECT ar.*, n.title FROM analysis_results ar " +
        "JOIN news_articles n ON ar.news_id = n.id ORDER BY ar.analyzed_on DESC";

    private static final String SELECT_ALL_NEWS = "SELECT * FROM news_articles";
    
   

    protected Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (ClassNotFoundException e) {
            throw new SQLException(e);
        }
    }

    // --- keyword lists ---
    private static final List<String> ICT_KEYWORDS = Arrays.asList("ai", "software", "ict", "tech", "digital");
    private static final List<String> FINANCE_KEYWORDS = Arrays.asList("stock", "market", "sensex", "nifty", "money", "finance");
    private static final List<String> LIFESTYLE_KEYWORDS = Arrays.asList("retail", "food", "health", "sales", "festival", "lifestyle");

    private static final List<String> POSITIVE_KEYWORDS = Arrays.asList("growth", "profit", "strong", "opportunity", "jump", "rise", "cut", "increase");
    private static final List<String> NEGATIVE_KEYWORDS = Arrays.asList("decline", "loss", "weak", "crisis", "fall", "drop", "lower");
    

    
    // --- fetch all news ---
    public List<News> getAllNews() {
        List<News> newsList = new ArrayList<>();
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_ALL_NEWS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                News news = new News();
                news.setId(rs.getInt("id"));
                news.setTitle(rs.getString("title"));
                news.setContent(rs.getString("content"));
                news.setCategory(rs.getString("category"));
                news.setDateAdded(rs.getTimestamp("date_added"));
                newsList.add(news);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return newsList;
    }

    // --- analysis logic ---
    public AnalysisResult analyzeNews(News news) {
        String text = (news.getTitle() + " " + news.getContent()).toLowerCase();

        // cluster detection
        String cluster = "General";
        if (ICT_KEYWORDS.stream().anyMatch(text::contains)) cluster = "ICT";
        else if (FINANCE_KEYWORDS.stream().anyMatch(text::contains)) cluster = "Finance/Market";
        else if (LIFESTYLE_KEYWORDS.stream().anyMatch(text::contains)) cluster = "Lifestyle";

        // sentiment scoring
        int score = 0;
        for (String word : POSITIVE_KEYWORDS) if (text.contains(word)) score++;
        for (String word : NEGATIVE_KEYWORDS) if (text.contains(word)) score--;

        // relevance: keyword hits
        int relevance = 0;
        for (String word : ICT_KEYWORDS) if (text.contains(word)) relevance++;
        for (String word : FINANCE_KEYWORDS) if (text.contains(word)) relevance++;
        for (String word : LIFESTYLE_KEYWORDS) if (text.contains(word)) relevance++;

        double esi = score * 10 + relevance * 5; // mock calculation

        return new AnalysisResult(news.getId(), cluster, score, relevance, esi);
    }

    // --- helper: check if already archived ---
    private boolean isAlreadyArchived(int newsId) {
        String sql = "SELECT 1 FROM analysis_archive WHERE news_id = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, newsId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next(); // true if exists
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

 // --- save analysis (with archive check) ---
    public void saveAnalysis(AnalysisResult result) {
        // Check if the data is already in the archive
        if (isAlreadyArchived(result)) {
            System.out.println("Skipping news_id=" + result.getNewsId() + " (already archived)");
            return; // Skip if data is already archived
        }

        // Insert into analysis_results
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(INSERT_ANALYSIS_SQL)) {
            ps.setInt(1, result.getNewsId());
            ps.setString(2, result.getCluster());
            ps.setInt(3, result.getSentimentScore());
            ps.setInt(4, result.getRelevanceScore());
            ps.setDouble(5, result.getEsiValue());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // --- Check if data already exists in analysis_archive ---
    private boolean isAlreadyArchived(AnalysisResult result) {
        String selectArchiveSQL = "SELECT COUNT(*) FROM analysis_archive WHERE news_id = ? AND cluster = ? AND sentiment_score = ? AND relevance_score = ? AND esi_value = ?";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(selectArchiveSQL)) {
            ps.setInt(1, result.getNewsId());
            ps.setString(2, result.getCluster());
            ps.setInt(3, result.getSentimentScore());
            ps.setInt(4, result.getRelevanceScore());
            ps.setDouble(5, result.getEsiValue());

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0; // If count > 0, the record is already archived
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // --- fetch results ---
    public List<AnalysisResult> getAllAnalysisResults() {
        List<AnalysisResult> results = new ArrayList<>();
        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(SELECT_ALL_ANALYSIS);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                AnalysisResult result = new AnalysisResult();
                result.setId(rs.getInt("id"));
                result.setNewsId(rs.getInt("news_id"));
                result.setCluster(rs.getString("cluster"));
                result.setSentimentScore(rs.getInt("sentiment_score"));
                result.setRelevanceScore(rs.getInt("relevance_score"));
                result.setEsiValue(rs.getDouble("esi_value"));
                result.setAnalyzedOn(rs.getTimestamp("analyzed_on"));
                result.setNewsTitle(rs.getString("title"));
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }

    public void clearAllResults() {
        String sql = "DELETE FROM analysis_results";
        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<AnalysisResult> getAllResults() {
        List<AnalysisResult> list = new ArrayList<>();

        String sql = "SELECT ar.*, n.title AS news_title " +
                     "FROM analysis_results ar " +
                     "JOIN news_articles n ON ar.news_id = n.id " +
                     "ORDER BY ar.analyzed_on DESC";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                AnalysisResult res = new AnalysisResult();
                res.setId(rs.getInt("id"));
                res.setNewsId(rs.getInt("news_id"));
                res.setNewsTitle(rs.getString("news_title"));
                res.setCluster(rs.getString("cluster"));
                res.setSentimentScore(rs.getInt("sentiment_score"));
                res.setRelevanceScore(rs.getInt("relevance_score"));
                res.setEsiValue(rs.getDouble("esi_value"));
                res.setAnalyzedOn(rs.getTimestamp("analyzed_on"));
                list.add(res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public void archiveResults(List<AnalysisResult> results) {
        String sql = "INSERT INTO analysis_archive " +
                     "(news_id, news_title, cluster, sentiment_score, relevance_score, esi_value, analyzed_on) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            for (AnalysisResult res : results) {
                if (!isAlreadyArchived(res.getNewsId())) { // avoid duplicates
                    stmt.setInt(1, res.getNewsId());
                    stmt.setString(2, res.getNewsTitle());
                    stmt.setString(3, res.getCluster());
                    stmt.setInt(4, res.getSentimentScore());
                    stmt.setInt(5, res.getRelevanceScore());
                    stmt.setDouble(6, res.getEsiValue());
                    stmt.setTimestamp(7, res.getAnalyzedOn());
                    stmt.addBatch();
                }
            }
            stmt.executeBatch();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
 // ✅ Simplified: No JOIN needed
    public List<AnalysisResult> getAllArchiveResults() {
        List<AnalysisResult> list = new ArrayList<>();

        String sql = "SELECT * FROM analysis_archive ORDER BY analyzed_on DESC";

        try (Connection conn = getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                AnalysisResult res = new AnalysisResult();
                res.setId(rs.getInt("id"));
                res.setNewsId(rs.getInt("news_id"));
                res.setNewsTitle(rs.getString("news_title")); // ✅ comes from archive table directly
                res.setCluster(rs.getString("cluster"));
                res.setSentimentScore(rs.getInt("sentiment_score"));
                res.setRelevanceScore(rs.getInt("relevance_score"));
                res.setEsiValue(rs.getDouble("esi_value"));
                res.setAnalyzedOn(rs.getTimestamp("analyzed_on"));
                list.add(res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

}
