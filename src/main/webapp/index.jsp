<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<section class="hero">
  <h1>Moda femenina con estilo</h1>
  <p>Descubre lo nuevo de MUNATEX: calidad, diseño y tendencia.</p>
  <a class="btn" href="${pageContext.request.contextPath}/productos">Ver catálogo</a>
</section>

<section class="grid">
  <div class="card">
    <h3>Catálogo actualizado</h3>
    <p>Gestiona fotos y precios sincronizado al e‑commerce.</p>
  </div>
  <div class="card">
    <h3>Pagos seguros</h3>
    <p>Listo para integrar Yape, Plin y tarjetas.</p>
  </div>
  <div class="card">
    <h3>Logística</h3>
    <p>Seguimiento de pedidos y retiro en tienda.</p>
  </div>
</section>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>
