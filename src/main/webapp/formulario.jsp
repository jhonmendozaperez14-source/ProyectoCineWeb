<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Inicio de Sesión - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/formulario.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <section id="slogueo">
    <h2>Inicio de Sesión / Registro</h2>
    <form id="frmlogueo" action="${pageContext.request.contextPath}/formulario" method="post">
      <input type="hidden" name="movieId" value="${param.movieId}">
      <table>
        <tr>
          <td><label for="usuario">Usuario</label></td>
          <td>
            <input type="text" id="usuario" name="usuario" placeholder="Solo letras (ej. admin o juan)" required
                   pattern="[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]+"
                   oninput="this.value = this.value.replace(/[^a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]/g, '')">
          </td>
        </tr>
        <tr>
          <td><label for="clave">Clave</label></td>
          <td>
            <input type="password" id="clave" name="clave" placeholder="8 dígitos numéricos" required
                   minlength="8" maxlength="8" pattern="[0-9]{8}" inputmode="numeric"
                   oninput="this.value = this.value.replace(/\D/g, '').slice(0, 8)">
          </td>
        </tr>
        <tr>
          <td colspan="2" style="display:flex; gap:8px; justify-content:center; flex-wrap:wrap;">
            <button type="submit" name="accion" value="login">Ingresar</button>
            <button type="submit" name="accion" value="registrar">Registrarme</button>
            <button type="reset">Limpiar</button>
          </td>
        </tr>
      </table>
    </form>
  </section>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
  <jsp:include page="/compartido/alertas.jsp" />
</body>
</html>
