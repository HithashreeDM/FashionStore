package com.fashionstore.controller;

import com.fashionstore.dao.CartDao;
import com.fashionstore.dao.OrderDao;
import com.fashionstore.model.Cart;
import com.fashionstore.model.CartItem;
import com.fashionstore.model.Order;
import com.fashionstore.model.OrderItem;
import com.fashionstore.model.User;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/place-order")
public class PlaceOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");
        String country = request.getParameter("country");
        
        String fullAddress = address + ", " + city + ", " + state + " - " + pincode + ", " + country;
        
        CartDao cartDao = new CartDao(DBConnection.getConnection());
        Cart cart = cartDao.getCartByUserId(user.getId());
        List<CartItem> cartItems = cartDao.getCartItems(cart.getId());
        
        if (cartItems.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }
        
        BigDecimal total = BigDecimal.ZERO;
        for (CartItem item : cartItems) {
            BigDecimal itemTotal = item.getProduct().getPrice().multiply(new BigDecimal(item.getQuantity()));
            total = total.add(itemTotal);
        }
        
        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(total);
        order.setDeliveryName(name);
        order.setDeliveryPhone(phone);
        order.setDeliveryAddress(fullAddress);
        
        OrderDao orderDao = new OrderDao(DBConnection.getConnection());
        int orderId = orderDao.createOrder(order);
        
        if (orderId > 0) {
            List<OrderItem> orderItems = new ArrayList<>();
            for (CartItem item : cartItems) {
                OrderItem oi = new OrderItem();
                oi.setOrderId(orderId);
                oi.setVariantId(item.getVariantId());
                oi.setQuantity(item.getQuantity());
                oi.setPrice(item.getProduct().getPrice());
                orderItems.add(oi);
            }
            orderDao.insertOrderItems(orderItems);
            
            // clear cart
            cartDao.clearCart(cart.getId());
            
            request.setAttribute("orderId", orderId);
            request.getRequestDispatcher("/WEB-INF/views/order_confirmation.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/checkout?error=failed");
        }
    }
}
