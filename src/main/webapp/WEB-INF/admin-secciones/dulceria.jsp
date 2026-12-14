<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
    <div class="card shadow mb-4">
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
