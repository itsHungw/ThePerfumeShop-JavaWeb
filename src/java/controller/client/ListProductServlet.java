package controller.client;

import dal.CategoryDAO;
import dal.ProductDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Category;
import model.Product;

@WebServlet(name = "ListProductServlet", urlPatterns = { "/home", "/products" })
public class ListProductServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Nhận các tham số filter
        String search = request.getParameter("search");
        String catIdRaw = request.getParameter("categoryId");
        String minPriceRaw = request.getParameter("minPrice");
        String maxPriceRaw = request.getParameter("maxPrice");
        String isDiscountRaw = request.getParameter("isDiscount");
        String sortBy = request.getParameter("sortBy");

        // Parse dữ liệu
        Integer categoryId = (catIdRaw != null && !catIdRaw.isEmpty()) ? Integer.parseInt(catIdRaw) : null;
        Double minPrice = (minPriceRaw != null && !minPriceRaw.isEmpty()) ? Double.parseDouble(minPriceRaw) : null;
        Double maxPrice = (maxPriceRaw != null && !maxPriceRaw.isEmpty()) ? Double.parseDouble(maxPriceRaw) : null;
        Boolean isDiscount = (isDiscountRaw != null && isDiscountRaw.equals("true"));

        ProductDAO pDao = new ProductDAO();
        CategoryDAO cDao = new CategoryDAO();

        // Tính toán phân khúc người dùng nếu đã login
        HttpSession session = request.getSession();
        model.User user = (model.User) session.getAttribute("user");
        if (user != null) {
            dal.ViewsHistoryDAO vDao = new dal.ViewsHistoryDAO();
            String segment = vDao.getUserSegment(user.getUserId());
            session.setAttribute("userSegment", segment);
        }

        // --- PAGINATION LOGIC ---
        int pageSize = 6; // Hiển thị 6 sản phẩm 1 trang
        int pageIndex = 1;
        String pageStr = request.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                pageIndex = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                pageIndex = 1;
            }
        }

        List<Product> products = pDao.getFilteredProducts(search, categoryId, minPrice, maxPrice, isDiscount, sortBy,
                pageIndex, pageSize);
        // Đếm tổng số sản phẩm và số trang
        int totalProducts = pDao.countFilteredProducts(search, categoryId, minPrice, maxPrice, isDiscount);
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

        List<Category> categories = cDao.getAllCategories();

        // Gửi dữ liệu sang JSP
        request.setAttribute("products", products);
        request.setAttribute("categories", categories);

        // Giữ lại các giá trị đã filter để hiển thị lại trên UI
        request.setAttribute("search", search);
        request.setAttribute("categoryId", categoryId);
        request.setAttribute("minPrice", minPrice);
        request.setAttribute("maxPrice", maxPrice);
        request.setAttribute("isDiscount", isDiscount);
        request.setAttribute("sortBy", sortBy);

        // Trả về dữ liệu phân trang
        request.setAttribute("pageIndex", pageIndex);
        request.setAttribute("totalPages", totalPages);

        request.getRequestDispatcher("home.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
