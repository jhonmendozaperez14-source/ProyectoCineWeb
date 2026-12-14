<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${sessionScope.usuarioLogueado.rol == 'ADMIN'}">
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
        <button type="submit" class="btn btn-success">Crear</button>
      </form>

      <c:forEach items="${usuarios}" var="u">
        <c:if test="${u.rol != 'ADMIN' && u.rol != 'CLIENTE'}">
          <div class="d-flex gap-2 mb-1 align-items-center">
            <form action="${pageContext.request.contextPath}/admin" method="post" class="d-flex gap-2 flex-grow-1 align-items-center">
              <input type="hidden" name="accion" value="cambiar_rol">
              <input type="hidden" name="id" value="${u.id}">
              <span class="flex-grow-1"><c:out value="${u.usuario}"/></span>
              <select name="rol" class="form-select form-select-sm w-auto">
                <c:forTokens items="PROMOCIONES,PELICULAS,DULCERIA" delims="," var="r">
                  <option ${u.rol == r ? 'selected' : ''}>${r}</option>
                </c:forTokens>
              </select>
              <button type="submit" class="btn btn-warning btn-sm">Asignar</button>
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
