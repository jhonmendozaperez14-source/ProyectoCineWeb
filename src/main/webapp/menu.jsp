<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Menú - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/menu.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="menu-page">
    <div class="container menu-container">
      <header class="menu-header">
        <h1>Menú</h1>
        <p class="menu-sub">Canchita, combos y lo clásico del cine — elige y disfruta</p>
      </header>

      <div class="menu-carousel-wrapper">
        <button class="menu-arrow left" id="menuPrev">‹</button>
        <div class="menu-carousel" id="menuCarousel">
          <c:forEach items="${menuItems}" var="item">
            <article class="menu-card">
              <div class="menu-image">
                <img src="${pageContext.request.contextPath}/${item.imagen}" alt="${item.titulo}">
              </div>
              <div class="menu-body">
                <h3>${item.titulo}</h3>
                <p class="menu-desc">${item.descripcion}</p>
                <div class="menu-footer">
                  <span class="menu-price">S/ <fmt:formatNumber value="${item.precio}" minFractionDigits="2" maxFractionDigits="2"/></span>
                  <button class="menu-btn" type="button" onclick="Swal.fire('Agregado', '${item.titulo}', 'success')">Agregar</button>
                </div>
              </div>
            </article>
          </c:forEach>
        </div>
        <button class="menu-arrow right" id="menuNext">›</button>
      </div>
    </div>
  </main>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    const el = document.getElementById('menuCarousel');
    document.getElementById('menuPrev')?.addEventListener('click', () => el?.scrollBy({ left: -el.clientWidth * 0.7, behavior: 'smooth' }));
    document.getElementById('menuNext')?.addEventListener('click', () => el?.scrollBy({ left: el.clientWidth * 0.7, behavior: 'smooth' }));
  </script>
</body>
</html>
