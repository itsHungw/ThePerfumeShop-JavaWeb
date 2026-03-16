package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Category;
import utils.ConnectDB;

public class CategoryDAO extends ConnectDB {

    public CategoryDAO() {
        super();
    }

    public CategoryDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    private Category mapCategory(ResultSet rs) throws SQLException {
        boolean status = true; // Mặc định là true nếu cột Status không có trong mảng trả về (hoặc cho tương
                               // thích ngược)
        try {
            status = rs.getBoolean("Status"); // Sẽ báo lỗi nếu DB chưa cập nhật cột Status, nên cần bọc try-catch nhẹ
                                              // hoặc dùng meta-data
        } catch (SQLException e) {
            // Cột Status không tồn tại trong ResultSet
        }
        return new Category(
                rs.getInt("CategoryID"),
                rs.getNString("CategoryName"),
                status);
    }

    public List<Category> getAllCategoriesAdmin(int pageIndex, int pageSize) {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM Categories ORDER BY CategoryID DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, (pageIndex - 1) * pageSize);
            st.setInt(2, pageSize);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Category(
                        rs.getInt("CategoryID"),
                        rs.getNString("CategoryName"),
                        rs.getBoolean("Status")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public int countAllCategories() {
        String sql = "SELECT COUNT(*) FROM Categories";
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

    public List<Category> getActiveCategories() {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM Categories WHERE Status = 1"; // Giả định DB đã có cột Status. Nếu chưa run DB lại
                                                                  // thì có thể bị lỗi.
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(mapCategory(rs));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public List<Category> getAllCategories() {
        return getActiveCategories();
    }

    public Category getCategoryById(int id) {
        String sql = "SELECT * FROM Categories WHERE CategoryID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return mapCategory(rs);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public void addCategory(String name) {
        String sql = "INSERT INTO Categories (CategoryName, Status) VALUES (?, 1)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setNString(1, name);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void updateCategory(int id, String name, boolean status) {
        String sql = "UPDATE Categories SET CategoryName = ?, Status = ? WHERE CategoryID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setNString(1, name);
            st.setBoolean(2, status);
            st.setInt(3, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    // Soft Delete (Thay vì xóa, ta Set Status = 0)
    public void deactivateCategory(int id) {
        String sql = "UPDATE Categories SET Status = 0 WHERE CategoryID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
