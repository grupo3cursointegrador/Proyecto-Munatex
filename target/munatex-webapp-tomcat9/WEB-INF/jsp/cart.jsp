<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<main class="container">
  <h1>Carrito</h1>

  <c:set var="cart" value="${sessionScope.cart}" />
  <c:choose>
    <c:when test="${empty cart}">
      <p>Tu carrito está vacío. <a href="<c:url value='/productos'/>">Ver productos</a></p>
    </c:when>

    <c:otherwise>
      <table class="table" style="width:100%;border-collapse:collapse;margin-top:10px">
        <thead>
          <tr>
            <th style="text-align:left;padding:8px;border-bottom:1px solid #e6eef7;">Producto</th>
            <th style="text-align:right;padding:8px;border-bottom:1px solid #e6eef7;">P.U.</th>
            <th style="text-align:center;padding:8px;border-bottom:1px solid #e6eef7;">Cant.</th>
            <th style="text-align:right;padding:8px;border-bottom:1px solid #e6eef7;">Subtotal</th>
            <th style="padding:8px;border-bottom:1px solid #e6eef7;"></th>
          </tr>
        </thead>

        <tbody>
          <c:set var="total" value="0" />
          <c:forEach var="item" items="${cart.values()}">
            <tr>
              <td style="padding:8px;">
                <div style="display:flex;gap:10px;align-items:center;">
                  <c:if test="${not empty item.image}">
                    <img src="<c:url value='/assets/img/products/${item.image}'/>"
                         alt="${item.name}"
                         style="width:60px;height:40px;object-fit:cover;border-radius:6px;border:1px solid #e8eef7;">
                  </c:if>
                  <div>
                    <div style="font-weight:600">${item.name}</div>
                    <div style="font-size:12px;color:#6b7a90">ID: ${item.id}</div>
                  </div>
                </div>
              </td>

              <td style="text-align:right;padding:8px;">S/ ${item.price}</td>

              <td style="text-align:center;padding:8px;">
                <!-- ACTUALIZAR CANTIDAD -->
                <form method="post" action="<c:url value='/carrito'/>"
                      style="display:inline-flex;gap:6px;align-items:center;">
                  <input type="hidden" name="action" value="update"/>
                  <input type="hidden" name="id" value="${item.id}"/>
                  <input type="number" name="qty" value="${item.qty}" min="1" step="1" style="width:72px;">
                  <button class="btn" type="submit">Actualizar</button>
                </form>
              </td>

              <td style="text-align:right;padding:8px;">S/ ${item.subtotal}</td>

              <td style="text-align:center;padding:8px;">
                <!-- QUITAR ITEM -->
                <form method="post" action="<c:url value='/carrito'/>" style="display:inline;">
                  <input type="hidden" name="action" value="remove"/>
                  <input type="hidden" name="id" value="${item.id}"/>
                  <button type="submit" class="btn" style="background:#e74c3c;color:#fff;">Quitar</button>
                </form>
              </td>
            </tr>
            <c:set var="total" value="${total + item.subtotal}" />
          </c:forEach>
        </tbody>

        <tfoot>
          <tr>
            <th colspan="3" style="text-align:right;padding:10px;border-top:1px solid #e6eef7;">Total</th>
            <th style="text-align:right;padding:10px;border-top:1px solid #e6eef7;">S/ ${total}</th>
            <th style="border-top:1px solid #e6eef7;"></th>
          </tr>
        </tfoot>
      </table>

      <!-- SELECCIÓN DE MÉTODO Y PAGO -->
      <h3 style="margin-top:18px;">Método de pago</h3>

      <!-- ESTE FORM postea a /carrito con action=checkout -->
      <form method="post" action="<c:url value='/carrito'/>" style="margin-top:8px;">
        <input type="hidden" name="action" value="checkout"/>

        <div style="display:flex;flex-wrap:wrap;gap:16px;margin:10px 0;">
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="card" checked> Tarjeta de crédito
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="debit"> Tarjeta de débito
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="yape"> Yape
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="plin"> Plin
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="cod"> Contraentrega
          </label>
        </div>

        <button type="submit" class="btn">Pagar</button>

        <c:if test="${checkedOut}">
          <div style="margin-top:12px;color:#2e7d32;">
            Pedido listo para pago con método: <strong>${sessionScope.paymentMethod}</strong>.
          </div>
        </c:if>
      </form>
    </c:otherwise>
  </c:choose>
</main>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>
