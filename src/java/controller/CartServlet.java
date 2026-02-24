/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import model.Product;


/**
 *
 * @author FPT
 */
@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        List<Product> cart = (List<Product>) session.getAttribute("cart");
        
        if (cart == null) {
            cart = new ArrayList<>();
        }
        if(request.getParameter("clear")!=null)request.getSession().setAttribute("cart", new ArrayList<>());
        request.getRequestDispatcher("./views/cart.jsp").include(request, response);
        
       
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        updateDelete(request, response);
    }
    void updateDelete(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException{
            String action = request.getParameter("action");
        int id_product = Integer.parseInt(request.getParameter("id_product"));
        switch(action){
            case "update":
                doUpdate(request, id_product);break;
            case "delete":
                doDelete(request, id_product);break;
        }
        request.getRequestDispatcher("./views/cart.jsp").include(request, response);
    }
    
    void doUpdate(HttpServletRequest request,int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        for(Product pro: cart){
            if(pro.getId()==id_product && quantity>0){
                pro.setQuantity(quantity);break;
            }
        }
        request.getSession().setAttribute("cart", cart);
    }
    void doDelete(HttpServletRequest request,int id_product){
        List<Product> cart = (List<Product>)request.getSession().getAttribute("cart");
        for(Product pro: cart){
            if(pro.getId()==id_product){
                cart.remove(pro);break;
            }
        }
        request.getSession().setAttribute("cart", cart);
    }

}
