package com.fashionstore.dao;

import com.fashionstore.model.Category;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDao {
    private Connection con;

    public CategoryDao(Connection con) {
        this.con = con;
    }

    public List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        try {
            String query = "SELECT * FROM categories";
            PreparedStatement pt = this.con.prepareStatement(query);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                Category row = new Category();
                row.setId(rs.getInt("id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                categories.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return categories;
    }
}
