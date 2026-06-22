package com.fashionstore.dao;

import com.fashionstore.model.User;
import java.sql.*;

public class UserDao {
    private Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }

    public boolean registerUser(User user) {
        boolean set = false;
        String query = "INSERT INTO users (name, email, password, phone, address, city, state, pincode, country) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pt = this.con.prepareStatement(query)) {
            pt.setString(1, user.getName());
            pt.setString(2, user.getEmail());
            pt.setString(3, user.getPassword());
            pt.setString(4, user.getPhone());
            pt.setString(5, user.getAddress());
            pt.setString(6, user.getCity());
            pt.setString(7, user.getState());
            pt.setString(8, user.getPincode());
            pt.setString(9, user.getCountry());
            
            int result = pt.executeUpdate();
            if (result > 0) set = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return set;
    }

    public User loginUser(String email) {
        User user = null;
        String query = "SELECT * FROM users WHERE email=?";
        try (PreparedStatement pt = this.con.prepareStatement(query)) {
            pt.setString(1, email);
            try (ResultSet rs = pt.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setPhone(rs.getString("phone"));
                    user.setAddress(rs.getString("address"));
                    user.setCity(rs.getString("city"));
                    user.setState(rs.getString("state"));
                    user.setPincode(rs.getString("pincode"));
                    user.setCountry(rs.getString("country"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    public User getUserById(int id) {
        User user = null;
        String query = "SELECT * FROM users WHERE id=?";
        try (PreparedStatement pt = this.con.prepareStatement(query)) {
            pt.setInt(1, id);
            try (ResultSet rs = pt.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setId(rs.getInt("id"));
                    user.setName(rs.getString("name"));
                    user.setEmail(rs.getString("email"));
                    user.setPassword(rs.getString("password"));
                    user.setPhone(rs.getString("phone"));
                    user.setAddress(rs.getString("address"));
                    user.setCity(rs.getString("city"));
                    user.setState(rs.getString("state"));
                    user.setPincode(rs.getString("pincode"));
                    user.setCountry(rs.getString("country"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}
