package com.manutex.web;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

@WebServlet(name="LoginServlet", urlPatterns={"/login"})
public class LoginServlet extends HttpServlet {
  private static final Set<String> USERS = new HashSet<>(Arrays.asList(
    "admin",
    "admin@manutex",
    "admin@munatex"
  ));

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
  }

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    String email = req.getParameter("email");
    String pass = req.getParameter("password");

    if(email != null) email = email.trim().toLowerCase();
    if(USERS.contains(email) && "1234".equals(pass)){
      req.getSession(true).setAttribute("authUser", email);
      resp.sendRedirect(req.getContextPath() + "/home");
      return;
    }
    req.setAttribute("error", "Credenciales inválidas");
    req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
  }
}
