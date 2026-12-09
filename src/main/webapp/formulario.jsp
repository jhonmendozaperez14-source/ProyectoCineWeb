
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es-PE">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Iniciar sesión - Luxury Cinemas</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cabecera.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css?v=3">
</head>

<body>

  <%@ include file="/compartido/header.html" %>
  <jsp:include page="/compartido/navegacion.jsp" />

  <main class="container py-5">
    <div class="card shadow-lg mx-auto" style="max-width: 440px;">
      <div class="card-body p-4 p-md-5">

        <h2 id="titulo" class="fw-bold mb-2">Iniciar sesión</h2>

        <p id="cambio" class="small mb-4">
          ¿Primera vez en Luxury Cinemas?
          <a href="#" data-modo="registrar" class="fw-bold text-decoration-none">
            Crea tu cuenta
          </a>
        </p>
        <button type="button" id="btnGoogle"
          class="btn btn-outline-dark rounded-pill w-100 mb-2 d-flex align-items-center justify-content-center gap-2">
          <svg width="20" height="20" viewBox="0 0 48 48" aria-hidden="true">
            <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
            <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
            <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
            <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
          </svg>
          Continuar con Google
        </button>
        <button type="button"
          class="bloqueado btn btn-outline-secondary rounded-pill w-100 mb-2 opacity-50 d-flex align-items-center justify-content-center gap-2">
          <span class="ms"><i></i><i></i><i></i><i></i></span>
          Iniciar sesión con Microsoft
        </button>

        <button type="button"
          class="bloqueado btn btn-outline-secondary rounded-pill w-100 mb-2 opacity-50">
          Iniciar sesión con Apple
        </button>
        <div class="d-flex align-items-center gap-3 my-3 text-secondary small">
          <hr class="flex-grow-1 m-0">
          <hr class="flex-grow-1 m-0">
        </div>
        <form id="frmlogueo"
          action="${pageContext.request.contextPath}/formulario"
          method="post" novalidate>

          <input type="hidden" name="movieId" value="${param.movieId}">
          <input type="hidden" name="accion" id="accion" value="login">

          <label for="usuario" class="form-label">Usuario</label>

          <input type="text"
            id="usuario"
            name="usuario"
            class="form-control mb-3"
            required
            autocomplete="username"
            oninput="this.value = this.value.replace(/[^a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]/g, '')">
          <label for="clave" class="form-label">Clave (8 dígitos)</label>
          <div class="input-group mb-3">
            <input type="password"
              id="clave"
              name="clave"
              class="form-control"
              required
              maxlength="8"
              inputmode="numeric"
              autocomplete="current-password"
              oninput="this.value = this.value.replace(/\D/g, '').slice(0, 8)">

            <button type="button" id="ver" class="btn btn-outline-secondary">
              Ver
            </button>
          </div>
          <div id="bloqueRepetir" hidden class="mb-3">
            <label for="repetir" class="form-label">
              Repite tu clave
            </label>
            <input type="password"
              id="repetir"
              class="form-control"
              maxlength="8"
              inputmode="numeric"
              oninput="this.value = this.value.replace(/\D/g, '').slice(0, 8)">
          </div>
          <button type="submit"
            id="enviar"
            class="btn btn-danger rounded-pill w-100 py-2 fw-bold">
            Iniciar sesión
          </button>

        </form>

      </div>
    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>

  <jsp:include page="/compartido/alertas.jsp" />

  <script>

    const $ = id => document.getElementById(id);

    let modo = 'login';

    function cambiarModo(m) {

      modo = m;

      $('accion').value = m;

      $('titulo').textContent =
        m === 'login' ? 'Iniciar sesión' : 'Crear cuenta';

      $('enviar').textContent =
        m === 'login' ? 'Iniciar sesión' : 'Crear cuenta';

      $('bloqueRepetir').hidden = m !== 'registrar';

      $('cambio').innerHTML = m === 'login'
        ? '¿Primera vez en Luxury Cinemas? <a href="#" data-modo="registrar" class="fw-bold text-decoration-none">Crea tu cuenta</a>'
        : '¿Ya tienes cuenta? <a href="#" data-modo="login" class="fw-bold text-decoration-none">Inicia sesión</a>';

      $('clave').autocomplete =
        m === 'login' ? 'current-password' : 'new-password';

    }

    document.addEventListener('click', e => {

      const t = e.target.closest('[data-modo]');

      if (t) {
        e.preventDefault();
        cambiarModo(t.dataset.modo);
      }

    });

    document.querySelectorAll('.bloqueado').forEach(b => {
      b.addEventListener('click', () => {

        Swal.fire({
          title: 'No disponible',
          text: 'No disponible actualmente :(.',
          icon: 'info',
          confirmButtonText: 'Entendido',
          confirmButtonColor: '#e50914'
        });

      });

    });

    $('btnGoogle').addEventListener('click', () => {

      Swal.fire({
        title: 'Google',
        text: 'Aun no esta disponible.',
        icon: 'info',
        confirmButtonText: 'Entendido',
        confirmButtonColor: '#e50914'
      });

    });
    $('ver').addEventListener('click', () => {
        const tipo = $('clave').type === 'password' ? 'text' : 'password';

        $('clave').type = tipo;
        $('repetir').type = tipo;
        $('ver').textContent = tipo === 'text' ? 'Ocultar' : 'Ver';
    });
    
    $('frmlogueo').addEventListener('submit', e => {
        const clave = $('clave').value;
        let msg = '';

        if (!$('usuario').value.trim()) msg = 'Escribe tu usuario.';
        else if (clave.length !== 8) msg = 'La clave debe tener exactamente 8 dígitos.';
        else if (modo === 'registrar' && $('repetir').value !== clave)
            msg = 'Las claves no coinciden.';

        if (msg) {
            e.preventDefault();
            Swal.fire({
                title: 'Datos incorrectos',
                text: msg,
                icon: 'error',
                confirmButtonText: 'Entendido',
                confirmButtonColor: '#e50914'
            });
        } else {
            $('enviar').disabled = true;
            $('enviar').textContent = 'Un momento...';
        }
    });
  </script>

</body>
</html>
