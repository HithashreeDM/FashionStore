package com.fashionstore.controller;

import com.fashionstore.dao.ProductDao;
import com.fashionstore.model.Product;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ProductDao productDao = new ProductDao(DBConnection.getConnection());
        
        List<Product> menProducts = productDao.getProductsByCategoryName("Men", null);
        List<Product> womenProducts = productDao.getProductsByCategoryName("Women", null);
        List<Product> kidsProducts = productDao.getProductsByCategoryName("Kids", null);
        
        // Limit to 3 each as requested
        if (menProducts.size() > 3) menProducts = menProducts.subList(0, 3);
        if (womenProducts.size() > 3) womenProducts = womenProducts.subList(0, 3);
        if (kidsProducts.size() > 3) kidsProducts = kidsProducts.subList(0, 3);
        
        request.setAttribute("menProducts", menProducts);
        request.setAttribute("womenProducts", womenProducts);
        request.setAttribute("kidsProducts", kidsProducts);
        
        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
