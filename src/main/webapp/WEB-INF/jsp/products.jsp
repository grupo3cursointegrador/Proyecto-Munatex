<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<main class="container">
  <h2>Productos</h2>

  <div class="products">
    <c:forEach var="p" items="${products}">
      <div class="product-card">
        <%-- Si ya tienes p.image usa tu campo. Si no, mapea por id como hicimos antes --%>
        <c:set var="imgFile" value="" />
        <c:choose>
          <c:when test="${p.id == 1}"><c:set var="imgFile" value="bomber.png"/></c:when>
          <c:when test="${p.id == 2}"><c:set var="imgFile" value="denim.png"/></c:when>
          <c:when test="${p.id == 3}"><c:set var="imgFile" value="floral.png"/></c:when>
          <c:when test="${p.id == 4}"><c:set var="imgFile" value="palazzo.png"/></c:when>
          <c:otherwise><c:set var="imgFile" value="bomber.png"/></c:otherwise>
        </c:choose>

        <img src="<c:url value='/assets/img/products/${imgFile}'/>" alt="${p.name}">
        <h3>${p.name}</h3>
        <p>S/ ${p.price}</p>

        <form method="post" action="<c:url value='/carrito'/>" class="inline-form">
          <input type="hidden" name="action" value="add"/>
          <input type="hidden" name="id" value="${p.id}"/>
          <input type="hidden" name="name" value="${p.name}"/>
          <input type="hidden" name="price" value="${p.price}"/>
          <input type="hidden" name="image" value="${imgFile}"/>

          <label style="display:flex;gap:8px;align-items:center;">
            Cant:
            <input type="number" name="qty" value="1" min="1" style="width:70px;">
          </label>

          <button type="submit" class="btn" style="margin-top:8px;">Agregar</button>
        </form>
      </div>
    </c:forEach>
  </div>
</main>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>
