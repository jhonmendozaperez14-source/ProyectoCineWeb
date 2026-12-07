<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Boletería - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/boleteria.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="boleteria-page">
    <div class="container boleteria-container">
      <h1>Boletería</h1>
      <p class="boleteria-sub">Selecciona sucursal, película, horario y cantidad.</p>

      <c:if test="${empty sessionScope.usuarioLogueado}">
        <div class="alert alert-warning">
          Para comprar entradas debes <a href="${pageContext.request.contextPath}/formulario" class="alert-link">iniciar sesión o registrarte</a>.
        </div>
      </c:if>

      <div class="boleteria-grid">
        <form class="boleteria-form" action="${pageContext.request.contextPath}/boleteria" method="post">
          <label for="sucursal">Sucursal</label>
          <select id="sucursal" name="sucursal">
            <c:forEach items="${sucursales}" var="s">
              <option value="${s.codigo}" ${s.codigo == selectedSucursal ? 'selected' : ''}>${s.nombre}</option>
            </c:forEach>
          </select>

          <label for="pelicula">Película</label>
          <select id="pelicula" name="pelicula">
            <c:forEach items="${peliculas}" var="p">
              <option value="${p.codigo}" data-img="${pageContext.request.contextPath}/${p.imagen}" ${p.codigo == selectedMovieId ? 'selected' : ''}>
                ${p.titulo} (S/ <fmt:formatNumber value="${p.precioBase}" minFractionDigits="2" maxFractionDigits="2"/>)
              </option>
            </c:forEach>
          </select>

          <label for="hora">Horario</label>
          <select id="hora" name="hora">
            <option value="12:00" ${selectedHora == '12:00' ? 'selected' : ''}>12:00</option>
            <option value="15:30" ${selectedHora == '15:30' ? 'selected' : ''}>15:30</option>
            <option value="18:45" ${selectedHora == '18:45' ? 'selected' : ''}>18:45</option>
            <option value="21:00" ${selectedHora == '21:00' ? 'selected' : ''}>21:00</option>
          </select>

          <label for="cantidad">Cantidad</label>
          <input id="cantidad" name="cantidad" type="number" min="1" value="${empty selectedCantidad ? 1 : selectedCantidad}">

          <div class="boleteria-actions">
            <button type="submit" class="comprar-btn">Comprar</button>
          </div>
        </form>

        <aside class="boleteria-summary">
          <div class="boleteria-summary-image">
            <c:forEach items="${peliculas}" var="p" varStatus="st">
              <c:if test="${p.codigo == selectedMovieId || (empty selectedMovieId && st.first)}">
                <img id="previewImg" src="${pageContext.request.contextPath}/${p.imagen}" alt="${p.titulo}">
              </c:if>
            </c:forEach>
          </div>
        </aside>
      </div>

      <c:if test="${not empty ticket}">
        <div class="ticket-modal" id="ticketModal">
          <div class="ticket-card">
            <div class="ticket-left">
              <img src="${pageContext.request.contextPath}/${ticket.imagen}" alt="${ticket.peliculaTitulo}">
            </div>
            <div class="ticket-right">
              <h2>Entrada</h2>
              <p class="ticket-id">#${ticket.codigoTicket} — ${ticket.usuarioNombre}</p>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Película</div><div class="ticket-detail-value"><strong>${ticket.peliculaTitulo}</strong></div></div>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Sucursal</div><div class="ticket-detail-value">${ticket.sucursalNombre}</div></div>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Horario</div><div class="ticket-detail-value">${ticket.horario}</div></div>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Cantidad</div><div class="ticket-detail-value">${ticket.cantidad}</div></div>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Precio unitario</div><div class="ticket-detail-value">S/ <fmt:formatNumber value="${ticket.precioUnitario}" minFractionDigits="2" maxFractionDigits="2"/></div></div>
              <div class="ticket-detail-row"><div class="ticket-detail-label">Total</div><div class="ticket-detail-value ticket-total">S/ <fmt:formatNumber value="${ticket.total}" minFractionDigits="2" maxFractionDigits="2"/></div></div>
              <div class="ticket-actions">
                <button type="button" onclick="document.getElementById('ticketModal').style.display='none'" class="ticket-close">Cerrar</button>
              </div>
            </div>
          </div>
        </div>
      </c:if>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />
  <script>
    const selPelicula = document.getElementById('pelicula');
    const previewImg = document.getElementById('previewImg');
    if (selPelicula && previewImg) {
      selPelicula.addEventListener('change', function () {
        const opt = selPelicula.options[selPelicula.selectedIndex];
        if (opt && opt.dataset.img) previewImg.src = opt.dataset.img;
      });
    }
  </script>
</body>
</html>
