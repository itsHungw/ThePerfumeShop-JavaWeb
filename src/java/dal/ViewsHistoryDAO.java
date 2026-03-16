package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import utils.ConnectDB;

public class ViewsHistoryDAO extends ConnectDB {

    public ViewsHistoryDAO() {
        super();
    }

    public ViewsHistoryDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    // Ghi nhận lịch sử xem
    public void addViewHistory(Integer userId, int productId, double price) {
        String sql = "INSERT INTO ViewsHistory (UserID, ProductID, ProductPrice) VALUES (?, ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            if (userId != null)
                st.setInt(1, userId);
            else
                st.setNull(1, java.sql.Types.INTEGER);

            st.setInt(2, productId);
            st.setDouble(3, price);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    // Phân khúc khách hàng dựa trên lịch sử xem
    public String getUserSegment(int userId) {
        String sql = "SELECT AVG(ProductPrice) as AvgPrice FROM ViewsHistory WHERE UserID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                double avg = rs.getDouble("AvgPrice");
                if (avg == 0)
                    return "Chưa xác định";
                if (avg < 5000000)
                    return "Thu nhập thấp";
                if (avg >= 5000000 && avg <= 15000000)
                    return "Thu nhập trung bình";
                if (avg > 15000000)
                    return "Thu nhập cao";
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return "N/A";
    }
}
