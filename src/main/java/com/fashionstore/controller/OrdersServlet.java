package com.fashionstore.controller;

import com.fashionstore.dao.OrderDao;
import com.fashionstore.model.Order;
import com.fashionstore.model.User;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/orders")
public class OrdersServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        OrderDao orderDao = new OrderDao(DBConnection.getConnection());
        
        List<Order> orders = orderDao.getOrdersByUserId(user.getId());
        request.setAttribute("orders", orders);
        
        request.getRequestDispatcher("/WEB-INF/views/orders.jsp").forward(request, response);
    }
}
