<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<c:if test="${empty sessionScope.usuarioLogueado}">
	<c:redirect url="/formulario" />
</c:if>
<c:set var="u" value="${sessionScope.usuarioLogueado}" />
<c:set var="rol" value="${u.rol}" />
<!DOCTYPE html>
<html lang="es-PE">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mi Perfil - Luxury Cinemas</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/index.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/cabecera.css">
</head>
<body class="bg-dark text-white">
	<%@ include file="/compartido/header.html"%>
	<jsp:include page="/compartido/navegacion.jsp" />

<main class="container py-5 d-flex justify-content-center align-items-center" style="min-height: 75vh;">
    <div class="card shadow border-0 overflow-hidden w-100" style="max-width: 390px;">
		
			<div class="card-header bg-danger text-white py-3">
				<h2 class="h5 mb-0 fw-bold">Perfil de Cuenta</h2>
			</div>
			<div class="card-body bg-white text-dark p-4">
				<p class="mb-2">
					<strong>Usuario:</strong> ${u.usuario}
				</p>
				<p class="mb-3 d-flex align-items-center gap-2 flex-wrap">
					<strong>Rol:</strong> <span class="badge bg-dark">${rol}</span>
					<c:choose>
						<c:when test="${rol == 'ADMIN'}">
							<span class="badge bg-danger">Admin General</span>
						</c:when>
						<c:when test="${rol == 'PELICULAS'}">
							<span class="badge bg-danger">Gestor de Películas</span>
						</c:when>
						<c:when test="${rol == 'PROMOCIONES'}">
							<span class="badge bg-danger">Gestor de Promociones</span>
						</c:when>
						<c:when test="${rol == 'DULCERIA'}">
							<span class="badge bg-danger">Gestor de Dulcería</span>
						</c:when>
						<c:otherwise>
							<span class="badge bg-secondary">Cliente</span>
						</c:otherwise>
					</c:choose>
				</p>

				<hr class="my-3">

				<c:choose>
					<c:when test="${rol != 'CLIENTE'}">
						<h3 class="h6 fw-bold mb-3">Accesos del Panel Admin</h3>
						<div
							class="d-flex justify-content-between align-items-center mb-2 small">
							<span>Películas</span> <span
								class="badge ${rol == 'ADMIN' || rol == 'PELICULAS' ? 'bg-success' : 'bg-secondary'}">
								${rol == 'ADMIN' || rol == 'PELICULAS' ? 'Permitido' : 'Sin acceso'}
							</span>
						</div>
						<div
							class="d-flex justify-content-between align-items-center mb-2 small">
							<span>Promociones</span> <span
								class="badge ${rol == 'ADMIN' || rol == 'PROMOCIONES' ? 'bg-success' : 'bg-secondary'}">
								${rol == 'ADMIN' || rol == 'PROMOCIONES' ? 'Permitido' : 'Sin acceso'}
							</span>
						</div>
						<div
							class="d-flex justify-content-between align-items-center mb-2 small">
							<span>Menú / Dulcería</span> <span
								class="badge ${rol == 'ADMIN' || rol == 'DULCERIA' ? 'bg-success' : 'bg-secondary'}">
								${rol == 'ADMIN' || rol == 'DULCERIA' ? 'Permitido' : 'Sin acceso'}
							</span>
						</div>
						<div
							class="d-flex justify-content-between align-items-center mb-4 small">
							<span>Boletos / Entradas</span> <span
								class="badge ${rol == 'ADMIN' ? 'bg-success' : 'bg-secondary'}">
								${rol == 'ADMIN' ? 'Permitido' : 'Sin acceso'} </span>
						</div>

						<div class="d-grid gap-2">
							<a href="${pageContext.request.contextPath}/admin"
								class="btn btn-danger fw-semibold"> ${rol == 'ADMIN' ? 'Ir al Panel Admin' : 'Ir a Mi Panel'}
							</a> <a href="${pageContext.request.contextPath}/principal"
								class="btn btn-outline-dark"> Volver al Inicio </a>
						</div>
					</c:when>
					<c:otherwise>
						<h3 class="h6 fw-bold mb-3">Accesos de Cuenta</h3>
						<div
							class="d-flex justify-content-between align-items-center mb-2 small">
							<span>Compra de Boletos</span> <span class="badge bg-success">Permitido</span>
						</div>
						<div
							class="d-flex justify-content-between align-items-center mb-2 small">
							<span>Promociones y Menú</span> <span class="badge bg-success">Permitido</span>
						</div>
						<div
							class="d-flex justify-content-between align-items-center mb-4 small">
							<span>Panel Administrativo</span> <span
								class="badge bg-secondary">Solo personal</span>
						</div>

						<div class="d-grid gap-2">
							<a href="${pageContext.request.contextPath}/boleteria"
								class="btn btn-danger fw-semibold"> Ir a Boletería </a> <a
								href="${pageContext.request.contextPath}/principal"
								class="btn btn-outline-dark"> Volver al Inicio </a>
						</div>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</main>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>
	<jsp:include page="/compartido/alertas.jsp" />
</body>
</html>