package controller.client;

import dal.OrderDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Order;
import model.User;

@WebServlet(name = "MyOrdersServlet", urlPatterns = {"/my-orders", "/order-detail"})
public class MyOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        if (u == null) {
            response.sendRedirect("login");
            return;
        }

        OrderDAO oDao = new OrderDAO();
        String url = request.getServletPath();

        if (url.equals("/my-orders")) {
            List<Order> orders = oDao.getOrdersByUserId(u.getUserId());
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("my-orders.jsp").forward(request, response);
        } else if (url.equals("/order-detail")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Order order = oDao.getOrderById(id);
            if (order != null && order.getUserId() == u.getUserId()) {
                request.setAttribute("order", order);
                request.getRequestDispatcher("order-detail.jsp").forward(request, response);
            } else {
                response.sendRedirect("my-orders");
            }
        }
    }
}
