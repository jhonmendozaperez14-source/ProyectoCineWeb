<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
    <!-- PROMOCIONES -->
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

