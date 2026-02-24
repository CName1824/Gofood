/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import model.User;

/**
 *
 * @author FPT
 */
public interface UserDao {
    public User findUser(String emailname,String password);
    public User findUser(String emailname);
    public void insertUser(String fullname,String name,String email,String password);
}
