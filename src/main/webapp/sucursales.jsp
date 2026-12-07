<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sucursales - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/Sucursales.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="sucursales-container">
    <h1>Nuestras Sucursales</h1>
    <p class="subtitulo">Encuentra tu CineMax más cercano</p>
    <div class="cines-grid">
      <c:forEach items="${sucursales}" var="cine">
        <div class="cine-card">
          <div class="cine-icon">🎬</div>
          <h2>${cine.nombre}</h2>
          <p>📍 <strong>Ubicación:</strong> ${cine.ubicacion}</p>
          <p>🏢 <strong>Dirección:</strong> ${cine.direccion}</p>
          <p>🕐 <strong>Horario:</strong> ${cine.horario}</p>
        </div>
      </c:forEach>
    </div>
  </main>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
