package controller.admin;

import dal.CategoryDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Category;

@WebServlet(name = "AdminCategoryServlet", urlPatterns = {"/admin/category", "/admin/category-add", "/admin/category-update", "/admin/category-delete"})
public class AdminCategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getServletPath();
        CategoryDAO cDao = new CategoryDAO();

        if (url.equals("/admin/category")) {
            int pageIndex = 1;
            int pageSize = 6;
            String pageStr = request.getParameter("page");
            if (pageStr != null && !pageStr.isEmpty()) {
                pageIndex = Integer.parseInt(pageStr);
            }
            List<Category> list = cDao.getAllCategoriesAdmin(pageIndex, pageSize);
            int totalCats = cDao.countAllCategories();
            int totalPages = (int) Math.ceil((double) totalCats / pageSize);

            request.setAttribute("categories", list);
            request.setAttribute("pageIndex", pageIndex);
            request.setAttribute("totalPages", totalPages);
            request.getRequestDispatcher("/admin/category-list.jsp").forward(request, response);
        } else if (url.equals("/admin/category-add")) {
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if (url.equals("/admin/category-update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Category c = cDao.getCategoryById(id);
            request.setAttribute("category", c);
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if (url.equals("/admin/category-delete")) {
            // Thay vì deleteProduct(id), chúng ta Deactivate (Soft Delete)
            int id = Integer.parseInt(request.getParameter("id"));
            cDao.deactivateCategory(id);
            response.sendRedirect("category");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String url = request.getServletPath();
        CategoryDAO cDao = new CategoryDAO();

        String name = request.getParameter("name");

        if (url.equals("/admin/category-add")) {
            cDao.addCategory(name);
        } else if (url.equals("/admin/category-update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean status = request.getParameter("status") != null; // Cột checkbox (có tick = true)
            cDao.updateCategory(id, name, status);
        }
        response.sendRedirect("category");
    }
}
