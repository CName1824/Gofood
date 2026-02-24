/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Category;

/**
 *
 * @author FPT
 */
public interface CategoryDao {
    public List<Category> findAll();
    void add(String name);
    void update(String id, String name);
    void delete(int id);
}
