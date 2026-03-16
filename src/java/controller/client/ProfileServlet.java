package controller.client;

import dal.UserDAO;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import model.User;

@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
@WebServlet(name = "ProfileServlet", urlPatterns = {"/profile", "/profile-update"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User sUser = (User) session.getAttribute("user");
        UserDAO dao = new UserDAO();
        User u = dao.getUserById(sUser.getUserId());
        
        request.setAttribute("profileUser", u);
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }

        User sUser = (User) session.getAttribute("user");
        int id = sUser.getUserId();
        String name = request.getParameter("name");
        String password = request.getParameter("password"); // Nếu có đổi pass

        UserDAO uDao = new UserDAO();
        User u = uDao.getUserById(id);
        if (u != null) {
            u.setFullName(name);
            if (password != null && !password.isEmpty()) {
                u.setPassword(password);
            }

            // Xử lý upload Avatar giống bên Admin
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
            
            // Cập nhật lại Session
            session.setAttribute("user", u);
        }

        response.sendRedirect("profile");
    }
}
