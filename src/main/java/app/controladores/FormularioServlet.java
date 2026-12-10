package app.controladores;

import java.io.IOException;

import app.data.UsuarioDAO;
import app.data.interfaces.IUsuario;
import app.modelos.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/formulario")
public class FormularioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IUsuario usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/formulario.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        String usuario = request.getParameter("usuario");
        String clave = request.getParameter("clave");
        String movieId = request.getParameter("movieId");
        HttpSession session = request.getSession();

        if (usuario == null || clave == null
                || !usuario.matches("[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]+")
                || !clave.matches("[0-9]{8}")) {
            session.setAttribute("MENSAJE_ERROR", "Ingresa solo letras en usuario y 8 dígitos en clave.");
            response.sendRedirect(request.getContextPath() + "/formulario");
            return;
        }

        if ("registrar".equals(accion)) {
            boolean creado = usuarioDAO.registrarCliente(usuario, clave);
            if (!creado) {
                session.setAttribute("MENSAJE_ERROR", "Ese usuario ya existe. Inicia sesión.");
                response.sendRedirect(request.getContextPath() + "/formulario");
                return;
            }
            Usuario u = usuarioDAO.iniciarSesion(usuario, clave);
            session.setAttribute("usuarioLogueado", u);
            session.setAttribute("usuarioRegistrado", usuario);
            response.sendRedirect(request.getContextPath() + "/hoja-registro.jsp");
            return;
        }

        Usuario u = usuarioDAO.iniciarSesion(usuario, clave);
        if (u == null) {
            session.setAttribute("MENSAJE_ERROR", "Usuario o clave incorrectos.");
            response.sendRedirect(request.getContextPath() + "/formulario");
            return;
        }
        session.setAttribute("usuarioLogueado", u);
        session.setAttribute("usuarioRegistrado", u.getUsuario());
        session.setAttribute("MENSAJE", "Bienvenido, " + u.getUsuario());

        // CAMBIO: antes solo ADMIN; ahora también los trabajadores van al panel
        if (u.getRol() != null && !"CLIENTE".equalsIgnoreCase(u.getRol())) {
            response.sendRedirect(request.getContextPath() + "/admin");
        } else if (movieId != null && !movieId.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/boleteria?movieId=" + movieId);
        } else {
            response.sendRedirect(request.getContextPath() + "/principal");
        }
    }
}
