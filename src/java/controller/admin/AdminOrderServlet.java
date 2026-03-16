package controller.admin;

import dal.OrderDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Order;

@WebServlet(name = "AdminOrderServlet", urlPatterns = {"/admin/order", "/admin/order-detail", "/admin/order-status"})
public class AdminOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        OrderDAO oDao = new OrderDAO();
        String url = request.getServletPath();

        if (url.equals("/admin/order")) {
            List<Order> orders = oDao.getAllOrders();
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/admin/order-list.jsp").forward(request, response);
        } else if (url.equals("/admin/order-detail")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Order order = oDao.getOrderById(id);
            request.setAttribute("order", order);
            request.getRequestDispatcher("/admin/order-detail.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String url = request.getServletPath();
        OrderDAO oDao = new OrderDAO();

        if (url.equals("/admin/order-status")) {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");
            oDao.updateOrderStatus(id, status);
            response.sendRedirect("order");
        }
    }
}
