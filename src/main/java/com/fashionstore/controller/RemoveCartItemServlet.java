package com.fashionstore.controller;

import com.fashionstore.dao.CartDao;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/remove-cart-item")
public class RemoveCartItemServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int cartItemId = Integer.parseInt(request.getParameter("cartItemId"));
        
        CartDao cartDao = new CartDao(DBConnection.getConnection());
        cartDao.removeCartItem(cartItemId);
        
        response.sendRedirect(request.getContextPath() + "/cart");
    }
}
