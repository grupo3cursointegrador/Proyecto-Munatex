package com.manutex.web;

import com.manutex.web.model.CartItem;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet(name="ViewCartServlet", urlPatterns={"/cart"})
public class ViewCartServlet extends HttpServlet {
  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    HttpSession session = req.getSession(true);
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    req.setAttribute("cart", cart);
    req.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(req, resp);
  }
}
