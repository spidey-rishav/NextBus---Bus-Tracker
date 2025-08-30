package Models;

import java.sql.*;

public class UserDAO {
	public static boolean usernameExists(String username) {
        String sql = "SELECT id FROM users WHERE username = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return true; // conservative: treat as exists on error
        }
    }

    public static boolean registerUser(User user) {
        String sql = "INSERT INTO users (username, email, password, role, name) VALUES (?, ?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, user.getUserName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            ps.setString(5, user.getName());
            int updated = ps.executeUpdate();
            return updated == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Validate login: returns user role if valid else null.
     * Also optionally populates user object returned (with name).
     */
    public static User validateLogin(String username, String plainPassword) {
        String sql = "SELECT email, password, role, name FROM users WHERE username = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    String email = rs.getString("email");
                    String role = rs.getString("role");
                    String name = rs.getString("name");
                    String incomingHash = PasswordUtil.hash(plainPassword);
                    if (storedHash.equals(incomingHash)) {
                        User u = new User();
                        u.setUserName(username);
                        u.setEmail(email);
                        u.setRole(role);
                        u.setName(name);
                        return u;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
