package filter;

import dal.UserDAO;
import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;

@WebFilter(filterName = "AuthFilter", urlPatterns = { "/*" })
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession();

        String url = req.getServletPath();
        User user = (User) session.getAttribute("user");

        // 1. Cho phép truy cập tài nguyên tĩnh (css, js, images)
        if (url.startsWith("/css/") || url.startsWith("/js/") || url.startsWith("/images/") 
                || url.contains(".jpg") || url.contains(".png") || url.contains(".css") || url.contains(".js")) {
            chain.doFilter(request, response);
            return;
        }

        // 2. Multi-browser Login prevention
        if (user != null) {
            UserDAO uDao = new UserDAO();
            if (!uDao.isSessionValid(user.getUserId(), session.getId())) {
                session.invalidate();
                res.sendRedirect(req.getContextPath() + "/login?error=multi_login");
                return;
            }
        }

        // 3. Các trang công khai (Guest pages)
        boolean isPublicPage = url.equals("/home") || url.equals("/login") || url.equals("/register") 
                || url.equals("/product-detail") || url.equals("") || url.equals("/");

        if (isPublicPage) {
            // Nếu đã đăng nhập mà cố vào login/register thì cho về home
            if (user != null && (url.equals("/login") || url.equals("/register"))) {
                res.sendRedirect(req.getContextPath() + "/home");
                return;
            }
            chain.doFilter(request, response);
            return;
        }

        // 4. Kiểm tra đăng nhập cho các trang còn lại
        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // 5. Kiểm tra quyền Admin
        if (url.startsWith("/admin")) {
            if (!user.isAdmin()) {
                res.sendRedirect(req.getContextPath() + "/home"); // Hoặc trang báo lỗi 403
                return;
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void destroy() {
    }
}
