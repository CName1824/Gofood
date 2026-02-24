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
public class Product {
    private int id;
    private int idcategory;
    private String name;
    private String image;
    private String origin;
    private String option;
    private double price;
    private int quantity;
    private boolean status;

    public Product(int id,String name,double price,int quantity,String image,int idcategory,String origin,String option) {
        
        this.id = id;
        this.name = name;
        this.image = image;
        this.origin = origin; 
        this.option = option;
        this.price = price;
        this.quantity = quantity;
        this.idcategory = idcategory; 
    }
    public Product(ResultSet rs) throws SQLException {
        this.id = rs .getInt("ProductId");
        this.idcategory = rs.getInt("CategoryId");
        this.name = rs.getString("Name");
        this.image = rs.getString("Image");
        this.origin = rs.getString("Origin");
        this.option = rs.getString("PackageOption");
        this.price = rs.getDouble("Price");
        this.quantity = 1;
        
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public int getIdcategory() {
        return idcategory;
    }

    
    

    public String getImage() {
        return image;
    }

    public double getPrice() {
        return price;
    }

    public int getQuantity() {
        return quantity;
    }

    public String getOrigin() {
        return origin;
    }

    public String getOption() {
        return option;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setIdcategory(int idcategory) {
        this.idcategory = idcategory;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public void setOrigin(String origin) {
        this.origin = origin;
    }

    public void setOption(String option) {
        this.option = option;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }
    
    
    private static class SQLExeption extends Exception {

        public SQLExeption() {
        }
    }
    
}
