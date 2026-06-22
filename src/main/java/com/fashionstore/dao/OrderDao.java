package com.fashionstore.dao;

import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDao {
    private Connection con;

    public OrderDao(Connection con) {
        this.con = con;
    }

    public int createOrder(Order order) {
        int orderId = 0;
        try {
            String query = "INSERT INTO orders (user_id, total_amount, status, delivery_name, delivery_phone, delivery_address) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pt = this.con.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);
            pt.setInt(1, order.getUserId());
            pt.setBigDecimal(2, order.getTotalAmount());
            pt.setString(3, "PENDING");
            pt.setString(4, order.getDeliveryName());
            pt.setString(5, order.getDeliveryPhone());
            pt.setString(6, order.getDeliveryAddress());
            
            pt.executeUpdate();
            ResultSet rs = pt.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderId;
    }

    public void insertOrderItems(List<OrderItem> items) {
        try {
            String query = "INSERT INTO order_items (order_id, variant_id, quantity, price) VALUES (?, ?, ?, ?)";
            PreparedStatement pt = this.con.prepareStatement(query);
            for (OrderItem item : items) {
                pt.setInt(1, item.getOrderId());
                pt.setInt(2, item.getVariantId());
                pt.setInt(3, item.getQuantity());
                pt.setBigDecimal(4, item.getPrice());
                pt.addBatch();
            }
            pt.executeBatch();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        try {
            String query = "SELECT * FROM orders WHERE user_id=? ORDER BY created_at DESC";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, userId);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                order.setStatus(rs.getString("status"));
                order.setDeliveryName(rs.getString("delivery_name"));
                order.setDeliveryPhone(rs.getString("delivery_phone"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setCreatedAt(rs.getTimestamp("created_at"));
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orders;
    }

    public Order getOrderById(int orderId) {
        Order order = null;
        try {
            String query = "SELECT * FROM orders WHERE id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, orderId);
            ResultSet rs = pt.executeQuery();
            if (rs.next()) {
                order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setTotalAmount(rs.getBigDecimal("total_amount"));
                order.setStatus(rs.getString("status"));
                order.setDeliveryName(rs.getString("delivery_name"));
                order.setDeliveryPhone(rs.getString("delivery_phone"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setCreatedAt(rs.getTimestamp("created_at"));
                order.setItems(getOrderItems(orderId));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }

    private List<OrderItem> getOrderItems(int orderId) {
        List<OrderItem> items = new ArrayList<>();
        try {
            String query = "SELECT oi.*, pv.size, p.name, p.image_url FROM order_items oi " +
                           "JOIN product_variants pv ON oi.variant_id = pv.id " +
                           "JOIN products p ON pv.product_id = p.id " +
                           "WHERE oi.order_id=?";
            PreparedStatement pt = this.con.prepareStatement(query);
            pt.setInt(1, orderId);
            ResultSet rs = pt.executeQuery();
            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setVariantId(rs.getInt("variant_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getBigDecimal("price"));

                Product product = new Product();
                product.setName(rs.getString("name"));
                product.setImageUrl(rs.getString("image_url"));

                ProductVariant variant = new ProductVariant();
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
}
