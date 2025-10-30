<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>
<c:set var="p" value="${product}"/>

<div class="product-detail">
  <img class="detail-image" src="${pageContext.request.contextPath}/${p.image}" alt="${p.name}">
  <div>
    <h2>${p.name}</h2>
    <p>${p.description}</p>
    <h3>S/ ${p.price}</h3>

    <form method="post" action="${pageContext.request.contextPath}/carrito">
      <input type="hidden" name="action" value="add"/>
      <input type="hidden" name="id" value="${p.id}"/>
      <input type="hidden" name="name" value="${p.name}"/>
      <input type="hidden" name="price" value="${p.price}"/>
      <input type="hidden" name="image" value="${p.image}"/>

      <div class="selectors">
        <label>Talla
          <select name="size">
            <c:forEach var="s" items="${p.sizes}">
              <option>${s}</option>
            </c:forEach>
          </select>
        </label>
        <label>Color
          <select name="color">
            <c:forEach var="c" items="${p.colors}">
              <option>${c}</option>
            </c:forEach>
          </select>
        </label>
        <label>Cant.
          <input type="number" name="qty" value="1" min="1"/>
        </label>
      </div>

      <button class="btn" type="submit">Agregar al carrito</button>
    </form>
  </div>
</div>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>
