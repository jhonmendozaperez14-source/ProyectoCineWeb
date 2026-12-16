<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dulcería - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Footer.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/menu.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <section class="dulceria-hero">
    <div class="container dulceria-hero-inner">
      <div>
        <span class="dulceria-kicker">DULCERÍA LUXURY CINEMAS</span>
        <h1>Combos, Canchita y Snacks</h1>
        <p>Arma tu pedido antes de entrar a sala y recógelo directo en confitería.</p>
      </div>
      <div class="dulceria-resumen-pill">
        <span>En tu carrito:</span>
        <strong id="pillCantidad">0 productos</strong>
      </div>
    </div>
  </section>

  <main class="menu-page">
    <div class="container">
      <c:if test="${not empty pedidoDulceria}">
        <c:set var="datosPedido" value="${fn:split(pedidoDulceria, '|')}" />
        <div class="alert alert-success shadow-sm d-flex justify-content-between align-items-center flex-wrap gap-2 mb-4">
          <div>
            <strong>¡Pedido confirmado!</strong> Código de recojo: <span class="badge bg-dark">${datosPedido[0]}</span>
            — Cliente: <strong>${datosPedido[1]}</strong> (${datosPedido[2]} ítems) — Total pagado: <strong>S/ ${datosPedido[3]}</strong>
          </div>
          <span class="small text-muted">Presenta tu código en barra de dulcería</span>
        </div>
      </c:if>

      <div class="row g-4 align-items-start">
        <div class="col-lg-8">
          <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-3">
            <c:forEach items="${menuItems}" var="item">
              <div class="col">
                <article class="menu-card h-100">
                  <div class="menu-image">
                    <img src="${pageContext.request.contextPath}/${item.imagen}" alt="${item.titulo}">
                    <span class="menu-badge-precio">
                      S/ <fmt:formatNumber value="${item.precio}" minFractionDigits="2" maxFractionDigits="2"/>
                    </span>
                  </div>
                  <div class="menu-body">
                    <h3>${item.titulo}</h3>
                    <p class="menu-desc">${item.descripcion}</p>
                    <button type="button"
                            class="menu-btn w-100 btn-agregar-carrito"
                            data-id="${item.id}"
                            data-titulo="${fn:escapeXml(item.titulo)}"
                            data-precio="${item.precio}"
                            data-imagen="${fn:escapeXml(item.imagen)}">
                      + Agregar al carrito
                    </button>
                  </div>
                </article>
              </div>
            </c:forEach>
          </div>
        </div>

        <aside class="col-lg-4">
          <div class="carrito-panel shadow-sm">
            <div class="carrito-header">
              <div>
                <h2 class="h5 mb-0">Tu Carrito</h2>
                <small class="text-white-50">Dulcería en línea</small>
              </div>
              <button type="button" id="btnVaciarCarrito" class="btn btn-outline-light btn-sm d-none">Vaciar</button>
            </div>

            <div class="carrito-body" id="carritoBody"></div>
          </div>
        </aside>
      </div>
    </div>
  </main>

  <form id="formConfirmarPedido" action="${pageContext.request.contextPath}/menu" method="post" class="d-none"></form>

  <%@ include file="/compartido/footer.html" %>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />

  <script>
    (function () {
      const STORAGE_KEY = 'carritoDulceria';
      const CONTEXT_PATH = '${pageContext.request.contextPath}';
      const ESTA_LOGUEADO = ${not empty sessionScope.usuarioLogueado};
      const PEDIDO_CONFIRMADO = ${not empty pedidoDulceria};

      if (PEDIDO_CONFIRMADO) {
        localStorage.removeItem(STORAGE_KEY);
      }

      function leerCarrito() {
        try {
          return JSON.parse(localStorage.getItem(STORAGE_KEY)) || [];
        } catch (e) {
          return [];
        }
      }

      function guardarCarrito(carrito) {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(carrito));
        renderCarrito();
      }

      function renderCarrito() {
        const carrito = leerCarrito();
        const body = document.getElementById('carritoBody');
        const btnVaciar = document.getElementById('btnVaciarCarrito');
        const pill = document.getElementById('pillCantidad');

        let cantidadTotal = 0;
        let total = 0;
        carrito.forEach(ci => {
          cantidadTotal += ci.cantidad;
          total += ci.precio * ci.cantidad;
        });

        pill.textContent = cantidadTotal + (cantidadTotal === 1 ? ' producto' : ' productos');

        if (carrito.length === 0) {
          btnVaciar.classList.add('d-none');
          body.innerHTML =
            '<div class="carrito-vacio">' +
              '<p class="mb-1 fw-semibold">Tu carrito está vacío</p>' +
              '<small class="text-muted">Agrega canchita, hot dogs o bebidas desde el catálogo.</small>' +
            '</div>';
          return;
        }

        btnVaciar.classList.remove('d-none');

        let html = '<div class="carrito-lista">';
        carrito.forEach(ci => {
          const subtotal = (ci.precio * ci.cantidad).toFixed(2);
          html +=
            '<div class="carrito-item">' +
              '<img src="' + CONTEXT_PATH + '/' + ci.imagen + '" alt="" class="carrito-thumb">' +
              '<div class="carrito-info">' +
                '<div class="carrito-nombre">' + ci.titulo + '</div>' +
                '<div class="carrito-precio-unit">S/ ' + ci.precio.toFixed(2) + ' c/u</div>' +
                '<div class="carrito-controles">' +
                  '<button type="button" class="btn-qty" data-op="restar" data-id="' + ci.id + '">−</button>' +
                  '<span class="qty-valor">' + ci.cantidad + '</span>' +
                  '<button type="button" class="btn-qty" data-op="sumar" data-id="' + ci.id + '">+</button>' +
                '</div>' +
              '</div>' +
              '<div class="carrito-derecha">' +
                '<button type="button" class="btn-quitar" data-op="eliminar" data-id="' + ci.id + '" title="Eliminar">×</button>' +
                '<div class="carrito-subtotal">S/ ' + subtotal + '</div>' +
              '</div>' +
            '</div>';
        });
        html += '</div>';

        html +=
          '<div class="carrito-resumen">' +
            '<div class="d-flex justify-content-between align-items-center mb-2">' +
              '<span class="text-muted">Productos (' + cantidadTotal + ')</span>' +
              '<span>S/ ' + total.toFixed(2) + '</span>' +
            '</div>' +
            '<div class="d-flex justify-content-between align-items-center fs-5 fw-bold border-top pt-2 mb-3">' +
              '<span>Total</span>' +
              '<span class="text-danger">S/ ' + total.toFixed(2) + '</span>' +
            '</div>' +
            (!ESTA_LOGUEADO ? '<div class="alert alert-warning py-2 px-3 small mb-3">Debes iniciar sesión para confirmar tu compra.</div>' : '') +
            '<button type="button" id="btnConfirmarPedido" class="btn-confirmar-dulceria w-100">' +
              (ESTA_LOGUEADO ? 'Confirmar Pedido' : 'Iniciar sesión y Confirmar') +
            '</button>' +
          '</div>';

        body.innerHTML = html;

        body.querySelectorAll('[data-op]').forEach(btn => {
          btn.addEventListener('click', function () {
            const id = Number(this.dataset.id);
            const op = this.dataset.op;
            let lista = leerCarrito();
            if (op === 'sumar') {
              lista = lista.map(x => x.id === id ? { ...x, cantidad: x.cantidad + 1 } : x);
            } else if (op === 'restar') {
              lista = lista.map(x => x.id === id ? { ...x, cantidad: x.cantidad - 1 } : x).filter(x => x.cantidad > 0);
            } else if (op === 'eliminar') {
              lista = lista.filter(x => x.id !== id);
            }
            guardarCarrito(lista);
          });
        });

        document.getElementById('btnConfirmarPedido')?.addEventListener('click', function () {
          const form = document.getElementById('formConfirmarPedido');
          form.innerHTML = '';
          leerCarrito().forEach(ci => {
            const inId = document.createElement('input');
            inId.type = 'hidden';
            inId.name = 'itemId';
            inId.value = ci.id;
            const inCant = document.createElement('input');
            inCant.type = 'hidden';
            inCant.name = 'itemCantidad';
            inCant.value = ci.cantidad;
            form.appendChild(inId);
            form.appendChild(inCant);
          });
          form.submit();
        });
      }

      document.querySelectorAll('.btn-agregar-carrito').forEach(btn => {
        btn.addEventListener('click', function () {
          const id = Number(this.dataset.id);
          const titulo = this.dataset.titulo;
          const precio = Number(this.dataset.precio);
          const imagen = this.dataset.imagen;

          const carrito = leerCarrito();
          const existe = carrito.find(x => x.id === id);
          if (existe) {
            existe.cantidad += 1;
          } else {
            carrito.push({ id, titulo, precio, imagen, cantidad: 1 });
          }
          guardarCarrito(carrito);
        });
      });

      document.getElementById('btnVaciarCarrito')?.addEventListener('click', function () {
        guardarCarrito([]);
      });

      renderCarrito();
    })();
  </script>
</body>
</html>