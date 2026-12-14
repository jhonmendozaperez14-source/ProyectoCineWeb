<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<c:set var="r" value="${sessionScope.usuarioLogueado.rol}" />
<c:if test="${r != 'ADMIN' && r != 'PROMOCIONES' && r != 'PELICULAS' && r != 'DULCERIA'}">
  <c:redirect url="/formulario" />
</c:if>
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
    <%
  String rol = ((app.modelos.Usuario) session.getAttribute("usuarioLogueado")).getRol();
  boolean esAdmin = "ADMIN".equals(rol);
  String seccion;
  if (esAdmin) {
    seccion = request.getParameter("seccion");
    if (seccion == null) seccion = (String) session.getAttribute("seccionAdmin");
    if (!java.util.Arrays.asList("trabajadores", "peliculas", "promociones", "dulceria", "entradas").contains(seccion)) {
      seccion = "trabajadores";
    }
    session.setAttribute("seccionAdmin", seccion);
  } else {
    seccion = rol.toLowerCase(); // cada trabajador ve solo la suya
  }
  String pagina = "/WEB-INF/admin-secciones/" + seccion + ".jsp";
%>
<% if (esAdmin) { %>
<nav class="nav nav-pills gap-2 mb-4">
  <a class="nav-link border text-white" href="${pageContext.request.contextPath}/admin?seccion=trabajadores">Trabajadores</a>
  <a class="nav-link border text-white" href="${pageContext.request.contextPath}/admin?seccion=peliculas">Películas</a>
  <a class="nav-link border text-white" href="${pageContext.request.contextPath}/admin?seccion=promociones">Promociones</a>
  <a class="nav-link border text-white" href="${pageContext.request.contextPath}/admin?seccion=dulceria">Dulcería</a>
  <a class="nav-link border text-white" href="${pageContext.request.contextPath}/admin?seccion=entradas">Entradas Vendidas</a>
</nav>
<% } %>
<jsp:include page="<%= pagina %>" />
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
