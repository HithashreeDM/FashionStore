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

@WebServlet("/order-details")
public class OrderDetailsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        int orderId = Integer.parseInt(request.getParameter("id"));
        
        OrderDao orderDao = new OrderDao(DBConnection.getConnection());
        Order order = orderDao.getOrderById(orderId);
        
        if (order != null && order.getUserId() == user.getId()) {
            request.setAttribute("order", order);
            request.getRequestDispatcher("/WEB-INF/views/order_details.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/orders");
        }
    }
}
