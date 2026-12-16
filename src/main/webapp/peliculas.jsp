<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Cartelera - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Footer.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/peliculas.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <section class="cartelera-hero">
    <div class="container cartelera-hero-inner">
      <div>
        <span class="cartelera-kicker">CARTELERA LUXURY CINEMAS</span>
        <h1>Películas en Estreno</h1>
        <p>Elige tu película favorita, revisa la sinopsis o mira el tráiler antes de comprar.</p>
      </div>
      <div class="cartelera-filtros">
        <input type="text" id="filtroTitulo" class="form-control form-control-sm cartelera-input" placeholder="Buscar película...">
        <select id="filtroGenero" class="form-select form-select-sm cartelera-select">
          <option value="all">Todos los géneros</option>
        </select>
        <select id="filtroRating" class="form-select form-select-sm cartelera-select">
          <option value="all">Todas las edades</option>
        </select>
      </div>
    </div>
  </section>

  <main class="peliculas-page">
    <div class="container">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <span class="text-muted small" id="contadorPeliculas">Mostrando todas las películas</span>
      </div>

      <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4" id="carteleraGrid">
        <c:forEach items="${peliculas}" var="p">
          <div class="col cartelera-col"
               data-titulo="${fn:toLowerCase(fn:escapeXml(p.titulo))}"
               data-genero="${fn:escapeXml(p.genero)}"
               data-rating="${fn:escapeXml(p.rating)}">
            <article class="cine-card h-100">
              <div class="cine-poster">
                <img src="${pageContext.request.contextPath}/${p.imagen}" alt="${p.titulo}">
                <span class="cine-badge-rating">${p.rating}</span>
                <span class="cine-badge-precio">
                  S/ <fmt:formatNumber value="${p.precioBase}" minFractionDigits="2" maxFractionDigits="2"/>
                </span>
                <div class="cine-overlay">
                  <p class="cine-sinopsis">${p.descripcion}</p>
                  <div class="cine-overlay-btns">
                    <a href="${p.trailerUrl}" target="_blank" rel="noopener noreferrer" class="btn-trailer">
                      ▶ Ver Tráiler
                    </a>
                  </div>
                </div>
              </div>

              <div class="cine-card-body">
                <span class="cine-genero">${p.genero}</span>
                <h2 class="cine-titulo">${p.titulo}</h2>
                <div class="cine-acciones mt-auto">
                  <a href="${pageContext.request.contextPath}/boleteria?movieId=${p.codigo}" class="btn-comprar-cine">
                    Comprar Entradas
                  </a>
                  <button type="button"
                          class="btn-detalle-cine"
                          data-titulo="${fn:escapeXml(p.titulo)}"
                          data-genero="${fn:escapeXml(p.genero)}"
                          data-rating="${fn:escapeXml(p.rating)}"
                          data-descripcion="${fn:escapeXml(p.descripcion)}"
                          data-precio="<fmt:formatNumber value='${p.precioBase}' minFractionDigits='2' maxFractionDigits='2'/>"
                          data-imagen="${pageContext.request.contextPath}/${p.imagen}"
                          data-trailer="${fn:escapeXml(p.trailerUrl)}"
                          data-codigo="${fn:escapeXml(p.codigo)}">
                    + Info
                  </button>
                </div>
              </div>
            </article>
          </div>
        </c:forEach>
      </div>

      <div id="sinResultados" class="text-center py-5 d-none">
        <p class="h5 text-muted">No se encontraron películas con ese filtro.</p>
      </div>
    </div>
  </main>

  <div class="modal fade" id="modalPelicula" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
      <div class="modal-content bg-dark text-white border-secondary">
        <div class="modal-header border-secondary">
          <h5 class="modal-title fw-bold" id="modalTitulo"></h5>
          <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Cerrar"></button>
        </div>
        <div class="modal-body">
          <div class="row g-3 align-items-center">
            <div class="col-md-5 text-center">
              <img id="modalImg" src="" alt="" class="img-fluid rounded shadow" style="max-height:340px; object-fit:cover;">
            </div>
            <div class="col-md-7">
              <div class="d-flex gap-2 mb-2">
                <span class="badge bg-danger" id="modalRating"></span>
                <span class="badge bg-secondary" id="modalGenero"></span>
                <span class="badge bg-warning text-dark" id="modalPrecio"></span>
              </div>
              <p class="text-light mb-4" id="modalDesc" style="line-height:1.6;"></p>
              <div class="d-flex gap-2 flex-wrap">
                <a id="modalComprar" href="#" class="btn btn-danger fw-bold">Comprar Entradas</a>
                <a id="modalTrailer" href="#" target="_blank" rel="noopener noreferrer" class="btn btn-outline-light">▶ Ver Tráiler en YouTube</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <%@ include file="/compartido/footer.html" %>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />

  <script>
    (function () {
      const cols = Array.from(document.querySelectorAll('.cartelera-col'));
      const selGenero = document.getElementById('filtroGenero');
      const selRating = document.getElementById('filtroRating');
      const inpTitulo = document.getElementById('filtroTitulo');
      const contador = document.getElementById('contadorPeliculas');
      const sinResultados = document.getElementById('sinResultados');

      function claveSinTilde(texto) {
        return (texto || '').normalize('NFD').replace(/[\u0300-\u036f]/g, '').trim().toLowerCase();
      }

      const generosConTilde = {
        accion: 'Acción',
        animacion: 'Animación',
        ficcion: 'Ficción',
        cienciaficcion: 'Ciencia Ficción',
        excitacion: 'Excitación',
        fantasia: 'Fantasía'
      };

      const mapaGeneros = new Map();
      const ratings = new Set();

      cols.forEach(c => {
        const gRaw = (c.dataset.genero || '').trim();
        if (gRaw) {
          const clave = claveSinTilde(gRaw);
          const etiqueta = generosConTilde[clave] || gRaw;
          if (!mapaGeneros.has(clave) || /[áéíóúÁÉÍÓÚñÑ]/.test(gRaw)) {
            mapaGeneros.set(clave, etiqueta);
          }
          c.dataset.generoClave = clave;
          const badgeGenero = c.querySelector('.cine-genero');
          if (badgeGenero) badgeGenero.textContent = mapaGeneros.get(clave);
        }
        if (c.dataset.rating) ratings.add(c.dataset.rating);
      });

      Array.from(mapaGeneros.entries())
        .sort((a, b) => a[1].localeCompare(b[1], 'es'))
        .forEach(([clave, etiqueta]) => {
          const opt = document.createElement('option');
          opt.value = clave;
          opt.textContent = etiqueta;
          selGenero.appendChild(opt);
        });

      Array.from(ratings).sort().forEach(r => {
        const opt = document.createElement('option');
        opt.value = r;
        opt.textContent = r;
        selRating.appendChild(opt);
      });

      function filtrar() {
        const q = claveSinTilde(inpTitulo.value);
        const g = selGenero.value;
        const r = selRating.value;
        let visibles = 0;

        cols.forEach(c => {
          const okTitulo = !q || claveSinTilde(c.dataset.titulo).includes(q);
          const okGenero = g === 'all' || c.dataset.generoClave === g;
          const okRating = r === 'all' || c.dataset.rating === r;
          const mostrar = okTitulo && okGenero && okRating;
          c.classList.toggle('d-none', !mostrar);
          if (mostrar) visibles++;
        });

        contador.textContent = 'Mostrando ' + visibles + (visibles === 1 ? ' película' : ' películas');
        sinResultados.classList.toggle('d-none', visibles > 0);
      }

      inpTitulo.addEventListener('input', filtrar);
      selGenero.addEventListener('change', filtrar);
      selRating.addEventListener('change', filtrar);
      filtrar();

      const modalEl = document.getElementById('modalPelicula');
      const modal = new bootstrap.Modal(modalEl);
      document.querySelectorAll('.btn-detalle-cine').forEach(btn => {
        btn.addEventListener('click', function () {
          const clave = claveSinTilde(this.dataset.genero);
          document.getElementById('modalTitulo').textContent = this.dataset.titulo;
          document.getElementById('modalRating').textContent = this.dataset.rating;
          document.getElementById('modalGenero').textContent = mapaGeneros.get(clave) || this.dataset.genero;
          document.getElementById('modalPrecio').textContent = 'Desde S/ ' + this.dataset.precio;
          document.getElementById('modalDesc').textContent = this.dataset.descripcion;
          document.getElementById('modalImg').src = this.dataset.imagen;
          document.getElementById('modalTrailer').href = this.dataset.trailer;
          document.getElementById('modalComprar').href = '${pageContext.request.contextPath}/boleteria?movieId=' + this.dataset.codigo;
          modal.show();
        });
      });
    })();
  </script>
</body>
</html>