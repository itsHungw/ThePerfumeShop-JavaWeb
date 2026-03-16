package controller.client;

import dal.CartDAO;
import dal.OrderDAO;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Order;
import model.OrderDetail;
import model.User;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        if (u == null) {
            response.sendRedirect("login");
            return;
        }

        CartDAO cDao = new CartDAO();
        List<CartDAO.CartItem> items = cDao.getCartByUserId(u.getUserId());
        
        if (items.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        double total = 0;
        for (CartDAO.CartItem item : items) {
            total += item.getTotal();
        }

        request.setAttribute("items", items);
        request.setAttribute("totalAll", total);
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        if (u == null) {
            response.sendRedirect("login");
            return;
        }

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String note = request.getParameter("note");

        CartDAO cDao = new CartDAO();
        List<CartDAO.CartItem> items = cDao.getCartByUserId(u.getUserId());
        
        if (items.isEmpty()) {
            response.sendRedirect("home");
            return;
        }

        double total = 0;
        List<OrderDetail> details = new ArrayList<>();
        for (CartDAO.CartItem item : items) {
            total += item.getTotal();
            OrderDetail d = new OrderDetail();
            d.setProductId(item.getProduct().getProductId());
            d.setQuantity(item.getQuantity());
            d.setPrice(item.getProduct().getCurrentPrice());
            details.add(d);
        }

        Order o = new Order();
        o.setUserId(u.getUserId());
        o.setTotalAmount(total);
        o.setFullName(name);
        o.setPhone(phone);
        o.setAddress(address);
        o.setNote(note);
        o.setDetails(details);

        OrderDAO oDao = new OrderDAO();
        int orderId = oDao.createOrder(o);

        if (orderId > 0) {
            // Thanh toán thành công -> Xóa giỏ hàng
            for (CartDAO.CartItem item : items) {
                cDao.removeDetail(item.getCartId());
            }
            request.setAttribute("message", "Đơn hàng của bạn đã được đặt thành công!");
            request.getRequestDispatcher("order-success.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Có lỗi xảy ra khi đặt hàng. Vui lòng thử lại!");
            doGet(request, response);
        }
    }
}
