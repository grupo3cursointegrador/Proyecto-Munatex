package com.munatex.web.controllers;

import com.munatex.web.controllers.model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;

@WebServlet(name="CheckoutServlet", urlPatterns={"/checkout"})
public class CheckoutServlet extends HttpServlet {

    @SuppressWarnings("unchecked")
    private Map<Integer, CartItem> getCart(HttpSession s){
        Object ok = s.getAttribute("cart");
        if(ok==null){
            Map<Integer, CartItem> cart = new LinkedHashMap<>();
            s.setAttribute("cart", cart);
            return cart;
        }
        return (Map<Integer, CartItem>) ok;
    }

    private String normalizePay(String pay){
        if(pay==null) return null;
        switch(pay){ case "card": case "debit": case "yape": case "plin": case "cod": return pay; default: return null; }
    }

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(true);
        if(session.getAttribute("authUser")==null){
            session.setAttribute("next","/checkout");
            resp.sendRedirect(req.getContextPath()+"/login");
            return;
        }
        Map<Integer, CartItem> cart = getCart(session);
        if(cart.isEmpty()){ resp.sendRedirect(req.getContextPath()+"/productos"); return; }
        String qPay = normalizePay(req.getParameter("pay"));
        if(qPay!=null) session.setAttribute("paymentMethod", qPay);
        if(session.getAttribute("paymentMethod")==null) session.setAttribute("paymentMethod","card");
        req.getRequestDispatcher("/WEB-INF/jsp/checkout.jsp").forward(req, resp);
    }

    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(true);
        if(session.getAttribute("authUser")==null){
            session.setAttribute("next","/checkout");
            resp.sendRedirect(req.getContextPath()+"/login");
            return;
        }
        Map<Integer, CartItem> cart = getCart(session);
        if(cart.isEmpty()){ resp.sendRedirect(req.getContextPath()+"/productos"); return; }

        String postedPay = normalizePay(req.getParameter("pay"));
        if(postedPay!=null) session.setAttribute("paymentMethod", postedPay);
        String method = (String) session.getAttribute("paymentMethod"); if(method==null) method="card";

        boolean ok = true; String error=null;
        if("card".equals(method) || "debit".equals(method)){
            String holder=req.getParameter("holder"), number=req.getParameter("number"),
                   expiry=req.getParameter("expiry"), cvv=req.getParameter("cvv");
            if(holder==null||holder.isBlank()|| number==null||number.replaceAll("\\s+","").length()<13
               || expiry==null||!expiry.matches("\\d{2}/\\d{2}") || cvv==null||!cvv.matches("\\d{3,4}")){
                ok=false; error="Completa los datos de la tarjeta correctamente.";
            }
        }else if("yape".equals(method)||"plin".equals(method)){
            String ref=req.getParameter("transfer_ref");
            if(ref==null||ref.trim().length()<6){ ok=false; error="Ingresa la referencia/ID de transferencia (mín. 6 caracteres)."; }
        }else if(!"cod".equals(method)){ ok=false; error="Método de pago inválido."; }

        if(!ok){ req.setAttribute("error",error); req.getRequestDispatcher("/WEB-INF/jsp/checkout.jsp").forward(req,resp); return; }

        // Datos de la orden
        String orderNumber = "MX-" + (100000 + ThreadLocalRandom.current().nextInt(900000));
        Map<Integer,Integer> items = new LinkedHashMap<>();
        double total = 0.0;
        for(CartItem it: cart.values()){
            int pid = it.getProduct().getId();
            int qty = it.getQty();
            items.put(pid, qty);
            total += it.getProduct().getPrice() * qty;
        }

        // Persistencia (si tu DAO está listo)
        try{
            com.munatex.web.dao.OrderDAO orderDAO = new com.munatex.web.dao.OrderDAO();
            int orderId = orderDAO.createOrder(orderNumber, null, total, 0.0, method, null, null, items);
            session.setAttribute("orderId", orderId);
        }catch(Exception e){
            System.err.println("Orden no persistida: " + e.getMessage());
        }

        session.setAttribute("orderNumber", orderNumber);
        cart.clear(); session.setAttribute("cartCount", 0);
        req.getRequestDispatcher("/WEB-INF/jsp/order_success.jsp").forward(req, resp);
    }
}
