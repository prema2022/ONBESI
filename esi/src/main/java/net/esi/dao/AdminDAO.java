package net.esi.dao;

import net.esi.model.Admin;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


public class AdminDAO {
	

	    private String jdbcURL = "jdbc:mysql://localhost:3306/econsentiment"; // Updated database name
	    private String jdbcUsername = "root";
	    private String jdbcPassword = "root"; // Replace with your MySQL password

	    private static final String INSERT_USER_SQL = "INSERT INTO admin (username, email, password) VALUES (?, ?, ?)";
	    private static final String SELECT_USER_BY_EMAIL = "SELECT * FROM admin WHERE email = ?";

	    protected Connection getConnection() {
	        Connection connection = null;
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
	        } catch (SQLException | ClassNotFoundException e) {
	            e.printStackTrace();
	        }
	        return connection;
	    }

	    public void insertUser(Admin user) {
	        try (Connection connection = getConnection();
	             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_USER_SQL)) {
	            preparedStatement.setString(1, user.getUsername());
	            preparedStatement.setString(2, user.getEmail());
	            preparedStatement.setString(3, user.getPassword());
	            preparedStatement.executeUpdate();
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	    }

	    public Admin selectUserByEmail(String email) {
	        Admin user = null;
	        try (Connection connection = getConnection();
	             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_USER_BY_EMAIL)) {
	            preparedStatement.setString(1, email);
	            ResultSet rs = preparedStatement.executeQuery();

	            if (rs.next()) {
	                user = new Admin();
	                user.setId(rs.getInt("id"));
	                user.setUsername(rs.getString("username"));
	                user.setEmail(rs.getString("email"));
	                user.setPassword(rs.getString("password"));
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return user;
	    }
	}


