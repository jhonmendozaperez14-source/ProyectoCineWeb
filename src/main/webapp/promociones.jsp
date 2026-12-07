<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Promociones - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Promociones.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="site-main promo-page">
    <section class="hero">
      <div class="hero-content">
        <span class="tag">PROMOCIONES</span>
        <h1>Disfruta más cine<br>por menos</h1>
        <p>Descubre nuestras promociones especiales, descuentos y beneficios exclusivos.</p>
        <button class="primary-btn" type="button" onclick="document.getElementById('promotions').scrollIntoView({behavior:'smooth'})">Ver promociones</button>
      </div>
    </section>

    <section class="filters">
      <h2>Encuentra tu promoción</h2>
      <form class="filter-container" method="get" action="${pageContext.request.contextPath}/promociones">
        <select id="categoryFilter" name="category" onchange="this.form.submit()">
          <option value="all" ${selectedCategory == 'all' ? 'selected' : ''}>Todas las promociones</option>
          <option value="tickets" ${selectedCategory == 'tickets' ? 'selected' : ''}>Entradas</option>
          <option value="food" ${selectedCategory == 'food' ? 'selected' : ''}>Alimentos</option>
          <option value="rewards" ${selectedCategory == 'rewards' ? 'selected' : ''}>Rewards</option>
          <option value="family" ${selectedCategory == 'family' ? 'selected' : ''}>Familia</option>
        </select>

        <select id="locationFilter" name="location" onchange="this.form.submit()">
          <option value="all" ${selectedLocation == 'all' ? 'selected' : ''}>Todos los cines</option>
          <option value="lima" ${selectedLocation == 'lima' ? 'selected' : ''}>CineMas Lima</option>
          <option value="callao" ${selectedLocation == 'callao' ? 'selected' : ''}>CineMas Callao</option>
          <option value="miraflores" ${selectedLocation == 'miraflores' ? 'selected' : ''}>CineMas Miraflores</option>
        </select>
      </form>
    </section>

    <section id="promotions" class="promotions-section">
      <div class="section-title">
        <div>
          <span>OFERTAS DESTACADAS</span>
          <h2>Promociones actuales <small>${promociones.size()} disponibles</small></h2>
        </div>
      </div>

      <div class="promotion-grid">
        <c:choose>
          <c:when test="${not empty promociones}">
            <c:forEach items="${promociones}" var="p">
              <article class="promotion-card">
                <div class="promotion-image" style="background: ${p.gradiente}">
                  <span class="promotion-icon">${p.icono}</span>
                  <span class="discount">${p.descuento}</span>
                  <span class="limited-badge">OFERTA LIMITADA</span>
                </div>
                <div class="promotion-content">
                  <span class="promotion-type">${p.tipo}</span>
                  <h3>${p.titulo}</h3>
                  <p>${p.descripcion}</p>
                  <div class="promotion-meta">
                    <span><strong>Vigencia</strong>${p.vigencia}</span>
                    <span><strong>Aplica en</strong>${p.audiencia}</span>
                  </div>
                  <div class="promo-code"><span>CÓDIGO</span><strong>${p.codigo}</strong></div>
                  <button class="details-btn" type="button" onclick="Swal.fire('${p.titulo}', '${p.descripcion}', 'info')">
                    Ver detalles →
                  </button>
                </div>
              </article>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <div class="empty-state">
              <span class="empty-icon">⌕</span>
              <h3>No encontramos promociones</h3>
              <p>Prueba con otra categoría o ubicación.</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </section>

    <section class="rewards">
      <div class="rewards-content">
        <span>ÚNETE A NUESTRO PROGRAMA</span>
        <h2>Cada visita puede darte una recompensa</h2>
        <p>Regístrate gratis, acumula puntos y disfruta beneficios exclusivos.</p>
        <a class="primary-btn" href="${pageContext.request.contextPath}/formulario">Crear cuenta</a>
      </div>
      <div class="rewards-card">
        <div class="star">★</div>
        <h3>CineMas Rewards</h3>
        <p>Puntos por tus compras</p>
        <strong>+ BENEFICIOS</strong>
      </div>
    </section>
  </main>

  <%@ include file="/compartido/footer.html" %>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
