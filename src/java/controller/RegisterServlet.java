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
import java.util.List;
import model.Category;
import model.Product;
import model.User;

/**
 *
 * @author FPT
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.getRequestDispatcher("./views/register.jsp").include(request, response);
    }

  
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String err_email="",err_username="",err_repassword="";
        String username = request.getParameter("username");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email"); 
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");
        String Email_Regex = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
        boolean err = false;
        String Username_Regex = "^[A-Za-z0-9]+$";

        if (!username.matches(Username_Regex)) {
            err_username="Username không hợp lệ";
            request.getSession().setAttribute("err_username", err_username);
            err=true;
        } else {
            err_username="";
            request.getSession().removeAttribute("err_username");
        }
        if(!email.matches(Email_Regex)){
            err_email="Email khong hop le!";
            request.getSession().setAttribute("err_email", err_email);
            err=true;
        }else{
            err_email="";
            request.getSession().removeAttribute("err_email");
        }
        if(!repassword.matches(password)){
            err_repassword="Not match password!";
            request.getSession().setAttribute("err_repassword", err_repassword);
            err=true;
        }else{
            err_repassword="";
            request.getSession().removeAttribute("err_repassword");
        }
        System.out.println("Username: " + username);
        System.out.println("Email: " + email);
        System.out.println("Password: " + password);
        System.out.println("RePassword: " + repassword);

        // Sau khi validate thành công
        System.out.println("Validation OK, chuẩn bị lưu DB...");
        
        if(err){
            response.sendRedirect("register");
        }else{
            if(Database.getUserDao().findUser(email) != null 
                || Database.getUserDao().findUser(username) != null){
                request.getSession().setAttribute("exist_user", "User has existed in Database");
                response.sendRedirect("register");
            }else{
                Database.getUserDao().insertUser(username, email, password, fullname);
                User user = Database.getUserDao().findUser(email);
                request.getSession().setAttribute("user", user);
                request.getSession().removeAttribute("exist_user");
                response.sendRedirect("home");
            }
        }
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
