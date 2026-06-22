package com.fashionstore.controller;

import com.fashionstore.dao.CategoryDao;
import com.fashionstore.dao.ProductDao;
import com.fashionstore.model.Category;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryParam = request.getParameter("category");
        String searchQuery = request.getParameter("search");
        String sortParam = request.getParameter("sort");
        
        ProductDao productDao = new ProductDao(DBConnection.getConnection());
        
        List<Product> products;
        
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            products = productDao.searchProducts(searchQuery, sortParam);
            request.setAttribute("searchQuery", searchQuery);
        } else if (categoryParam != null && !categoryParam.isEmpty()) {
            products = productDao.getProductsByCategoryName(categoryParam, sortParam);
            request.setAttribute("selectedCategory", categoryParam);
        } else {
            products = productDao.getAllProducts(sortParam);
        }
        
        request.setAttribute("currentSort", sortParam);

        
        // Fetch variants for all products (for Quick View modal)
        Map<Integer, List<ProductVariant>> variantsMap = productDao.getVariantsForProducts(products);
        
        request.setAttribute("products", products);
        request.setAttribute("variantsMap", variantsMap);
        request.getRequestDispatcher("/WEB-INF/views/products.jsp").forward(request, response);
    }
}
