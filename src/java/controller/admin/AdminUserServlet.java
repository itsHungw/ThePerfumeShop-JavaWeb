package controller.admin;

import dal.UserDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.nio.file.Paths;
import model.User;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
@WebServlet(name = "AdminUserServlet", urlPatterns = {"/admin/user", "/admin/user-update", "/admin/user-delete"})
public class AdminUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getServletPath();
        UserDAO uDao = new UserDAO();

        if (url.equals("/admin/user")) {
            int pageIndex = 1;
            int pageSize = 6;
            String pageStr = request.getParameter("page");
            if (pageStr != null && !pageStr.isEmpty()) {
                pageIndex = Integer.parseInt(pageStr);
            }
            List<User> list = uDao.getAllUsers(pageIndex, pageSize);
            int totalUsers = uDao.countAllUsers();
            int totalPages = (int) Math.ceil((double) totalUsers / pageSize);

            request.setAttribute("users", list);
            request.setAttribute("pageIndex", pageIndex);
            request.setAttribute("totalPages", totalPages);
            request.getRequestDispatcher("/admin/user-list.jsp").forward(request, response);
        } else if (url.equals("/admin/user-update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            User u = uDao.getUserById(id);
            request.setAttribute("userUpdate", u);
            request.getRequestDispatcher("/admin/user-form.jsp").forward(request, response);
        } else if (url.equals("/admin/user-delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            uDao.deleteUser(id);
            response.sendRedirect("user");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        UserDAO uDao = new UserDAO();

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String role = request.getParameter("role");
        String password = request.getParameter("password"); // Nếu Admin có nhập thì đổi mk luôn

        User u = new User();
        u.setUserId(id);
        u.setFullName(name);
        u.setRole(role);
        u.setPassword(password); 

        // Upload Avatar
        Part filePart = request.getPart("avatarFile");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String applicationPath = request.getServletContext().getRealPath("");
            if (applicationPath == null) {
                applicationPath = System.getProperty("user.dir") + File.separator + "web";
            }
            String uploadFilePath = applicationPath + File.separator + "images" + File.separator + "avatars";

            File uploadDir = new File(uploadFilePath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String customFileName = "user_" + id + "_" + fileName;
            filePart.write(uploadFilePath + File.separator + customFileName);
            u.setAvatar("images/avatars/" + customFileName);
        }

        uDao.updateUser(u);
        response.sendRedirect("user");
    }
}
