package com.munatex.web.controllers;

import com.munatex.web.models.Product;
import com.munatex.web.utils.DataStore;
import com.munatex.web.dao.ProductDAO;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name="ProductServlet", urlPatterns={"/productos"})
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam != null) {
            int id = Integer.parseInt(idParam);
            Product p = null;
            try {
                ProductDAO dao = new ProductDAO();
                p = dao.findById(id);
            } catch (SQLException ex) {
                p = DataStore.getProductById(id);
            }
            if (p == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            req.setAttribute("product", p);
            req.getRequestDispatcher("/WEB-INF/jsp/product.jsp").forward(req, resp);
        } else {
            List<Product> list;
            try {
                ProductDAO dao = new ProductDAO();
                list = dao.findAll();
            } catch (SQLException ex) {
                // si falla la BD, usar datos en memoria
                list = DataStore.getProducts();
            }
            req.setAttribute("products", list);
            req.getRequestDispatcher("/WEB-INF/jsp/products.jsp").forward(req, resp);
        }
    }
}
