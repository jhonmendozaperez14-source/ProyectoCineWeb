<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Películas - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/boton.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/peliculas.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <div class="peliculas-page">
    <main class="peliculas-main">
      <div class="container peliculas-container">
        <div class="peliculas-header-strip">
          <span class="peliculas-badge">PG</span>
          <span class="peliculas-punto">•</span>
          <span class="peliculas-texto">Aventura</span>
        </div>

        <div class="carousel-wrapper">
          <button class="carousel-arrow left" type="button" id="pelisPrev">‹</button>
          <div class="peliculas-grid" id="peliculasGrid">
            <c:forEach items="${peliculas}" var="p">
              <article class="pelicula-card">
                <a class="play-btn" href="${p.trailerUrl}" target="_blank" rel="noopener noreferrer">▶</a>
                <div class="card-icons">
                  <button type="button">☆</button>
                  <button type="button">♡</button>
                </div>
                <div class="pelicula-poster">
                  <img src="${pageContext.request.contextPath}/${p.imagen}" alt="${p.titulo}">
                </div>
                <div class="pelicula-meta">
                  <div class="pelicula-info">
                    <h3>${p.titulo}</h3>
                    <p><span class="meta-rating">${p.rating}</span><span class="meta-separator">•</span><span>${p.genero}</span></p>
                  </div>
                  <a class="pelicula-cta" href="${pageContext.request.contextPath}/boleteria?movieId=${p.codigo}">${p.textoBoton}</a>
                </div>
                <div class="card-bottom">
                  <div class="acciones-card">
                    <a href="${pageContext.request.contextPath}/boleteria?movieId=${p.codigo}" class="small-btn">Funciones</a>
                    <input type="text" class="buscador-funcion">
                  </div>
                </div>
              </article>
            </c:forEach>
          </div>
          <button class="carousel-arrow right" type="button" id="pelisNext">›</button>
        </div>
      </div>
    </main>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    const grid = document.getElementById('peliculasGrid');
    document.getElementById('pelisPrev')?.addEventListener('click', () => grid?.scrollBy({ left: -grid.clientWidth * 0.7, behavior: 'smooth' }));
    document.getElementById('pelisNext')?.addEventListener('click', () => grid?.scrollBy({ left: grid.clientWidth * 0.7, behavior: 'smooth' }));
  </script>
</body>
</html>
