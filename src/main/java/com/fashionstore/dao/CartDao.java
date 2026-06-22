package com.fashionstore.dao;

import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDao {
    private Connection con;

    public CartDao(Connection con) {
        this.con = con;
    }

    public Cart getCartByUserId(int userId) {
        Cart cart = null;
        try {
            String query = "SELECT * FROM cart WHERE user_id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, userId);
            ResultSet rs = pt.executeQuery();
            if (rs.next()) {
                cart = new Cart();
                cart.setId(rs.getInt("id"));
                cart.setUserId(rs.getInt("user_id"));
            } else {
                // Create cart if not exists
                String insert = "INSERT INTO cart (user_id) VALUES (?)";
                PreparedStatement pt2 = this.con.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS);
                pt2.setInt(1, userId);
                pt2.executeUpdate();
                ResultSet rs2 = pt2.getGeneratedKeys();
                if (rs2.next()) {
                    cart = new Cart();
                    cart.setId(rs2.getInt(1));
                    cart.setUserId(userId);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cart;
    }

    public List<CartItem> getCartItems(int cartId) {
        List<CartItem> items = new ArrayList<>();
        try {
            String query = "SELECT ci.*, pv.product_id, pv.size, p.name, p.price, p.image_url " +
                           "FROM cart_items ci " +
                           "JOIN product_variants pv ON ci.variant_id = pv.id " +
                           "JOIN products p ON pv.product_id = p.id " +
                           "WHERE ci.cart_id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, cartId);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                CartItem item = new CartItem();
                item.setId(rs.getInt("id"));
                item.setCartId(rs.getInt("cart_id"));
                item.setVariantId(rs.getInt("variant_id"));
                item.setQuantity(rs.getInt("quantity"));

                Product product = new Product();
                product.setId(rs.getInt("product_id"));
                product.setName(rs.getString("name"));
                product.setPrice(rs.getBigDecimal("price"));
                product.setImageUrl(rs.getString("image_url"));

                ProductVariant variant = new ProductVariant();
                variant.setId(rs.getInt("variant_id"));
                variant.setProductId(rs.getInt("product_id"));
                variant.setSize(rs.getString("size"));

                item.setProduct(product);
                item.setVariant(variant);
                
                items.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    public boolean addToCart(int cartId, int variantId, int quantity) {
        boolean set = false;
        try {
            // check if item already exists
            String checkQuery = "SELECT * FROM cart_items WHERE cart_id=? AND variant_id=?";
            PreparedStatement pt1 = this.con.prepareStatement(checkQuery);
            pt1.setInt(1, cartId);
            pt1.setInt(2, variantId);
            ResultSet rs = pt1.executeQuery();
            if (rs.next()) {
                int existingQty = rs.getInt("quantity");
                String updateQuery = "UPDATE cart_items SET quantity=? WHERE cart_id=? AND variant_id=?";
                PreparedStatement pt2 = this.con.prepareStatement(updateQuery);
                pt2.setInt(1, existingQty + quantity);
                pt2.setInt(2, cartId);
                pt2.setInt(3, variantId);
                pt2.executeUpdate();
                set = true;
            } else {
                String insertQuery = "INSERT INTO cart_items (cart_id, variant_id, quantity) VALUES (?, ?, ?)";
                PreparedStatement pt3 = this.con.prepareStatement(insertQuery);
                pt3.setInt(1, cartId);
                pt3.setInt(2, variantId);
                pt3.setInt(3, quantity);
                pt3.executeUpdate();
                set = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return set;
    }

    public void updateCartItemQuantity(int cartItemId, int quantity) {
        try {
            String query = "UPDATE cart_items SET quantity=? WHERE id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, quantity);
            pt.setInt(2, cartItemId);
            pt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void removeCartItem(int cartItemId) {
        try {
            String query = "DELETE FROM cart_items WHERE id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, cartItemId);
            pt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void clearCart(int cartId) {
        try {
            String query = "DELETE FROM cart_items WHERE cart_id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, cartId);
            pt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
