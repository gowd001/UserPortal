package com.example.userportal.dao;

import java.sql.*;
import com.example.userportal.model.User;

public class UserDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/userdb";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    private static final String INSERT_USER_SQL = "INSERT INTO users (username, userid, email, password) VALUES (?, ?, ?, ?)";
    private static final String SELECT_USER_SQL = "SELECT * FROM users WHERE userid = ? AND password = ?";

    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    public boolean registerUser(User user) {
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(INSERT_USER_SQL)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getUserid());
            stmt.setString(3, user.getEmail());
            stmt.setString(4, user.getPassword());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public User validateUser(String userid, String password) {
        try (Connection conn = getConnection(); PreparedStatement stmt = conn.prepareStatement(SELECT_USER_SQL)) {
            stmt.setString(1, userid);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new User(rs.getString("username"), userid, rs.getString("email"), password);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
