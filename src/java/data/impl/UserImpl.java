/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.UserDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.User;

/**
 *
 * @author FPT
 */
public class UserImpl implements UserDao {
    Connection con = MySQLDriver.getConnection();
    @Override
    public User findUser(String emailname,String password){
        String sql;
        if(emailname.contains("@"))
            sql="select * from users where Email = '"+emailname+
                    "' and Password = '"+password+"'";
        else
            sql="select * from users where Username = '"+emailname+
                    "' and Password = '"+password+"'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next()){
                int id = rs.getInt("UserId");
                String name = rs.getString("Username");
                String pass = rs.getString("Password");
                String fullname = rs.getString("FullName");
                String email = rs.getString("Email");
                String role = rs.getString("Role");
                return new User(id,name,pass,fullname,email,role);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    @Override
    public User findUser(String emailname) {
        String sql;
        if (emailname.contains("@")) {
            sql = "SELECT * FROM users WHERE Email = ?";
        } else {
            sql = "SELECT * FROM users WHERE Username = ?";
        }

        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            sttm.setString(1, emailname);
            ResultSet rs = sttm.executeQuery();

            if (rs.next()) {
                int id = rs.getInt("UserId");  // nhớ đúng tên cột trong DB
                String name = rs.getString("Username");
                String pass = rs.getString("Password");
                String fullname = rs.getString("FullName");
                String email = rs.getString("Email");
                String role = rs.getString("Role");

                return new User(id, name, pass, fullname, email, role);
            }
            rs.close();
            sttm.close();
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertUser(String name,String email,String password,String fullname){
        
        String sql = "INSERT INTO users (Username, Email, Password, FullName, Role) VALUES (?, ?, ?, ?, ?)";

    try {
        PreparedStatement sttm = con.prepareStatement(sql);
        sttm.setString(1, name);
        sttm.setString(2, email);
        sttm.setString(3, password);
        sttm.setString(4, fullname);
        sttm.setString(5, ""); // gán mặc định role = user

        sttm.executeUpdate();  // <-- phải có dòng này để chạy
        sttm.close();
        
    } catch (SQLException e) {
        e.printStackTrace();
    }
    }
    
}
