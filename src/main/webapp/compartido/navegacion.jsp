<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<header class="cabecera">
	<div class="container cabecera-inner">
		<div class="logo">
			<a href="${pageContext.request.contextPath}/principal"
				class="logo-link">Cinemas</a>
			<div class="logo-sub">LUXURY CINEMAS</div>
		</div>

		<div class="acciones-cabecera">
			<c:choose>
				<c:when test="${not empty sessionScope.usuarioLogueado}">
					<div class="d-flex align-items-center gap-2 text-white">
						<span>Hola, <strong>${sessionScope.usuarioLogueado.usuario}</strong></span>
						<c:if test="${sessionScope.usuarioLogueado.rol != 'CLIENTE'}">
							<a class="btn btn-danger btn-sm"
								href="${pageContext.request.contextPath}/admin">${sessionScope.usuarioLogueado.rol == 'ADMIN' ? 'Panel Admin' : 'Mi Panel'}</a>
						</c:if>
						<a class="btn btn-outline-light btn-sm"
							href="${pageContext.request.contextPath}/logout">Salir</a>
					</div>
				</c:when>
				<c:otherwise>
					<a href="${pageContext.request.contextPath}/formulario"
						class="icon-btn usuario" aria-label="Iniciar sesión"> <svg
							width="20" height="20" viewBox="0 0 24 24" fill="none"
							xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
              <circle cx="12" cy="8" r="4" stroke="currentColor"
								stroke-width="2" />
              <path d="M4 20c0-4 4-6 8-6s8 2 8 6" stroke="currentColor"
								stroke-width="2" stroke-linecap="round" />
            </svg>
					</a>
				</c:otherwise>
			</c:choose>
		</div>
	</div>

	<nav id="navSecundaria" class="nav-secundaria">
		<div class="nav-item">
			<a href="${pageContext.request.contextPath}/peliculas">PELÍCULAS</a>
		</div>
		<div class="nav-item">
			<a href="${pageContext.request.contextPath}/menu">MENÚ</a>
		</div>
		<div class="nav-item">
			<a href="${pageContext.request.contextPath}/promociones">PROMOCIONES</a>
		</div>
		<div class="nav-item">
			<a href="${pageContext.request.contextPath}/boleteria">BOLETERÍA</a>
		</div>

		<div class="nav-item" id="navMas">
			<button type="button" class="nav-button" id="btnMas">MÁS ▾</button>
			<div class="submenu" id="submenuMas">
				<a href="${pageContext.request.contextPath}/sucursales">SUCURSALES</a>
				<c:choose>
					<c:when test="${not empty sessionScope.usuarioLogueado}">
						<a href="${pageContext.request.contextPath}/perfil">CUENTA</a>
					</c:when>
					<c:otherwise>
						<a href="${pageContext.request.contextPath}/formulario">CUENTA</a>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</nav>
</header>

<script>
  (function () {
    const navMas = document.getElementById('navMas');
    const btnMas = document.getElementById('btnMas');
    const submenuMas = document.getElementById('submenuMas');
    if (btnMas && navMas && submenuMas) {
      btnMas.addEventListener('click', function (e) {
        e.stopPropagation();
        navMas.classList.toggle('open');
        submenuMas.classList.toggle('open');
      });
      document.addEventListener('mousedown', function (e) {
        if (!navMas.contains(e.target)) {
          navMas.classList.remove('open');
          submenuMas.classList.remove('open');
        }
      });
    }
  })();
</script>
