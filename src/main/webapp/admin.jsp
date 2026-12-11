<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<c:if test="${empty sessionScope.usuarioLogueado || sessionScope.usuarioLogueado.rol == 'CLIENTE'}">
  <c:redirect url="/formulario" />
</c:if>
<c:set var="rol" value="${sessionScope.usuarioLogueado.rol}" />
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Panel Administrador - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
</head>
<body class="bg-dark text-white">
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="container my-4">
    <!-- TRABAJADORES (solo ADMIN) -->
    <c:if test="${rol == 'ADMIN'}">
      <div class="card shadow mb-4">
        <div class="card-header bg-success text-white"><h2 class="h5 mb-0">Trabajadores</h2></div>
        <div class="card-body text-dark">
          <form action="${pageContext.request.contextPath}/admin" method="post" enctype="multipart/form-data" class="d-flex gap-2 mb-3">
            <input type="hidden" name="accion" value="crear_trabajador">
            <input name="usuario" class="form-control" placeholder="Usuario (solo letras)" pattern="[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]+" required
                   oninput="this.value = this.value.replace(/[^a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]/g, '')">
            <input type="password" name="clave" class="form-control" placeholder="Clave (8 dígitos)" required
                   maxlength="8" minlength="8" inputmode="numeric" pattern="[0-9]{8}" autocomplete="new-password"
                   title="La clave debe tener exactamente 8 dígitos"
                   oninput="this.value = this.value.replace(/\D/g, '').slice(0, 8)">
            <select name="rol" class="form-select w-auto">
              <option>PROMOCIONES</option><option>PELICULAS</option><option>DULCERIA</option>
            </select>
            <button class="btn btn-success">Crear</button>
          </form>

          <c:forEach items="${usuarios}" var="u">
            <c:if test="${u.rol != 'ADMIN' && u.rol != 'CLIENTE'}">
              <div class="d-flex gap-2 mb-1 align-items-center">
              <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-2 flex-grow-1 align-items-center">
                <input type="hidden" name="accion" value="cambiar_rol">
                <input type="hidden" name="id" value="${u.id}">
                <span class="flex-grow-1">${u.usuario}</span>
                <select name="rol" class="form-select form-select-sm w-auto">
                  <c:forTokens items="PROMOCIONES,PELICULAS,DULCERIA" delims="," var="r">
                    <option ${u.rol == r ? 'selected' : ''}>${r}</option>
                  </c:forTokens>
                </select>
                <button class="btn btn-warning btn-sm">Asignar</button>
              </form>
              <form action="${pageContext.request.contextPath}/admin" method="post" class="form-eliminar">
                <input type="hidden" name="accion" value="eliminar_trabajador">
                <input type="hidden" name="id" value="${u.id}">
                <button type="submit" class="btn btn-danger btn-sm">Eliminar</button>
              </form>
              </div>
            </c:if>
          </c:forEach>
        </div>
      </div>
    </c:if>

    <!-- PELÍCULAS -->
    <c:if test="${rol == 'ADMIN' || rol == 'PELICULAS'}">
    <div class="card shadow mb-4">
      <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
        <h2 class="h5 mb-0">Gestión de Películas</h2>
        <span class="badge bg-dark">${rol}</span>
      </div>
      <div class="card-body text-dark">
        <form action="${pageContext.request.contextPath}/admin" method="post" enctype="multipart/form-data" class="row g-3 mb-4">
          <input type="hidden" name="accion" value="agregar_pelicula">
          <div class="col-md-2"><label class="form-label">Código</label><input type="text" name="codigo" class="form-control" required placeholder="p8"></div>
          <div class="col-md-4"><label class="form-label">Título</label><input type="text" name="titulo" class="form-control" required></div>
          <div class="col-md-2"><label class="form-label">Rating</label><input type="text" name="rating" class="form-control" required value="PG"></div>
          <div class="col-md-2"><label class="form-label">Género</label><input type="text" name="genero" class="form-control" required></div>
          <div class="col-md-2"><label class="form-label">Precio (S/)</label><input type="number" step="0.50" min="1" name="precioBase" class="form-control" required value="20.00"></div>
          <div class="col-md-4"><label class="form-label">Descripción</label><input type="text" name="descripcion" class="form-control" required></div>
          <div class="col-md-4"><label class="form-label">URL Tráiler</label><input type="url" name="trailerUrl" class="form-control" required value="https://www.youtube.com/watch?v=8un_UztYsw0"></div>
          <div class="col-md-4"><label class="form-label">Imagen (.jpg/.png)</label><input type="file" name="archivoImagen" class="form-control" accept="image/*"></div>
          <div class="col-12"><button type="submit" class="btn btn-success">Agregar Película</button></div>
        </form>

        <div class="table-responsive">
          <table class="table table-striped table-bordered align-middle">
            <thead class="table-dark">
              <tr><th>Poster</th><th>Código</th><th>Título</th><th>Género</th><th>Precio (S/)</th><th>Acción</th></tr>
            </thead>
            <tbody>
              <c:forEach items="${peliculas}" var="p">
                <tr>
                  <td><img src="${pageContext.request.contextPath}/${p.imagen}" width="48" height="64" style="object-fit:cover; border-radius:4px;"></td>
                  <td>${p.codigo}</td>
                  <td>${p.titulo}</td>
                  <td>${p.genero} (${p.rating})</td>
                  <td>
                    <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-2">
                      <input type="hidden" name="accion" value="actualizar_precio_peli">
                      <input type="hidden" name="id" value="${p.id}">
                      <input type="number" step="0.50" min="1" name="precio" value="${p.precioBase}" class="form-control form-control-sm" style="width:90px;">
                      <button type="submit" class="btn btn-warning btn-sm">Actualizar</button>
                    </form>
                  </td>
                  <td>
                    <form action="${pageContext.request.contextPath}/admin" method="post" class="form-eliminar">
                      <input type="hidden" name="accion" value="eliminar_pelicula">
                      <input type="hidden" name="id" value="${p.id}">
                      <button type="submit" class="btn btn-danger btn-sm">Eliminar</button>
                    </form>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </div>
    </div>
    </c:if>

    <!-- PROMOCIONES -->
    <c:if test="${rol == 'ADMIN' || rol == 'PROMOCIONES'}">
    <div class="card shadow mb-4">
      <div class="card-header bg-primary text-white"><h2 class="h5 mb-0">Gestión de Promociones</h2></div>
      <div class="card-body text-dark">
        <form action="${pageContext.request.contextPath}/admin" method="post" class="row g-2 mb-3">
          <input type="hidden" name="accion" value="agregar_promocion">
          <div class="col-md-3"><input type="text" name="titulo" class="form-control" placeholder="Título" required></div>
          <div class="col-md-3"><input type="text" name="descripcion" class="form-control" placeholder="Descripción" required></div>
          <div class="col-md-2">
            <select name="categoria" class="form-select">
              <option value="tickets">Entradas</option><option value="food">Alimentos</option><option value="rewards">Rewards</option><option value="family">Familia</option>
            </select>
          </div>
          <div class="col-md-2">
            <select name="ubicacion" class="form-select">
              <option value="all">Todos</option><option value="lima">Lima</option><option value="callao">Callao</option><option value="miraflores">Miraflores</option>
            </select>
          </div>
          <div class="col-md-2"><input type="text" name="descuento" class="form-control" placeholder="Descuento (2x1)" required></div>
          <div class="col-md-3"><input type="text" name="tipo" class="form-control" placeholder="Tipo (ENTRADAS)" required></div>
          <div class="col-md-3"><input type="text" name="vigencia" class="form-control" placeholder="Vigencia" required></div>
          <div class="col-md-3"><input type="text" name="audiencia" class="form-control" placeholder="Aplica en" required></div>
          <div class="col-md-3"><input type="text" name="codigo" class="form-control" placeholder="Código" required></div>
          <div class="col-12"><button type="submit" class="btn btn-success">Agregar Promoción</button></div>
        </form>

        <table class="table table-striped table-bordered align-middle">
          <thead class="table-dark"><tr><th>Título</th><th>Categoría</th><th>Descuento</th><th>Código</th><th>Acción</th></tr></thead>
          <tbody>
            <c:forEach items="${promociones}" var="pr">
              <tr>
                <td>${pr.titulo}</td><td>${pr.categoria}</td><td>${pr.descuento}</td><td><strong>${pr.codigo}</strong></td>
                <td>
                  <form action="${pageContext.request.contextPath}/admin" method="post" class="form-eliminar">
                    <input type="hidden" name="accion" value="eliminar_promocion">
                    <input type="hidden" name="id" value="${pr.id}">
                    <button type="submit" class="btn btn-danger btn-sm">Eliminar</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
    </c:if>

    <!-- MENÚ Y BOLETOS -->
    <div class="row g-4">
      <c:if test="${rol == 'ADMIN' || rol == 'DULCERIA'}">
      <div class="col-md-5">
        <div class="card shadow">
          <div class="card-header bg-dark text-white"><h2 class="h6 mb-0">Precios Dulcería</h2></div>
          <div class="card-body text-dark">
            <table class="table table-sm table-bordered align-middle">
              <thead><tr><th>Producto</th><th>Precio (S/)</th></tr></thead>
              <tbody>
                <c:forEach items="${menuItems}" var="m">
                  <tr>
                    <td>${m.titulo}</td>
                    <td>
                      <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-1">
                        <input type="hidden" name="accion" value="actualizar_precio_menu">
                        <input type="hidden" name="id" value="${m.id}">
                        <input type="number" step="0.50" min="1" name="precio" value="${m.precio}" class="form-control form-control-sm" style="width:80px;">
                        <button type="submit" class="btn btn-warning btn-sm">OK</button>
                      </form>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </div>
      </c:if>

      <c:if test="${rol == 'ADMIN'}">
      <div class="col-md-7">
        <div class="card shadow">
          <div class="card-header bg-dark text-white"><h2 class="h6 mb-0">Entradas Vendidas</h2></div>
          <div class="card-body text-dark table-responsive">
            <table class="table table-sm table-bordered align-middle">
              <thead><tr><th>Ticket</th><th>Usuario</th><th>Película</th><th>Cant.</th><th>Total</th></tr></thead>
              <tbody>
                <c:forEach items="${boletos}" var="b">
                  <tr>
                    <td>#${b.codigoTicket}</td><td>${b.usuarioNombre}</td><td>${b.peliculaTitulo}</td>
                    <td>${b.cantidad}</td><td>S/ <fmt:formatNumber value="${b.total}" minFractionDigits="2" maxFractionDigits="2"/></td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </div>
      </c:if>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />
  <script>
    document.querySelectorAll("form.form-eliminar").forEach(form => {
      form.addEventListener("submit", function (e) {
        e.preventDefault();
        Swal.fire({
          title: "¿Seguro de eliminar?",
          icon: "warning",
          showCancelButton: true,
          confirmButtonText: "Aceptar",
          cancelButtonText: "Cancelar"
        }).then((r) => { if (r.isConfirmed) form.submit(); });
      });
    });
  </script>
</body>
</html>
