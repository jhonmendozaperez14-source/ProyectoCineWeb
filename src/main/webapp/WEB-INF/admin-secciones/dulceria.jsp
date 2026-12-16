<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<div class="card shadow mb-4">
  <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
    <h2 class="h5 mb-0">Gestión de Dulcería</h2>
    <span class="badge bg-danger">MENÚ</span>
  </div>
  <div class="card-body text-dark">
    <form action="${pageContext.request.contextPath}/admin" method="post" enctype="multipart/form-data" class="row g-3 mb-4">
      <input type="hidden" name="accion" value="agregar_menu">
      <div class="col-md-4">
        <label class="form-label">Nombre del producto</label>
        <input type="text" name="titulo" class="form-control" required placeholder="Ej. Combo Pareja">
      </div>
      <div class="col-md-2">
        <label class="form-label">Precio (S/)</label>
        <input type="number" step="0.50" min="1" name="precio" class="form-control" required value="18.00">
      </div>
      <div class="col-md-6">
        <label class="form-label">Descripción</label>
        <input type="text" name="descripcion" class="form-control" required placeholder="Ej. Canchita grande + 2 gaseosas">
      </div>
      <div class="col-md-6">
        <label class="form-label">Imagen existente</label>
        <select name="imagenSeleccionada" class="form-select">
          <option value="imagenes/canchita-bebida.jpg">Canchita + Bebida (canchita-bebida.jpg)</option>
          <option value="imagenes/pan-salchicha.jpg">Hot Dog (pan-salchicha.jpg)</option>
          <option value="imagenes/nachos-jalapeños.jpg">Nachos con queso (nachos-jalapeños.jpg)</option>
          <option value="imagenes/coca-cola.jpg">Gaseosa (coca-cola.jpg)</option>
          <option value="imagenes/pizza.jpg">Pizza (pizza.jpg)</option>
        </select>
      </div>
      <div class="col-md-6">
        <label class="form-label">O subir nueva imagen (.jpg/.png, opcional)</label>
        <input type="file" name="archivoImagen" class="form-control" accept="image/*">
      </div>
      <div class="col-12">
        <button type="submit" class="btn btn-success">Agregar Producto</button>
      </div>
    </form>

    <div class="table-responsive">
      <table class="table table-striped table-bordered align-middle">
        <thead class="table-dark">
          <tr>
            <th>Imagen</th>
            <th>Producto</th>
            <th>Descripción</th>
            <th>Precio (S/)</th>
            <th>Acción</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${menuItems}" var="m">
            <tr>
              <td><img src="${pageContext.request.contextPath}/${m.imagen}" width="56" height="44" style="object-fit:cover; border-radius:4px;"></td>
              <td><strong>${m.titulo}</strong></td>
              <td>${m.descripcion}</td>
              <td>
                <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-2">
                  <input type="hidden" name="accion" value="actualizar_precio_menu">
                  <input type="hidden" name="id" value="${m.id}">
                  <input type="number" step="0.50" min="1" name="precio" value="${m.precio}" class="form-control form-control-sm" style="width:90px;">
                  <button type="submit" class="btn btn-warning btn-sm">Actualizar</button>
                </form>
              </td>
              <td>
                <form action="${pageContext.request.contextPath}/admin" method="post" class="form-eliminar">
                  <input type="hidden" name="accion" value="eliminar_menu">
                  <input type="hidden" name="id" value="${m.id}">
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