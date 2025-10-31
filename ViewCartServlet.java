// src/main/java/com/munatex/web/controllers/ViewCartServlet.java
package com.munatex.web.controllers;

import com.munatex.web.controllers.model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet(name = "ViewCartServlet", urlPatterns = {"/carrito"})
public class ViewCartServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private Map<Integer, CartItem> getCart(HttpSession s) {
        Object ok = s.getAttribute("cart");
        if (ok == null) {
            Map<Integer, CartItem> cart = new LinkedHashMap<>();
            s.setAttribute("cart", cart);
            return cart;
        }
        return (Map<Integer, CartItem>) ok;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(true);
        Map<Integer, CartItem> cart = getCart(session);

        // calcula total para la vista
        double total = 0.0;
        for (CartItem it : cart.values()) {
            total += it.getProduct().getPrice() * it.getQty();
        }

        req.setAttribute("cart", cart);
        req.setAttribute("total", total);

        // OJO: en tu estructura el JSP vive en /WEB-INF/jsp/
        req.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(req, resp);
    }
}
