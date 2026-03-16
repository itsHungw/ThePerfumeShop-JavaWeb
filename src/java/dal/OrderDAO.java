package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Order;
import model.OrderDetail;
import model.Product;
import utils.ConnectDB;

public class OrderDAO extends ConnectDB {

    public OrderDAO() {
        super();
    }

    public OrderDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    public int createOrder(Order o) {
        String sqlOrder = "INSERT INTO Orders (UserID, TotalAmount, FullName, Phone, [Address], Note, Status) " +
                "VALUES (?, ?, ?, ?, ?, ?, N'Chờ xử lý')";
        try {
            PreparedStatement st = connection.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            st.setInt(1, o.getUserId());
            st.setDouble(2, o.getTotalAmount());
            st.setNString(3, o.getFullName());
            st.setString(4, o.getPhone());
            st.setNString(5, o.getAddress());
            st.setNString(6, o.getNote());
            st.executeUpdate();

            ResultSet rs = st.getGeneratedKeys();
            if (rs.next()) {
                int orderId = rs.getInt(1);
                for (OrderDetail detail : o.getDetails()) {
                    createOrderDetail(orderId, detail);
                }
                return orderId;
            }
        } catch (SQLException e) {
            System.out.println("createOrder: " + e);
        }
        return -1;
    }

    private void createOrderDetail(int orderId, OrderDetail d) {
        String sql = "INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES (?, ?, ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, orderId);
            st.setInt(2, d.getProductId());
            st.setInt(3, d.getQuantity());
            st.setDouble(4, d.getPrice());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println("createOrderDetail: " + e);
        }
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE UserID = ? ORDER BY OrderDate DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Order(
                        rs.getInt("OrderID"),
                        rs.getInt("UserID"),
                        rs.getTimestamp("OrderDate"),
                        rs.getDouble("TotalAmount"),
                        rs.getNString("Status"),
                        rs.getNString("FullName"),
                        rs.getString("Phone"),
                        rs.getNString("Address"),
                        rs.getNString("Note")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders ORDER BY OrderDate DESC";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                list.add(new Order(
                        rs.getInt("OrderID"),
                        rs.getInt("UserID"),
                        rs.getTimestamp("OrderDate"),
                        rs.getDouble("TotalAmount"),
                        rs.getNString("Status"),
                        rs.getNString("FullName"),
                        rs.getString("Phone"),
                        rs.getNString("Address"),
                        rs.getNString("Note")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public Order getOrderById(int orderId) {
        String sql = "SELECT * FROM Orders WHERE OrderID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, orderId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                Order o = new Order(
                        rs.getInt("OrderID"),
                        rs.getInt("UserID"),
                        rs.getTimestamp("OrderDate"),
                        rs.getDouble("TotalAmount"),
                        rs.getNString("Status"),
                        rs.getNString("FullName"),
                        rs.getString("Phone"),
                        rs.getNString("Address"),
                        rs.getNString("Note"));
                o.setDetails(getOrderDetailsByOrderId(orderId));
                return o;
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    private List<OrderDetail> getOrderDetailsByOrderId(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT d.*, p.ProductName, p.Image FROM OrderDetails d " +
                "JOIN Products p ON d.ProductID = p.ProductID WHERE d.OrderID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, orderId);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                OrderDetail d = new OrderDetail(
                        rs.getInt("DetailID"),
                        rs.getInt("OrderID"),
                        rs.getInt("ProductID"),
                        rs.getInt("Quantity"),
                        rs.getDouble("Price"));
                Product p = new Product();
                p.setProductName(rs.getNString("ProductName"));
                p.setImage(rs.getString("Image"));
                d.setProduct(p);
                list.add(d);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public void updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE Orders SET Status = ? WHERE OrderID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setNString(1, status);
            st.setInt(2, orderId);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void deleteOrder(int orderId) {
        String sql = "DELETE FROM Orders WHERE OrderID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, orderId);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
