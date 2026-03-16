package controller.client;

import dal.CartDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;

@WebServlet(name = "CartServlet", urlPatterns = { "/cart", "/add-to-cart", "/remove-cart" })
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getServletPath();
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        CartDAO cDao = new CartDAO();

        if (url.equals("/cart")) {
            List<CartDAO.CartItem> items = cDao.getCartByUserId(user.getUserId());
            double totalAll = 0;
            for (CartDAO.CartItem item : items) {
                totalAll += item.getTotal();
            }
            session.setAttribute("cartCount", cDao.getCartCount(user.getUserId()));
            request.setAttribute("items", items);
            request.setAttribute("totalAll", totalAll);
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        } else if (url.equals("/add-to-cart")) {
            int pId = Integer.parseInt(request.getParameter("pid"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            cDao.addToCart(user.getUserId(), pId, quantity);
            session.setAttribute("cartCount", cDao.getCartCount(user.getUserId()));
            response.sendRedirect("cart");
        } else if (url.equals("/remove-cart")) {
            int cartId = Integer.parseInt(request.getParameter("id"));
            cDao.removeDetail(cartId);
            session.setAttribute("cartCount", cDao.getCartCount(user.getUserId()));
            response.sendRedirect("cart");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
