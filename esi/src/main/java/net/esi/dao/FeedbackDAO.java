package net.esi.dao;

import net.esi.model.Comment;
import net.esi.model.ReportedComment;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FeedbackDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/econsentiment";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    private Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }

    // Insert new comment (user_id saved but NOT exposed)
    public boolean insertComment(Comment comment) {
        String sql = "INSERT INTO comments (user_id, content) VALUES (?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comment.getUserId());
            ps.setString(2, comment.getContent());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get all visible comments WITHOUT username or user info for anonymity
    public List<Comment> getAllVisibleComments() {
        List<Comment> comments = new ArrayList<>();
        String sql = "SELECT id, content, created_at, status FROM comments WHERE status = 'VISIBLE' ORDER BY created_at DESC";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Comment c = new Comment();
                c.setId(rs.getInt("id"));
                c.setContent(rs.getString("content"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                c.setStatus(rs.getString("status"));
                // Do NOT set userId or username here to keep anonymous
                comments.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return comments;
    }

    // Report a comment (no reported_by, fully anonymous)
    public boolean reportComment(int commentId, String reason) {
        String insertReportSQL = "INSERT INTO comment_reports (comment_id, reason) VALUES (?, ?)";
        String updateCommentStatusSQL = "UPDATE comments SET status='REPORTED' WHERE id=?";
        try (Connection conn = getConnection()) {
            conn.setAutoCommit(false);

            try (PreparedStatement ps1 = conn.prepareStatement(insertReportSQL);
                 PreparedStatement ps2 = conn.prepareStatement(updateCommentStatusSQL)) {

                ps1.setInt(1, commentId);
                ps1.setString(2, reason);
                ps1.executeUpdate();

                ps2.setInt(1, commentId);
                ps2.executeUpdate();

                conn.commit();
                return true;
            } catch (SQLException e) {
                conn.rollback();
                e.printStackTrace();
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    // Get all reported comments for admin review WITHOUT commenter or reporter info (anonymous)
    public List<ReportedComment> getAllReportedComments() {
        List<ReportedComment> reports = new ArrayList<>();
        String sql = "SELECT r.id as report_id, c.id as comment_id, c.content, " +
                "r.reason, r.reported_at, c.status " +
                "FROM comment_reports r " +
                "JOIN comments c ON r.comment_id = c.id " +
                "ORDER BY r.reported_at DESC";


        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                ReportedComment r = new ReportedComment();
                r.setReportId(rs.getInt("report_id"));
                r.setCommentId(rs.getInt("comment_id"));
                r.setCommentContent(rs.getString("content"));
                r.setCommenter(null); // Anonymous: no commenter info
                r.setReason(rs.getString("reason"));
                r.setReportDate(rs.getTimestamp("reported_at"));
                r.setStatus(rs.getString("status"));
                reports.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reports;
    }

    // Mark a report as resolved (sets comment status to VISIBLE or HIDDEN)
    public boolean updateCommentStatus(int commentId, String status) {
        String sql = "UPDATE comments SET status=? WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, commentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Delete comment
    public boolean deleteComment(int commentId) {
        String sql = "DELETE FROM comments WHERE id=?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, commentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
