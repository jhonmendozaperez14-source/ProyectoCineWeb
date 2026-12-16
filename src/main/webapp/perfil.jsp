<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<c:if test="${empty sessionScope.usuarioLogueado}">
	<c:redirect url="/formulario" />
</c:if>
<c:set var="u" value="${sessionScope.usuarioLogueado}" />
<c:set var="rol" value="${u.rol}" />
<!DOCTYPE html>
<html lang="es-PE">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mi Perfil - Luxury Cinemas</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/index.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/cabecera.css">
<style>
  .perfil-bg {
    background: radial-gradient(circle at top left, #2d0a31 0%, #0b1633 48%, #07132a 100%);
    min-height: 82vh;
  }

  .perfil-card {
    background: linear-gradient(160deg, #131b3a 0%, #1c1033 100%);
    border: 2px solid rgba(255, 65, 108, 0.45);
    border-radius: 20px;
    box-shadow: 0 18px 45px rgba(255, 46, 99, 0.22), 0 8px 24px rgba(0, 0, 0, 0.5);
    overflow: hidden;
  }

  .perfil-header {
    background: linear-gradient(135deg, #ff1744 0%, #ff5722 55%, #ffc107 100%);
    padding: 24px 24px 20px;
    position: relative;
  }

  .perfil-avatar {
    width: 64px;
    height: 64px;
    border-radius: 50%;
    background: linear-gradient(135deg, #07132a 0%, #241042 100%);
    border: 3px solid #ffd54f;
    color: #ffd54f;
    font-size: 1.65rem;
    font-weight: 800;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.35);
    flex-shrink: 0;
  }

  .perfil-body {
    padding: 24px;
    color: #f3f4f8;
  }

  .perfil-info-box {
    background: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(255, 255, 255, 0.12);
    border-radius: 14px;
    padding: 14px 16px;
  }

  .perfil-acceso-row {
    background: rgba(255, 255, 255, 0.05);
    border-radius: 10px;
    padding: 9px 12px;
    margin-bottom: 8px;
    border-left: 3px solid #ff4081;
  }

  .badge-vibrant-rol {
    background: linear-gradient(135deg, #00e5ff 0%, #2979ff 100%);
    color: #07132a;
    font-weight: 700;
  }

  .badge-vibrant-sub {
    background: linear-gradient(135deg, #ff4081 0%, #ff9100 100%);
    color: #fff;
    font-weight: 700;
  }

  .badge-permitido {
    background: linear-gradient(135deg, #00e676 0%, #00bfa5 100%);
    color: #05261a;
    font-weight: 700;
  }

  .badge-restringido {
    background: rgba(255, 255, 255, 0.16);
    color: #cfd8dc;
  }

  .btn-vibrant-primary {
    background: linear-gradient(135deg, #ff1744 0%, #ff6d00 100%);
    border: none;
    color: #fff;
    font-weight: 700;
    border-radius: 12px;
    padding: 10px 18px;
    box-shadow: 0 6px 20px rgba(255, 23, 68, 0.35);
    transition: transform 0.15s ease, box-shadow 0.15s ease;
  }

  .btn-vibrant-primary:hover {
    color: #fff;
    transform: translateY(-2px);
    box-shadow: 0 10px 24px rgba(255, 109, 0, 0.45);
  }

  .btn-vibrant-outline {
    border: 2px solid #00e5ff;
    color: #00e5ff;
    font-weight: 600;
    border-radius: 12px;
    padding: 9px 18px;
    background: transparent;
    transition: background 0.15s ease, color 0.15s ease;
  }

  .btn-vibrant-outline:hover {
    background: #00e5ff;
    color: #07132a;
  }

  /* Cuadrado de pedidos al costado */
  .pedido-square-card {
    background: linear-gradient(160deg, #131b3a 0%, #1c1033 100%);
    border: 2px solid rgba(0, 229, 255, 0.45);
    border-radius: 20px;
    box-shadow: 0 18px 45px rgba(0, 229, 255, 0.16), 0 8px 24px rgba(0, 0, 0, 0.5);
    overflow: hidden;
    display: flex;
    flex-direction: column;
  }

  .pedido-square-header {
    background: linear-gradient(135deg, #651fff 0%, #00b0ff 100%);
    padding: 18px 24px;
    color: #fff;
  }

  .pedido-list-scroll {
    max-height: 460px;
    overflow-y: auto;
    padding-right: 4px;
  }

  .pedido-item-box {
    background: rgba(255, 255, 255, 0.06);
    border: 1px solid rgba(255, 213, 79, 0.35);
    border-radius: 16px;
    padding: 14px;
    transition: transform 0.15s ease, border-color 0.15s ease;
  }

  .pedido-item-box:hover {
    transform: translateY(-2px);
    border-color: #ffd54f;
  }

  .pedido-dulceria-box {
    background: rgba(255, 64, 129, 0.09);
    border: 1px solid rgba(255, 64, 129, 0.45);
    border-radius: 16px;
    padding: 14px;
  }

  .pedido-foto {
    width: 105px;
    height: 140px;
    object-fit: cover;
    border-radius: 12px;
    border: 2px solid #ffd54f;
    box-shadow: 0 6px 16px rgba(0, 0, 0, 0.45);
    flex-shrink: 0;
  }

  .dulceria-foto {
    width: 64px;
    height: 64px;
    object-fit: cover;
    border-radius: 10px;
    border: 2px solid #ff4081;
    flex-shrink: 0;
  }

  .codigo-pedido-pill {
    background: linear-gradient(135deg, #ffd54f 0%, #ff9100 100%);
    color: #1a1000;
    font-weight: 800;
    font-size: 0.85rem;
    padding: 5px 11px;
    border-radius: 8px;
    display: inline-block;
  }

  .codigo-pelicula-pill {
    background: linear-gradient(135deg, #00e5ff 0%, #1de9b6 100%);
    color: #042126;
    font-weight: 800;
    font-size: 0.85rem;
    padding: 5px 11px;
    border-radius: 8px;
    display: inline-block;
  }

  .codigo-dulceria-pill {
    background: linear-gradient(135deg, #ff4081 0%, #ff9100 100%);
    color: #fff;
    font-weight: 800;
    font-size: 0.85rem;
    padding: 5px 11px;
    border-radius: 8px;
    display: inline-block;
  }
</style>
</head>
<body class="bg-dark text-white">
	<%@ include file="/compartido/header.html"%>
	<jsp:include page="/compartido/navegacion.jsp" />

<main class="perfil-bg py-5 d-flex align-items-center">
  <div class="container">
    <div class="row g-4 justify-content-center align-items-stretch">
      <!-- Tarjeta principal de Perfil -->
      <div class="${rol == 'CLIENTE' ? 'col-12 col-lg-5' : 'col-12 d-flex justify-content-center'}">
        <div class="perfil-card w-100 h-100" style="${rol != 'CLIENTE' ? 'max-width: 440px;' : ''}">
          <div class="perfil-header d-flex align-items-center gap-3 text-white">
            <div class="perfil-avatar">
              ${fn:toUpperCase(fn:substring(u.usuario, 0, 1))}
            </div>
            <div>
              <span class="badge bg-dark bg-opacity-50 text-warning mb-1">LUXURY CINEMAS</span>
              <h2 class="h4 mb-0 fw-bold">Perfil de Cuenta</h2>
            </div>
          </div>

          <div class="perfil-body">
            <div class="perfil-info-box mb-3">
              <p class="mb-2">
                <span class="text-white-50 small d-block">Usuario</span>
                <strong class="fs-5 text-warning">${u.usuario}</strong>
              </p>
              <div class="d-flex align-items-center gap-2 flex-wrap">
                <span class="text-white-50 small">Rol:</span>
                <span class="badge rounded-pill badge-vibrant-rol px-3 py-1">${rol}</span>
                <c:choose>
                  <c:when test="${rol == 'ADMIN'}">
                    <span class="badge rounded-pill badge-vibrant-sub px-3 py-1">Admin General</span>
                  </c:when>
                  <c:when test="${rol == 'PELICULAS'}">
                    <span class="badge rounded-pill badge-vibrant-sub px-3 py-1">Gestor de Películas</span>
                  </c:when>
                  <c:when test="${rol == 'PROMOCIONES'}">
                    <span class="badge rounded-pill badge-vibrant-sub px-3 py-1">Gestor de Promociones</span>
                  </c:when>
                  <c:when test="${rol == 'DULCERIA'}">
                    <span class="badge rounded-pill badge-vibrant-sub px-3 py-1">Gestor de Dulcería</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge rounded-pill badge-vibrant-sub px-3 py-1">Cliente VIP</span>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>

            <c:choose>
              <c:when test="${rol != 'CLIENTE'}">
                <h3 class="h6 fw-bold text-info mb-3">Accesos del Panel Admin</h3>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small">
                  <span>Películas</span>
                  <span class="badge rounded-pill ${rol == 'ADMIN' || rol == 'PELICULAS' ? 'badge-permitido' : 'badge-restringido'}">
                    ${rol == 'ADMIN' || rol == 'PELICULAS' ? 'Permitido' : 'Sin acceso'}
                  </span>
                </div>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small">
                  <span>Promociones</span>
                  <span class="badge rounded-pill ${rol == 'ADMIN' || rol == 'PROMOCIONES' ? 'badge-permitido' : 'badge-restringido'}">
                    ${rol == 'ADMIN' || rol == 'PROMOCIONES' ? 'Permitido' : 'Sin acceso'}
                  </span>
                </div>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small">
                  <span>Menú / Dulcería</span>
                  <span class="badge rounded-pill ${rol == 'ADMIN' || rol == 'DULCERIA' ? 'badge-permitido' : 'badge-restringido'}">
                    ${rol == 'ADMIN' || rol == 'DULCERIA' ? 'Permitido' : 'Sin acceso'}
                  </span>
                </div>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small mb-4">
                  <span>Boletos / Entradas</span>
                  <span class="badge rounded-pill ${rol == 'ADMIN' ? 'badge-permitido' : 'badge-restringido'}">
                    ${rol == 'ADMIN' ? 'Permitido' : 'Sin acceso'}
                  </span>
                </div>

                <div class="d-grid gap-2">
                  <a href="${pageContext.request.contextPath}/admin" class="btn btn-vibrant-primary">
                    ${rol == 'ADMIN' ? 'Ir al Panel Admin' : 'Ir a Mi Panel'}
                  </a>
                  <a href="${pageContext.request.contextPath}/principal" class="btn btn-vibrant-outline">
                    Volver al Inicio
                  </a>
                </div>
              </c:when>
              <c:otherwise>
                <h3 class="h6 fw-bold text-info mb-3">Accesos de Cuenta</h3>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small">
                  <span>Compra de Boletos</span>
                  <span class="badge rounded-pill badge-permitido">Permitido</span>
                </div>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small">
                  <span>Promociones y Menú</span>
                  <span class="badge rounded-pill badge-permitido">Permitido</span>
                </div>
                <div class="perfil-acceso-row d-flex justify-content-between align-items-center small mb-4">
                  <span>Panel Administrativo</span>
                  <span class="badge rounded-pill badge-restringido">Solo personal</span>
                </div>

                <div class="d-grid gap-2">
                  <a href="${pageContext.request.contextPath}/boleteria" class="btn btn-vibrant-primary">
                    Ir a Boletería
                  </a>
                  <a href="${pageContext.request.contextPath}/principal" class="btn btn-vibrant-outline">
                    Volver al Inicio
                  </a>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
      </div>

      <!-- Cuadrado al costado para el cliente: Entradas + Comida de Menú/Dulcería -->
      <c:if test="${rol == 'CLIENTE'}">
        <div class="col-12 col-lg-7">
          <div class="pedido-square-card w-100 h-100">
            <div class="pedido-square-header d-flex justify-content-between align-items-center">
              <div>
                <span class="badge bg-warning text-dark fw-bold mb-1">MIS ENTRADAS Y DULCERÍA</span>
                <h3 class="h5 mb-0 fw-bold">Detalle de Pedidos</h3>
              </div>
              <span class="badge bg-dark bg-opacity-50 fs-6 px-3 py-2 rounded-pill" id="contadorPedidosBadge">
                ${(empty pedidos ? 0 : fn:length(pedidos)) + (empty sessionScope.pedidosDulceriaHistorial ? 0 : fn:length(sessionScope.pedidosDulceriaHistorial))} pedido(s)
              </span>
            </div>

            <div class="p-4 flex-grow-1 d-flex flex-column justify-content-center">
              <div class="pedido-list-scroll d-flex flex-column gap-3" id="contenedorPedidos">
                <!-- Entradas compradas en Boletería -->
                <c:forEach items="${pedidos}" var="p">
                  <div class="pedido-item-box d-flex flex-column flex-sm-row gap-3 align-items-center align-items-sm-start">
                    <img
                      src="${pageContext.request.contextPath}/${empty p.imagen ? 'imagenes/odicea.jpg' : p.imagen}"
                      alt="${p.peliculaTitulo}"
                      class="pedido-foto">

                    <div class="flex-grow-1 w-100 text-center text-sm-start">
                      <h4 class="h5 fw-bold text-white mb-2">${p.peliculaTitulo}</h4>

                      <div class="d-flex flex-wrap gap-2 justify-content-center justify-content-sm-start mb-3">
                        <span class="codigo-pedido-pill">
                          Código Pedido: ${p.codigoTicket}
                        </span>
                        <span class="codigo-pelicula-pill">
                          Código Película: ${p.peliculaCodigo}
                        </span>
                      </div>

                      <div class="row g-2 small text-white-50">
                        <div class="col-6">
                          <strong class="text-white d-block">Sucursal:</strong>
                          ${p.sucursalNombre}
                        </div>
                        <div class="col-6">
                          <strong class="text-white d-block">Horario:</strong>
                          ${p.horario}
                        </div>
                        <div class="col-6">
                          <strong class="text-white d-block">Entradas:</strong>
                          ${p.cantidad}
                        </div>
                        <div class="col-6">
                          <strong class="text-warning d-block">Total:</strong>
                          <span class="text-warning fw-bold">
                            S/ <fmt:formatNumber value="${p.total}" minFractionDigits="2" maxFractionDigits="2"/>
                          </span>
                        </div>
                      </div>
                    </div>
                  </div>
                </c:forEach>

                <!-- Pedidos confirmados de Dulcería / Menú -->
                <c:forEach items="${sessionScope.pedidosDulceriaHistorial}" var="pd">
                  <div class="pedido-dulceria-box">
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
                      <span class="codigo-dulceria-pill">
                        Dulcería — Código: ${pd.codigoPedido}
                      </span>
                      <span class="text-warning fw-bold">
                        Total: S/ <fmt:formatNumber value="${pd.total}" minFractionDigits="2" maxFractionDigits="2"/>
                      </span>
                    </div>
                    <div class="d-flex flex-column gap-2">
                      <c:forEach items="${pd.items}" var="ci">
                        <div class="d-flex align-items-center gap-3 bg-dark bg-opacity-50 rounded-3 p-2">
                          <img src="${pageContext.request.contextPath}/${ci.item.imagen}" alt="${ci.item.titulo}" class="dulceria-foto">
                          <div class="flex-grow-1">
                            <div class="fw-bold text-white">${ci.item.titulo}</div>
                            <div class="small text-white-50">Cantidad: ${ci.cantidad}</div>
                          </div>
                          <div class="text-warning fw-bold small">
                            S/ <fmt:formatNumber value="${ci.subtotal}" minFractionDigits="2" maxFractionDigits="2"/>
                          </div>
                        </div>
                      </c:forEach>
                    </div>
                  </div>
                </c:forEach>

                <!-- Comida seleccionada en el carrito de Menú (aún sin confirmar) -->
                <div id="dulceriaCarritoPerfil"></div>
              </div>

              <c:if test="${empty pedidos and empty sessionScope.pedidosDulceriaHistorial}">
                <div class="text-center py-4 px-3" id="estadoVacioPedidos">
                  <div class="mb-3" style="font-size: 3rem;">🎬</div>
                  <h4 class="h5 fw-bold text-warning mb-2">Aún no tienes pedidos</h4>
                  <p class="text-white-50 small mb-4">
                    Cuando compres entradas o selecciones comida en el menú, aquí aparecerá el detalle de tu pedido.
                  </p>
                  <a href="${pageContext.request.contextPath}/boleteria" class="btn btn-vibrant-primary">
                    Comprar Entradas Ahora
                  </a>
                </div>
              </c:if>
            </div>
          </div>
        </div>
      </c:if>
    </div>
  </div>
</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
	<jsp:include page="/compartido/alertas.jsp" />

  <c:if test="${rol == 'CLIENTE'}">
    <script>
      (function () {
        const CONTEXT_PATH = '${pageContext.request.contextPath}';
        const contenedor = document.getElementById('dulceriaCarritoPerfil');
        const estadoVacio = document.getElementById('estadoVacioPedidos');
        if (!contenedor) return;

        let carrito = [];
        try {
          carrito = JSON.parse(localStorage.getItem('carritoDulceria')) || [];
        } catch (e) {
          carrito = [];
        }

        if (carrito.length === 0) return;
        if (estadoVacio) estadoVacio.style.display = 'none';

        let total = 0;
        let itemsHtml = '';
        carrito.forEach(ci => {
          const subtotal = (ci.precio * ci.cantidad);
          total += subtotal;
          itemsHtml +=
            '<div class="d-flex align-items-center gap-3 bg-dark bg-opacity-50 rounded-3 p-2">' +
              '<img src="' + CONTEXT_PATH + '/' + ci.imagen + '" alt="' + ci.titulo + '" class="dulceria-foto">' +
              '<div class="flex-grow-1">' +
                '<div class="fw-bold text-white">' + ci.titulo + '</div>' +
                '<div class="small text-white-50">Cantidad: ' + ci.cantidad + '</div>' +
              '</div>' +
              '<div class="text-warning fw-bold small">S/ ' + subtotal.toFixed(2) + '</div>' +
            '</div>';
        });

        contenedor.innerHTML =
          '<div class="pedido-dulceria-box">' +
            '<div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">' +
              '<span class="codigo-dulceria-pill">Dulcería (Seleccionado en Menú)</span>' +
              '<span class="text-warning fw-bold">Total: S/ ' + total.toFixed(2) + '</span>' +
            '</div>' +
            '<div class="d-flex flex-column gap-2 mb-3">' + itemsHtml + '</div>' +
            '<a href="' + CONTEXT_PATH + '/menu" class="btn btn-sm btn-vibrant-outline w-100">Ir a Menú para confirmar pedido</a>' +
          '</div>';
      })();
    </script>
  </c:if>
</body>
</html>