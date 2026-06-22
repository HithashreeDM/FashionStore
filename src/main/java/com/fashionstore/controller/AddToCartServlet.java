package com.fashionstore.controller;

import com.fashionstore.dao.CartDao;
import com.fashionstore.model.Cart;
import com.fashionstore.model.User;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/add-to-cart")
public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        int variantId = Integer.parseInt(request.getParameter("variantId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        
        CartDao cartDao = new CartDao(DBConnection.getConnection());
        Cart cart = cartDao.getCartByUserId(user.getId());
        
        cartDao.addToCart(cart.getId(), variantId, quantity);
        
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}
