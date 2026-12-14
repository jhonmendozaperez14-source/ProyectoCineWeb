<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
    <div class="card shadow mb-4">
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
