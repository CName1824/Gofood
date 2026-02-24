/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductDao;
import data.driver.MySQLDriver;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.stream.Stream;
import model.Product;

/**
 *
 * @author FPT
 */
public class ProductImpl implements ProductDao {
    Connection con = MySQLDriver.getConnection();
    
    public Connection getConnection() {
        try {
            if (con == null || con.isClosed()) {
                con = MySQLDriver.getConnection();
            }   } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    return con;
    }
    @Override
    public List<Product> findAll() {
        List<Product> listProduct = new ArrayList<>();
        String sql = "select * from product";
        try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)){
            
            ResultSet rs = sttm.executeQuery();
            while(rs.next()){
                int id = rs .getInt("ProductId");
                int id_category = rs.getInt("CategoryId");
                String name = rs.getString("Name");
                String image = rs.getString("Image");
                String origin = rs.getString("Origin");
                String option = rs.getString("PackageOption");
                double price = rs.getDouble("Price");
                int quantity = rs.getInt("Quantity");
                
                listProduct.add(new Product(id, name, price, quantity, image, id_category, origin, option));
            }
                
            
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }

    @Override
    public List<Product> getProductsByCategory(int categoryId) {
    List<Product> listProduct = new ArrayList<>();
    String sql = "SELECT * FROM product WHERE CategoryId = ?";

    try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)) {
        sttm.setInt(1, categoryId);
        ResultSet rs = sttm.executeQuery();
        while(rs.next()){
            int id = rs .getInt("ProductId");
            int id_category = rs.getInt("CategoryId");
            String name = rs.getString("Name");
            String image = rs.getString("Image");
            String origin = rs.getString("Origin");
            String option = rs.getString("PackageOption");
            double price = rs.getDouble("Price");
            int quantity = rs.getInt("Quantity");
            listProduct.add(new Product(id, name, price, quantity, image, id_category, origin, option));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
        return listProduct;
    }
    @Override
    public List<Product> getProductsByproductid(int productId) {
    List<Product> listProduct = new ArrayList<>();
    String sql = "SELECT * FROM product WHERE ProductId = ?";

    try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)){
        sttm.setInt(1, productId);
        ResultSet rs = sttm.executeQuery();
        while(rs.next()){
            int id = rs .getInt("ProductId");
            int id_category = rs.getInt("CategoryId");
            String name = rs.getString("Name");
            String image = rs.getString("Image");
            String origin = rs.getString("Origin");
            String option = rs.getString("PackageOption");
            double price = rs.getDouble("Price");
            int quantity = rs.getInt("Quantity");
            listProduct.add(new Product(id, name, price, quantity, image, id_category, origin, option));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
        return listProduct;
    }
    
    @Override
    public List<Product> filterAndSortProducts(List<Product> allProducts,
                                           String search,
                                           String categoryId,
                                           String priceRange,
                                           String origin,
                                           String sortBy) {
        List<Product> filtered = new ArrayList<Product>();

        for (Product p : allProducts) {
            boolean matches = true;

            // Lọc theo category
            if (categoryId != null && !categoryId.isEmpty()) {
                int catId = Integer.parseInt(categoryId);
                if (p.getIdcategory() == 0 || p.getIdcategory() != catId) {
                    matches = false;
                }
            }

            // Lọc theo search (tên sản phẩm, không phân biệt hoa thường)
            if (matches && search != null && !search.isEmpty()) {
                if (p.getName() == null || !p.getName().toLowerCase().contains(search.toLowerCase())) {
                    matches = false;
                }
            }

            // Lọc theo origin
            if (matches && origin != null && !origin.isEmpty()) {
                if (p.getOrigin() == null || !p.getOrigin().equalsIgnoreCase(origin)) {
                    matches = false;
                }
            }

            // Lọc theo priceRange dạng "min-max"
            if (matches && priceRange != null && !priceRange.isEmpty()) {
                String[] parts = priceRange.split("-");
                if (parts.length == 2) {
                    try {
                        double min = Double.parseDouble(parts[0]);
                        double max = Double.parseDouble(parts[1]);
                        if (p.getPrice() < min || p.getPrice() > max) {
                            matches = false;
                        }
                    } catch (NumberFormatException e) {
                        // Bỏ qua nếu format sai
                    }
                }
            }

            if (matches) {
                filtered.add(p);
            }
            }

            // Sắp xếp theo sortBy
            if (sortBy != null) {
                if (sortBy.equals("priceAsc")) {
                    Collections.sort(filtered, new Comparator<Product>() {
                        @Override
                        public int compare(Product o1, Product o2) {
                            return Double.compare(o1.getPrice(), o2.getPrice());
                        }
                    });
                } else if (sortBy.equals("priceDesc")) {
                    Collections.sort(filtered, new Comparator<Product>() {
                        @Override
                        public int compare(Product o1, Product o2) {
                            return Double.compare(o2.getPrice(), o1.getPrice());
                        }
                    });
                }
                // Bạn có thể thêm các kiểu sắp xếp khác tương tự
            }

        return filtered;
    }
    
    @Override
    public Product findProduct(int id_product){
        String sql = "select * from product where Productid="+id_product;
        try(Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)) {
            ResultSet rs = sttm.executeQuery();
            if(rs.next()) return new Product(rs);
        
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    @Override
    public List<Product> searchProducts(String productName){
        List<Product> listProduct = new ArrayList<>();
        String sql = "SELECT * FROM product WHERE Name LIKE ?";


        try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)){
            sttm.setString(1, "%" + productName + "%");

            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("ProductId");
                int id_category = rs.getInt("CategoryId");
                String name = rs.getString("Name");
                String image = rs.getString("Image");
                String origin = rs.getString("Origin");
                String option = rs.getString("PackageOption");
                double price = rs.getDouble("Price");
                int quantity = rs.getInt("Quantity");

                listProduct.add(new Product(id, name, price, quantity, image, id_category, origin, option));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return listProduct;
    }
    
    // Thêm sản phẩm
    @Override
    public void add(String name,double price,int quantity,String image,int idCategory,String origin,String option) {
        String sql = "INSERT INTO product (Name, Price, Quantity, Image, CategoryId, Origin, PackageOption) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)) {
            sttm.setString(1, name);
            sttm.setDouble(2, price);
            sttm.setInt(3, quantity);
            sttm.setString(4, image);
            sttm.setInt(5, idCategory);
            sttm.setString(6, origin);
            sttm.setString(7, option);

            sttm.executeUpdate();
            sttm.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        }
    

    // Cập nhật sản phẩm
    @Override
    public void update(String name,double price,int quantity,String image,int idCategory,String origin,String option,String id) {
        String sql = "UPDATE product SET Name=?, Price=?, Quantity=?, Image=?, CategoryId=?, Origin=?, PackageOption=? " +
                     "WHERE ProductId=?";
        try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)){
            sttm.setString(1, name);
            sttm.setDouble(2, price);
            sttm.setInt(3, quantity);
            sttm.setString(4, image);
            sttm.setInt(5, idCategory);
            sttm.setString(6, origin);
            sttm.setString(7, option);
            sttm.setString(8, id)  ;

            sttm.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
}

    // Xóa sản phẩm
    @Override
    public void delete(int productId) {
    String sql = "DELETE FROM product WHERE ProductId=?";
    try (Connection conn = getConnection();
         PreparedStatement sttm = conn.prepareStatement(sql)) {
        sttm.setInt(1, productId);
        sttm.executeUpdate();
    } catch (SQLException e) {
        e.printStackTrace();
    }
}
    
    
     
}
