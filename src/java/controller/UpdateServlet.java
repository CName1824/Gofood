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

/**
 *
 * @author FPT
 */
@WebServlet(name = "UpdateServlet", urlPatterns = {"/updateProduct"})
public class UpdateServlet extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doPost(HttpServletRequest requestuest, HttpServletResponse response)
            throws ServletException, IOException {
        String id = requestuest.getParameter("id");
        String name = requestuest.getParameter("name");
        double price = Double.parseDouble(requestuest.getParameter("price"));
        int quantity = Integer.parseInt(requestuest.getParameter("quantity"));
        String image = requestuest.getParameter("image");
        String origin = requestuest.getParameter("origin");
        String option = requestuest.getParameter("option");
        int idCategory = Integer.parseInt(requestuest.getParameter("idcategory"));

        Database.getProductDao().update(name, price, quantity, image, idCategory, origin, option, id);

        response.sendRedirect("product");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
