package com.munatex.web.controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

@WebServlet(name = "CartServlet", urlPatterns = {"/carrito"})
public class CartServlet extends HttpServlet {

    // Item del carrito con getters para EL
    public static class CartItem {
        private int id;
        private String name;
        private double price;
        private int qty;
        private String image;

        public CartItem(int id, String name, double price, int qty, String image) {
            this.id = id; this.name = name; this.price = price; this.qty = qty; this.image = image;
        }
        public int getId(){ return id; }
        public String getName(){ return name; }
        public double getPrice(){ return price; }
        public int getQty(){ return qty; }
        public String getImage(){ return image; }
        public double getSubtotal(){ return price * qty; }
        public void setQty(int qty){ this.qty = Math.max(1, qty); }
    }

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

    private void updateCartCount(HttpSession s, Map<Integer, CartItem> cart) {
        int count = cart.values().stream().mapToInt(CartItem::getQty).sum();
        s.setAttribute("cartCount", count);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Muestra el carrito
        req.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(true);
        Map<Integer, CartItem> cart = getCart(s);

        String action = req.getParameter("action"); // add / update / remove / checkout
        if (action == null) action = "add";

        switch (action) {
            case "add": {
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    String name = req.getParameter("name");
                    double price = Double.parseDouble(req.getParameter("price"));
                    String image = req.getParameter("image"); // puede venir vacío; OK
                    int qty = 1;
                    try { qty = Integer.parseInt(req.getParameter("qty")); } catch (Exception ignored) {}

                    CartItem item = cart.get(id);
                    if (item == null) {
                        cart.put(id, new CartItem(id, name, price, qty, image));
                    } else {
                        item.setQty(item.getQty() + qty);
                    }
                    // Guardar método de pago elegido (opcional en add)
                    String pay = req.getParameter("pay");
                    if (pay != null && !pay.isBlank()) s.setAttribute("paymentMethod", pay);
                } catch (Exception ignored) {}
                break;
            }
            case "update": {
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    int qty = Integer.parseInt(req.getParameter("qty"));
                    CartItem item = cart.get(id);
                    if (item != null) item.setQty(qty);
                } catch (Exception ignored) {}
                break;
            }
            case "remove": {
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    cart.remove(id);
                } catch (Exception ignored) {}
                break;
            }
           case "checkout": {
    String pay = req.getParameter("pay");
    if (pay != null && !pay.isBlank()) s.setAttribute("paymentMethod", pay);
    // Ir a la pantalla de pago (checkout)
    resp.sendRedirect(req.getContextPath() + "/checkout");
    return;
}
        }

        updateCartCount(s, cart);
        resp.sendRedirect(req.getContextPath() + "/carrito");
    }
}
