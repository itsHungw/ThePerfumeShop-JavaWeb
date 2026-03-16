package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.User;
import utils.ConnectDB;

public class UserDAO extends ConnectDB {

    public UserDAO() {
        super();
    }

    public UserDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    public User login(String user, String pass) {
        String sql = "SELECT * FROM Users WHERE Username = ? AND Password = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, user);
            st.setString(2, pass);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return new User(
                        rs.getInt("UserID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getNString("FullName"),
                        rs.getString("Role"),
                        rs.getString("Avatar"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public boolean checkUsernameExist(String user) {
        String sql = "SELECT * FROM Users WHERE Username = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, user);
            ResultSet rs = st.executeQuery();
            if (rs.next())
                return true;
        } catch (SQLException e) {
            System.out.println(e);
        }
        return false;
    }

    public void register(String user, String pass, String name) {
        String sql = "INSERT INTO Users (Username, Password, FullName, Role) VALUES (?, ?, ?, 'Customer')";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, user);
            st.setString(2, pass);
            st.setNString(3, name);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    // Cập nhật SessionID mới nhất của User vào DB
    public void updateUserSession(int userId, String sessionId) {
        // Xóa session cũ (nếu có) và thêm mới hoặc Update
        String sqlUpdate = "IF EXISTS (SELECT 1 FROM UserSessions WHERE UserID = ?) " +
                "UPDATE UserSessions SET SessionID = ?, LastActivity = GETDATE() WHERE UserID = ? " +
                "ELSE " +
                "INSERT INTO UserSessions (SessionID, UserID) VALUES (?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sqlUpdate);
            st.setInt(1, userId);
            st.setString(2, sessionId);
            st.setInt(3, userId);
            st.setString(4, sessionId);
            st.setInt(5, userId);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    // Kiểm tra Session hiện tại có phải là hợp lệ không
    public boolean isSessionValid(int userId, String sessionId) {
        String sql = "SELECT SessionID FROM UserSessions WHERE UserID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                String dbSessionId = rs.getString("SessionID");
                return sessionId.equals(dbSessionId);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return false;
    }

    // ADMIN function
    public List<User> getAllUsers(int pageIndex, int pageSize) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM Users ORDER BY UserID DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, (pageIndex - 1) * pageSize);
            st.setInt(2, pageSize);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new User(
                        rs.getInt("UserID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getNString("FullName"),
                        rs.getString("Role"),
                        rs.getString("Avatar")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public int countAllUsers() {
        String sql = "SELECT COUNT(*) FROM Users";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }

    public User getUserById(int id) {
        String sql = "SELECT * FROM Users WHERE UserID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return new User(
                        rs.getInt("UserID"),
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getNString("FullName"),
                        rs.getString("Role"),
                        rs.getString("Avatar"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public void updateUser(User u) {
        String sql = "UPDATE Users SET FullName = ?, Role = ?";

        // Nếu có cập nhật avatar
        if (u.getAvatar() != null && !u.getAvatar().isEmpty()) {
            sql += ", Avatar = ?";
        }

        // Nếu có Password mới, cập nhật luôn
        if (u.getPassword() != null && !u.getPassword().isEmpty()) {
            sql += ", [Password] = ?";
        }
        sql += " WHERE UserID = ?";

        try {
            PreparedStatement st = connection.prepareStatement(sql);
            int idx = 1;
            st.setNString(idx++, u.getFullName());
            st.setString(idx++, u.getRole());

            if (u.getAvatar() != null && !u.getAvatar().isEmpty()) {
                st.setString(idx++, u.getAvatar());
            }

            if (u.getPassword() != null && !u.getPassword().isEmpty()) {
                st.setString(idx++, u.getPassword());
            }

            st.setInt(idx, u.getUserId());

            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void deleteUser(int id) {
        try {
            connection.prepareStatement("DELETE FROM UserSessions WHERE UserID = " + id).executeUpdate();
            connection.prepareStatement("DELETE FROM Users WHERE UserID = " + id).executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
