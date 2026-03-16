package controller.auth;

import dal.CartDAO;
import dal.UserDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;

@WebServlet(name = "LoginServlet", urlPatterns = { "/login" })
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String user = request.getParameter("user");
        String pass = request.getParameter("pass");

        UserDAO uDao = new UserDAO();
        User account = uDao.login(user, pass);

        if (account != null) {
            HttpSession session = request.getSession();
            // GHI DẤU SESSIONID VÀO DATABASE
            uDao.updateUserSession(account.getUserId(), session.getId());

            session.setAttribute("user", account);
            CartDAO cDao = new CartDAO();
            session.setAttribute("cartCount", cDao.getCartCount(account.getUserId()));
            
            if ("Admin".equals(account.getRole())) {
                response.sendRedirect("admin");
            } else {
                response.sendRedirect("home");
            }
        } else {
            request.setAttribute("error", "Sai tài khoản hoặc mật khẩu!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
