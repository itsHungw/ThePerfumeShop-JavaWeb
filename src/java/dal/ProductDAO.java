package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import utils.ConnectDB;

public class ProductDAO extends ConnectDB {

    public ProductDAO() {
        super();
    }

    public ProductDAO(javax.servlet.ServletContext sc) {
        super(sc);
    }

    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                double p_price = rs.getDouble("Price");
                double p_discount = rs.getDouble("DiscountPrice");
                Double d_obj = rs.wasNull() ? null : p_discount;
                list.add(new Product(
                        rs.getInt("ProductID"),
                        rs.getNString("ProductName"),
                        rs.getNString("Description"),
                        p_price,
                        d_obj,
                        rs.getString("Image"),
                        rs.getInt("CategoryID")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public List<Product> getProductsAdmin(int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products ORDER BY ProductID DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, (pageIndex - 1) * pageSize);
            st.setInt(2, pageSize);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                double p_price = rs.getDouble("Price");
                double p_discount = rs.getDouble("DiscountPrice");
                Double d_obj = rs.wasNull() ? null : p_discount;
                list.add(new Product(
                        rs.getInt("ProductID"),
                        rs.getNString("ProductName"),
                        rs.getNString("Description"),
                        p_price,
                        d_obj,
                        rs.getString("Image"),
                        rs.getInt("CategoryID")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public int countAllProducts() {
        String sql = "SELECT COUNT(*) FROM Products";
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

    public List<Product> getFilteredProducts(String search, Integer categoryId, Double minPrice, Double maxPrice,
            Boolean isDiscount, String sortBy, int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products WHERE 1=1";

        if (search != null && !search.isEmpty())
            sql += " AND ProductName LIKE ?";
        if (categoryId != null && categoryId > 0)
            sql += " AND CategoryID = ?";
        if (minPrice != null)
            sql += " AND Price >= ?";
        if (maxPrice != null)
            sql += " AND Price <= ?";
        if (isDiscount != null && isDiscount)
            sql += " AND DiscountPrice IS NOT NULL";

        if (sortBy != null) {
            switch (sortBy) {
                case "price_asc":
                    sql += " ORDER BY Price ASC";
                    break;
                case "price_desc":
                    sql += " ORDER BY Price DESC";
                    break;
                default:
                    sql += " ORDER BY ProductID DESC";
                    break;
            }
        } else {
            sql += " ORDER BY ProductID DESC";
        }

        // Phân trang SQL Server
        sql += " OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        try {
            PreparedStatement st = connection.prepareStatement(sql);
            int idx = 1;
            if (search != null && !search.isEmpty())
                st.setNString(idx++, "%" + search + "%");
            if (categoryId != null && categoryId > 0)
                st.setInt(idx++, categoryId);
            if (minPrice != null)
                st.setDouble(idx++, minPrice);
            if (maxPrice != null)
                st.setDouble(idx++, maxPrice);

            st.setInt(idx++, (pageIndex - 1) * pageSize);
            st.setInt(idx++, pageSize);

            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                double p_price = rs.getDouble("Price");
                double p_discount = rs.getDouble("DiscountPrice");
                Double d_obj = rs.wasNull() ? null : p_discount;
                list.add(new Product(
                        rs.getInt("ProductID"),
                        rs.getNString("ProductName"),
                        rs.getNString("Description"),
                        p_price,
                        d_obj,
                        rs.getString("Image"),
                        rs.getInt("CategoryID")));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public int countFilteredProducts(String search, Integer categoryId, Double minPrice, Double maxPrice,
            Boolean isDiscount) {
        String sql = "SELECT COUNT(*) FROM Products WHERE 1=1";

        if (search != null && !search.isEmpty())
            sql += " AND ProductName LIKE ?";
        if (categoryId != null && categoryId > 0)
            sql += " AND CategoryID = ?";
        if (minPrice != null)
            sql += " AND Price >= ?";
        if (maxPrice != null)
            sql += " AND Price <= ?";
        if (isDiscount != null && isDiscount)
            sql += " AND DiscountPrice IS NOT NULL";

        try {
            PreparedStatement st = connection.prepareStatement(sql);
            int idx = 1;
            if (search != null && !search.isEmpty())
                st.setNString(idx++, "%" + search + "%");
            if (categoryId != null && categoryId > 0)
                st.setInt(idx++, categoryId);
            if (minPrice != null)
                st.setDouble(idx++, minPrice);
            if (maxPrice != null)
                st.setDouble(idx++, maxPrice);

            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return 0;
    }

    public Product getProductById(int id) {
        String sql = "SELECT * FROM Products WHERE ProductID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                double p_price = rs.getDouble("Price");
                double p_discount = rs.getDouble("DiscountPrice");
                Double d_obj = rs.wasNull() ? null : p_discount;
                return new Product(
                        rs.getInt("ProductID"),
                        rs.getNString("ProductName"),
                        rs.getNString("Description"),
                        p_price,
                        d_obj,
                        rs.getString("Image"),
                        rs.getInt("CategoryID"));
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    public void addProduct(Product p) {
        String sql = "INSERT INTO Products (ProductName, Description, Price, DiscountPrice, Image, CategoryID) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setNString(1, p.getProductName());
            st.setNString(2, p.getDescription());
            st.setDouble(3, p.getPrice());
            if (p.getDiscountPrice() != null)
                st.setDouble(4, p.getDiscountPrice());
            else
                st.setNull(4, java.sql.Types.DECIMAL);
            st.setString(5, p.getImage());
            st.setInt(6, p.getCategoryId());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void updateProduct(Product p) {
        String sql = "UPDATE Products SET ProductName=?, Description=?, Price=?, DiscountPrice=?, Image=?, CategoryID=? WHERE ProductID=?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setNString(1, p.getProductName());
            st.setNString(2, p.getDescription());
            st.setDouble(3, p.getPrice());
            if (p.getDiscountPrice() != null)
                st.setDouble(4, p.getDiscountPrice());
            else
                st.setNull(4, java.sql.Types.DECIMAL);
            st.setString(5, p.getImage());
            st.setInt(6, p.getCategoryId());
            st.setInt(7, p.getProductId());
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void deleteProduct(int id) {
        String sql = "DELETE FROM Products WHERE ProductID = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
