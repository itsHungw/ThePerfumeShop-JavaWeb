package controller.admin;

import dal.CategoryDAO;
import dal.ProductDAO;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import model.Category;
import model.Product;

@WebServlet(name = "AdminProductServlet", urlPatterns = { "/admin/product", "/admin/add", "/admin/update",
        "/admin/delete" })
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AdminProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String url = request.getServletPath();
        ProductDAO pDao = new ProductDAO();
        CategoryDAO cDao = new CategoryDAO();

        if (url.equals("/admin/product")) {
            int pageIndex = 1;
            int pageSize = 6;
            String pageStr = request.getParameter("page");
            if (pageStr != null && !pageStr.isEmpty()) {
                pageIndex = Integer.parseInt(pageStr);
            }
            List<Product> list = pDao.getProductsAdmin(pageIndex, pageSize); // Admin thấy hết
            int totalProducts = pDao.countAllProducts();
            int totalPages = (int) Math.ceil((double) totalProducts / pageSize);

            request.setAttribute("products", list);
            request.setAttribute("pageIndex", pageIndex);
            request.setAttribute("totalPages", totalPages);
            request.getRequestDispatcher("/admin/product-list.jsp").forward(request, response);
        } else if (url.equals("/admin/add")) {
            List<Category> cats = cDao.getAllCategoriesAdmin(1, 1000);
            request.setAttribute("categories", cats);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if (url.equals("/admin/update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product p = pDao.getProductById(id);
            List<Category> cats = cDao.getAllCategoriesAdmin(1, 1000);
            request.setAttribute("product", p);
            request.setAttribute("categories", cats);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if (url.equals("/admin/delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            pDao.deleteProduct(id);
            response.sendRedirect("product");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String url = request.getServletPath();
        ProductDAO pDao = new ProductDAO();

        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String discountPriceRaw = request.getParameter("discountPrice");
        Double discountPrice = (discountPriceRaw != null && !discountPriceRaw.isEmpty())
                ? Double.parseDouble(discountPriceRaw)
                : null;
        int catId = Integer.parseInt(request.getParameter("categoryId"));

        // Upload Ảnh
        String image = request.getParameter("currentImage");
        Part filePart = request.getPart("imageFile");

        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String realPath = request.getServletContext().getRealPath("");
            if (realPath == null)
                realPath = request.getServletContext().getRealPath("/");
            String uploadPath = realPath + File.separator + "images" + File.separator + "products";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            filePart.write(uploadPath + File.separator + fileName);
            image = "images/products/" + fileName;
        }

        Product p = new Product(0, name, desc, price, discountPrice, image, catId);

        if (url.equals("/admin/add")) {
            pDao.addProduct(p);
        } else if (url.equals("/admin/update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            p.setProductId(id);
            pDao.updateProduct(p);
        }
        response.sendRedirect("product");
    }
}
