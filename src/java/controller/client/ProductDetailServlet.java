package controller.client;

import dal.ProductDAO;
import dal.ViewsHistoryDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Product;
import model.User;

@WebServlet(name = "ProductDetailServlet", urlPatterns = { "/product-detail" })
public class ProductDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idRaw = request.getParameter("id");
        if (idRaw != null) {
            int id = Integer.parseInt(idRaw);
            ProductDAO pDao = new ProductDAO();
            Product p = pDao.getProductById(id);

            if (p != null) {
                HttpSession session = request.getSession();
                User user = (User) session.getAttribute("user");

                ViewsHistoryDAO vDao = new ViewsHistoryDAO();
                vDao.addViewHistory(user != null ? user.getUserId() : null, p.getProductId(), p.getPrice());

                request.setAttribute("product", p);
                request.getRequestDispatcher("product-detail.jsp").forward(request, response);
            } else {
                response.sendRedirect("home");
            }
        } else {
            response.sendRedirect("home");
        }
    }
}
