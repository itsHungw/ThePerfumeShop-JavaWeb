package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import utils.ConnectDB;

public class CartDAO extends ConnectDB {

    public CartDAO() {
        super();
    }

    public CartDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    // Lấy giỏ hàng của một User
    public List<CartItem> getCartByUserId(int userId) {
        List<CartItem> list = new ArrayList<>();
        String sql = "SELECT c.CartID, c.ProductID, c.Quantity, p.ProductName, p.Price, p.DiscountPrice, p.Image " +
                "FROM Cart c JOIN Products p ON c.ProductID = p.ProductID " +
                "WHERE c.UserID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                double price = rs.getDouble("Price");
                double discount = rs.getDouble("DiscountPrice");
                Double discountObj = rs.wasNull() ? null : discount;

                Product p = new Product();
                p.setProductId(rs.getInt("ProductID"));
                p.setProductName(rs.getNString("ProductName"));
                p.setPrice(price);
                p.setDiscountPrice(discountObj);
                p.setImage(rs.getString("Image"));

                list.add(new CartItem(rs.getInt("CartID"), p, rs.getInt("Quantity")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    // Thêm hoặc cập nhật số lượng
    public void addToCart(int userId, int productId, int quantity) {
        String checkSql = "SELECT CartID, Quantity FROM Cart WHERE UserID = ? AND ProductID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(checkSql);
            st.setInt(1, userId);
            st.setInt(2, productId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                // Nếu đã có -> Update số lượng
                String updateSql = "UPDATE Cart SET Quantity = Quantity + ? WHERE CartID = ?";
                PreparedStatement st2 = connection.prepareStatement(updateSql);
                st2.setInt(1, quantity);
                st2.setInt(2, rs.getInt("CartID"));
                st2.executeUpdate();
            } else {
                // Nếu chưa có -> Insert mới
                String insertSql = "INSERT INTO Cart (UserID, ProductID, Quantity) VALUES (?, ?, ?)";
                PreparedStatement st2 = connection.prepareStatement(insertSql);
                st2.setInt(1, userId);
                st2.setInt(2, productId);
                st2.setInt(3, quantity);
                st2.executeUpdate();
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void removeDetail(int cartId) {
        String sql = "DELETE FROM Cart WHERE CartID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, cartId);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public int getCartCount(int userId) {
        String sql = "SELECT SUM(Quantity) as count FROM Cart WHERE UserID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return rs.getInt("count");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }

    // Inner class để đại diện cho 1 dòng trong giỏ hàng
    public static class CartItem {
        private int cartId;
        private Product product;
        private int quantity;

        public CartItem(int cartId, Product product, int quantity) {
            this.cartId = cartId;
            this.product = product;
            this.quantity = quantity;
        }

        public int getCartId() {
            return cartId;
        }

        public Product getProduct() {
            return product;
        }

        public int getQuantity() {
            return quantity;
        }

        public double getTotal() {
            return product.getCurrentPrice() * quantity;
        }
    }
}
