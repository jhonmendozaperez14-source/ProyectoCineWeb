<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Luxury Cinemas - Principal</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/App.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/boton.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/banner.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/tarjetas.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/tarjeta.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Footer.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Principal.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <div class="site">
    <main class="site-main">
      <section class="banner carousel">
        <div class="carousel-inner">
          <c:forEach items="${peliculas}" var="s" end="2" varStatus="st">
            <div class="slide ${st.first ? 'active' : ''}"
                 style="--bg-image: url('${pageContext.request.contextPath}/${s.imagen}')">
              <div class="container banner-inner">
                <div class="banner-text">
                  <h1 class="banner-title">${s.titulo}</h1>
                  <p class="banner-sub">Compra tus boletos fácilmente y disfruta la experiencia</p>
                  <div class="banner-ctas">
                    <a class="boton boton-primario boton-banner-primario"
                       href="${pageContext.request.contextPath}/boleteria?movieId=${s.codigo}">Entradas</a>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>

          <button class="carousel-control prev" id="bannerPrev" aria-label="Anterior">‹</button>
          <button class="carousel-control next" id="bannerNext" aria-label="Siguiente">›</button>

          <div class="carousel-indicators">
            <c:forEach items="${peliculas}" var="s" end="2" varStatus="st">
              <button class="indicator ${st.first ? 'active' : ''}" data-slide="${st.index}"></button>
            </c:forEach>
          </div>
        </div>
      </section>

      <section class="section-pelicula container">
        <h2 class="section-title">Estrenos</h2>
        <c:if test="${empty peliculas}">
          <div class="alert alert-warning">
            No se encontraron películas en MySQL (revisa <strong>app.utils.Mysql</strong>).
          </div>
        </c:if>
        <div class="contenedor-tarjetas">
          <button class="flecha-tarjeta izquierda" id="cardsPrev" aria-label="Anterior">‹</button>
          <div class="fila-tarjetas" id="filaTarjetas">
            <c:forEach items="${peliculas}" var="p" end="5">
              <div class="item-tarjeta">
                <article class="tarjeta-pelicula">
                  <div class="poster-pelicula">
                    <img src="${pageContext.request.contextPath}/${p.imagen}" alt="${p.titulo}">
                    <div class="superposicion-pelicula">
                      <div class="titulo-superposicion">${p.titulo}</div>
                      <a href="${pageContext.request.contextPath}/boleteria?movieId=${p.codigo}" class="boton boton-primario">Ver funciones</a>
                    </div>
                  </div>
                  <div class="info-pelicula">
                    <h3 class="titulo-pelicula">${p.titulo}</h3>
                    <div class="acciones-pelicula">
                      <a href="${pageContext.request.contextPath}/boleteria?movieId=${p.codigo}" class="boton boton-primario boton-pequeno">Funciones</a>
                      <a href="${p.trailerUrl}" target="_blank" rel="noopener noreferrer" class="boton boton-borde boton-pequeno">Detalle</a>
                    </div>
                  </div>
                </article>
              </div>
            </c:forEach>
          </div>
          <button class="flecha-tarjeta derecha" id="cardsNext" aria-label="Siguiente">›</button>
        </div>
      </section>
    </main>

    <%@ include file="/compartido/footer.html" %>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />
  <script>
    (function () {
      const slides = document.querySelectorAll('.banner .slide');
      const indicators = document.querySelectorAll('.banner .indicator');
      let current = 0, timer = null;
      function showSlide(idx) {
        if (!slides.length) return;
        current = (idx + slides.length) % slides.length;
        slides.forEach((s, i) => s.classList.toggle('active', i === current));
        indicators.forEach((ind, i) => ind.classList.toggle('active', i === current));
      }
      function resetTimer() { clearInterval(timer); timer = setInterval(() => showSlide(current + 1), 3000); }
      document.getElementById('bannerPrev')?.addEventListener('click', () => { showSlide(current - 1); resetTimer(); });
      document.getElementById('bannerNext')?.addEventListener('click', () => { showSlide(current + 1); resetTimer(); });
      indicators.forEach(ind => ind.addEventListener('click', () => { showSlide(Number(ind.dataset.slide)); resetTimer(); }));
      resetTimer();
      const fila = document.getElementById('filaTarjetas');
      document.getElementById('cardsPrev')?.addEventListener('click', () => fila?.scrollBy({ left: -360, behavior: 'smooth' }));
      document.getElementById('cardsNext')?.addEventListener('click', () => fila?.scrollBy({ left: 360, behavior: 'smooth' }));
    })();
  </script>
</body>
</html>
