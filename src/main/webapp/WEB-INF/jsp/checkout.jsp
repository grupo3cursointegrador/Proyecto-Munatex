<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<main class="container">
  <h1>Pago</h1>

  <c:set var="cart" value="${sessionScope.cart}" />
  <c:if test="${empty cart}">
    <p>Tu carrito está vacío. <a href="<c:url value='/productos'/>">Ver productos</a></p>
  </c:if>

  <c:if test="${not empty cart}">
    <!-- Resumen del pedido -->
    <section style="margin:14px 0 18px">
      <h3>Resumen</h3>
      <table style="width:100%;border-collapse:collapse;margin-top:8px;">
        <thead>
          <tr>
            <th style="text-align:left;padding:6px;border-bottom:1px solid #e6eef7;">Producto</th>
            <th style="text-align:right;padding:6px;border-bottom:1px solid #e6eef7;">P.U.</th>
            <th style="text-align:center;padding:6px;border-bottom:1px solid #e6eef7;">Cant.</th>
            <th style="text-align:right;padding:6px;border-bottom:1px solid #e6eef7;">Subtotal</th>
          </tr>
        </thead>
        <tbody>
          <c:set var="total" value="0" />
          <c:forEach var="item" items="${cart.values()}">
            <tr>
              <td style="padding:6px;">${item.name}</td>
              <td style="text-align:right;padding:6px;">S/ ${item.price}</td>
              <td style="text-align:center;padding:6px;">${item.qty}</td>
              <td style="text-align:right;padding:6px;">S/ ${item.subtotal}</td>
            </tr>
            <c:set var="total" value="${total + item.subtotal}" />
          </c:forEach>
        </tbody>
        <tfoot>
          <tr>
            <th colspan="3" style="text-align:right;padding:8px;border-top:1px solid #e6eef7;">Total</th>
            <th style="text-align:right;padding:8px;border-top:1px solid #e6eef7;">S/ ${total}</th>
          </tr>
        </tfoot>
      </table>
    </section>

    <!-- Método de pago elegido -->
    <c:set var="pay" value="${sessionScope.paymentMethod}" />
    <c:choose>
      <c:when test="${empty pay}"><c:set var="pay" value="card"/></c:when>
    </c:choose>

    <h3>Método: 
      <c:choose>
        <c:when test="${pay=='card'}">Tarjeta de crédito</c:when>
        <c:when test="${pay=='debit'}">Tarjeta de débito</c:when>
        <c:when test="${pay=='yape'}">Yape</c:when>
        <c:when test="${pay=='plin'}">Plin</c:when>
        <c:when test="${pay=='cod'}">Contraentrega</c:when>
      </c:choose>
    </h3>

    <!-- Formulario de pago -->
    <c:if test="${not empty error}">
      <div style="margin:10px 0;color:#b00020;">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/checkout'/>" style="margin-top:10px;">
      <c:choose>
        <c:when test="${pay=='card' || pay=='debit'}">
          <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;max-width:520px;">
            <label>Nombre en la tarjeta
              <input type="text" name="holder" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
            </label>
            <label>Número de tarjeta
              <input type="text" name="number" inputmode="numeric" placeholder="4111 1111 1111 1111" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
            </label>
            <label>Vencimiento (MM/AA)
              <input type="text" name="expiry" placeholder="12/28" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
            </label>
            <label>CVV
              <input type="password" name="cvv" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
            </label>
          </div>
        </c:when>

        <c:when test="${pay=='yape' || pay=='plin'}">
          <p>Transfiere al número: <strong>999 999 999</strong> y coloca la <strong>referencia</strong> abajo para confirmar.</p>
          <label>Referencia/ID transferencia
            <input type="text" name="transfer_ref" required style="width:320px;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
          </label>
        </c:when>

        <c:when test="${pay=='cod'}">
          <p>Pago contraentrega. El repartidor llevará POS o efectivo.</p>
        </c:when>
      </c:choose>

      <div style="margin-top:14px;">
        <button type="submit" class="btn">Confirmar pago</button>
        <a class="btn" href="<c:url value='/carrito'/>" style="margin-left:10px;background:#6b7a90;color:#fff;">Volver al carrito</a>
      </div>
    </form>
  </c:if>
</main>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>
