package com.fashionstore.dao;

import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ProductDao {
    private Connection con;

    public ProductDao(Connection con) {
        this.con = con;
    }

    public List<Product> getAllProducts(String sort) {
        List<Product> products = new ArrayList<>();
        try {
            String query = "SELECT * FROM products WHERE is_active=TRUE";
            if ("low".equals(sort)) query += " ORDER BY price ASC";
            else if ("high".equals(sort)) query += " ORDER BY price DESC";
            
            PreparedStatement pt = this.con.prepareStatement(query);
            ResultSet rs = pt.executeQuery();

            while (rs.next()) {
                Product row = new Product();
                row.setId(rs.getInt("id"));
                row.setCategoryId(rs.getInt("category_id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                row.setPrice(rs.getBigDecimal("price"));
                row.setImageUrl(rs.getString("image_url"));
                row.setActive(rs.getBoolean("is_active"));
                products.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> products = new ArrayList<>();
        try {
            String query = "SELECT * FROM products WHERE category_id=? AND is_active=TRUE";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, categoryId);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                Product row = new Product();
                row.setId(rs.getInt("id"));
                row.setCategoryId(rs.getInt("category_id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                row.setPrice(rs.getBigDecimal("price"));
                row.setImageUrl(rs.getString("image_url"));
                row.setActive(rs.getBoolean("is_active"));
                products.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }
    public List<Product> getProductsByCategoryName(String categoryName, String sort) {
        List<Product> products = new ArrayList<>();
        try {
            String query = "SELECT p.* FROM products p JOIN categories c ON p.category_id = c.id " +
                          "WHERE LOWER(c.name) = LOWER(?) AND p.is_active=TRUE";
            if ("low".equals(sort)) query += " ORDER BY p.price ASC";
            else if ("high".equals(sort)) query += " ORDER BY p.price DESC";
            
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setString(1, categoryName);
            ResultSet rs = pt.executeQuery();

            while (rs.next()) {
                Product row = new Product();
                row.setId(rs.getInt("id"));
                row.setCategoryId(rs.getInt("category_id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                row.setPrice(rs.getBigDecimal("price"));
                row.setImageUrl(rs.getString("image_url"));
                row.setActive(rs.getBoolean("is_active"));
                products.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public Product getProductById(int id) {
        Product row = null;
        try {
            String query = "SELECT * FROM products WHERE id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, id);
            ResultSet rs = pt.executeQuery();
            if (rs.next()) {
                row = new Product();
                row.setId(rs.getInt("id"));
                row.setCategoryId(rs.getInt("category_id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                row.setPrice(rs.getBigDecimal("price"));
                row.setImageUrl(rs.getString("image_url"));
                row.setActive(rs.getBoolean("is_active"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    public List<Product> searchProducts(String keyword, String sort) {
        List<Product> products = new ArrayList<>();
        try {
            String query = "SELECT * FROM products WHERE (name LIKE ? OR description LIKE ?) AND is_active=TRUE";
            if ("low".equals(sort)) query += " ORDER BY price ASC";
            else if ("high".equals(sort)) query += " ORDER BY price DESC";
            
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setString(1, "%" + keyword + "%");
            pt.setString(2, "%" + keyword + "%");
            ResultSet rs = pt.executeQuery();

            while (rs.next()) {
                Product row = new Product();
                row.setId(rs.getInt("id"));
                row.setCategoryId(rs.getInt("category_id"));
                row.setName(rs.getString("name"));
                row.setDescription(rs.getString("description"));
                row.setPrice(rs.getBigDecimal("price"));
                row.setImageUrl(rs.getString("image_url"));
                row.setActive(rs.getBoolean("is_active"));
                products.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return products;
    }

    public List<ProductVariant> getProductVariants(int productId) {
        List<ProductVariant> variants = new ArrayList<>();
        try {
            String query = "SELECT * FROM product_variants WHERE product_id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, productId);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                ProductVariant row = new ProductVariant();
                row.setId(rs.getInt("id"));
                row.setProductId(rs.getInt("product_id"));
                row.setSize(rs.getString("size"));
                row.setStock(rs.getInt("stock"));
                variants.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return variants;
    }

    public ProductVariant getVariantById(int variantId) {
        ProductVariant row = null;
        try {
            String query = "SELECT * FROM product_variants WHERE id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, variantId);
            ResultSet rs = pt.executeQuery();
            if (rs.next()) {
                row = new ProductVariant();
                row.setId(rs.getInt("id"));
                row.setProductId(rs.getInt("product_id"));
                row.setSize(rs.getString("size"));
                row.setStock(rs.getInt("stock"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    /**
     * Bulk fetch variants for a list of products.
     * Returns a Map where key = product_id and value = list of variants for that product.
     */
    public Map<Integer, List<ProductVariant>> getVariantsForProducts(List<Product> products) {
        Map<Integer, List<ProductVariant>> variantsMap = new HashMap<>();
        if (products == null || products.isEmpty()) return variantsMap;

        try {
            // Build IN clause
            StringBuilder sb = new StringBuilder("SELECT * FROM product_variants WHERE product_id IN (");
            for (int i = 0; i < products.size(); i++) {
                sb.append("?");
                if (i < products.size() - 1) sb.append(",");
            }
            sb.append(") ORDER BY product_id, FIELD(size, 'S', 'M', 'L', 'XL')");

            PreparedStatement pt = this.con.prepareStatement(sb.toString());
            for (int i = 0; i < products.size(); i++) {
                pt.setInt(i + 1, products.get(i).getId());
            }

            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                ProductVariant variant = new ProductVariant();
                variant.setId(rs.getInt("id"));
                variant.setProductId(rs.getInt("product_id"));
                variant.setSize(rs.getString("size"));
                variant.setStock(rs.getInt("stock"));

                variantsMap.computeIfAbsent(variant.getProductId(), k -> new ArrayList<>()).add(variant);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return variantsMap;
    }
}
