/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Product;

/**
 *
 * @author FPT
 */
public interface ProductDao {
    public List<Product> findAll();
    public Product findProduct(int id_product);
    public List<Product> getProductsByCategory(int categoryId);
    public List<Product> filterAndSortProducts(List<Product> allProducts,
                                           String search,
                                           String categoryId,
                                           String priceRange,
                                           String origin,
                                           String sortBy);
    public List<Product> getProductsByproductid(int productId);
    public List<Product> searchProducts(String productName);
    public void add(String name,double price,int quantity,String image,int idCategory,String origin,String option);
    public void update(String name,double price,int quantity,String image,int idCategory,String origin,String option,String id);
    public void delete(int productId); 
}
