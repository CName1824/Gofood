/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Category;
import model.Product;
import model.User;

/**
 *
 * @author FPT
 */
@WebServlet(name = "ProductServlet", urlPatterns = {"/product"})
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");
        

        // Xử lý xóa
        if ("delete".equals(action) && idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                Database.getProductDao().delete(id);
                response.sendRedirect("product");
                return;
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // Load danh sách sản phẩm
        List<Product> listProduct = Database.getProductDao().findAll();
        request.setAttribute("listProduct", listProduct);

        // Forward tới JSP quản lý sản phẩm
        request.getRequestDispatcher("./views/product.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
         // Lấy dữ liệu từ form
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String image = request.getParameter("image");
        String origin = request.getParameter("origin");
        String option = request.getParameter("option");

        // Kiểm tra và parse các giá trị số
        double price = 0;
        int quantity = 0;
        int idCategory = 0;
        int id = 0;

        try {
            
            
            String priceStr = request.getParameter("price");
            if (priceStr != null && !priceStr.trim().isEmpty()) {
                price = Double.parseDouble(priceStr.trim());
            }

            String quantityStr = request.getParameter("quantity");
            if (quantityStr != null && !quantityStr.trim().isEmpty()) {
                quantity = Integer.parseInt(quantityStr.trim());
            }

            String idCategoryStr = request.getParameter("idcategory");
            if (idCategoryStr != null && !idCategoryStr.trim().isEmpty()) {
                idCategory = Integer.parseInt(idCategoryStr.trim());
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            // Có thể redirect lại kèm thông báo lỗi
        }
        Database.getProductDao().add(name,price,quantity,image,idCategory,origin,option);
        
        // Chỉ redirect, không include
        response.sendRedirect(request.getContextPath() + "/product");
    }


    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
