<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
    <!-- PELÍCULAS -->
    <div class="card shadow mb-4">
      <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
        <h2 class="h5 mb-0">Gestión de Películas</h2>
        <span class="badge bg-dark">ADMIN</span>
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

