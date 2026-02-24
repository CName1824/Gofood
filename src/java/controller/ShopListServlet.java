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
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import model.Category;
import model.Product;

/**
 *
 * @author FPT
 */
@WebServlet(name = "ShopListServlet", urlPatterns = {"/shoplist"})
public class ShopListServlet extends HttpServlet {
  
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Category> listCategory = Database.getCategoryDao().findAll();
        request.setAttribute("listCategory", listCategory); 
        String categoryParam = request.getParameter("category");
        String priceRange = request.getParameter("priceRange");
        String origin = request.getParameter("origin"); 
        String idCategoryStr = request.getParameter("idCategory");
        int idCategory = 0;
        try {
            idCategory = Integer.parseInt(idCategoryStr);
        } catch (NumberFormatException e) {
            // bỏ qua nếu không nhập category
        }
        if (categoryParam != null && !categoryParam.isEmpty()) {
            try {
                idCategory = Integer.parseInt(categoryParam);
            } catch (NumberFormatException e) {
                idCategory = 0; // Nếu ko parse được thì để 0 nghĩa là tất cả
            }
        }
        
        List<Product> listProduct;
        if (idCategory == 0) {
            listProduct = Database.getProductDao().findAll();
        } else {
            listProduct = Database.getProductDao().getProductsByCategory(idCategory);
        }
        
        List<Product> filteredProducts = new ArrayList<>();

        for (Product p : listProduct) {
            boolean matches = true;

            // 1. Lọc theo category
            if (idCategory != 0 && p.getIdcategory() != idCategory) {
                matches = false;
            }

            // 2. Lọc theo priceRange (vd: "100000-300000")
            if (matches && priceRange != null && !priceRange.isEmpty()) {
                String[] range = priceRange.split("-");
                double min = Double.parseDouble(range[0]);
                double max = Double.parseDouble(range[1]);

                if (p.getPrice() < min || p.getPrice() > max) {
                    matches = false;
                }
            }

            // 3. Lọc theo origin
            if (matches && origin != null && !origin.isEmpty()) {
                if (!origin.equalsIgnoreCase(p.getOrigin())) {
                    matches = false;
                }
            }

            if (matches) {
                filteredProducts.add(p);
            }
        }
        // Chỉ sắp xếp danh sách hiện tại
        sapxep(request, listProduct);

        //request.setAttribute("listProduct", listProduct);
        request.setAttribute("listProduct", filteredProducts);
        request.setAttribute("categoryId", idCategory);

        request.getRequestDispatcher("views/shoplist.jsp").forward(request, response);
    }

  
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    private void sapxep(HttpServletRequest request, List<Product> products) {

        String sortBy = request.getParameter("sortBy");
        if ("name".equals(sortBy)) {
            Collections.sort(products, new Comparator<Product>() {
                public int compare(Product p1, Product p2) {
                    return p1.getName().compareToIgnoreCase(p2.getName());
                }
            });
        } else if ("price-asc".equals(sortBy)) {
            Collections.sort(products, new Comparator<Product>() {
                public int compare(Product p1, Product p2) {
                    return Double.compare(p1.getPrice(), p2.getPrice());
                }
            });
        } else if ("price-desc".equals(sortBy)) {
            Collections.sort(products, new Comparator<Product>() {
                public int compare(Product p1, Product p2) {
                    return Double.compare(p2.getPrice(), p1.getPrice());
                }
            });
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
