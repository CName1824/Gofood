/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author FPT
 */
public class User {
    int id;
    String name;
    String password;
    String fullname;
    String email;
    String role;

    public User(ResultSet rs) throws SQLException {
        this.id = rs.getInt("id");
        this.name = rs.getString("name");
        this.password = rs.getString("passsword");
        this.fullname = rs.getString("fullname");
        this.email = rs.getString("email");
        this.role = rs.getString("role");
    }

    public User(int id, String name, String password, String fullname, String email, String role) {
        this.id = id;
        this.name = name;
        this.password = password;
        this.fullname = fullname;
        this.email = email;
        this.role = role;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getPassword() {
        return password;
    }

    public String getFullname() {
        return fullname;
    }

    public String getEmail() {
        return email;
    }

    public String getRole() {
        return role;
    }
    
    
    
}
