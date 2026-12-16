<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Registro Exitoso - Luxury Cinemas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/hoja-registro.css">
</head>
<body>
  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="hoja-registro">
    <section class="registro-mensaje">
      <span class="registro-etiqueta">LUXURI CINEMAS</span>
      <h1>¡Felicidades, ${empty sessionScope.usuarioRegistrado ? 'usuario' : sessionScope.usuarioRegistrado}!</h1>
      <p>Felicidades por registrarte a la suscripción mensual de Luxuri Cinemas.</p>
      <a class="registro-regresar" href="${pageContext.request.contextPath}/principal">Ir al Menú Principal</a>
    </section>
  </main>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>