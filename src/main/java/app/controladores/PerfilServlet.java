package app.controladores;

import java.io.IOException;
import java.util.List;

import app.data.BoletoDAO;
import app.data.interfaces.IBoleto;
import app.modelos.Boleto;
import app.modelos.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/perfil")
public class PerfilServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private IBoleto boletoDAO = new BoletoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Usuario u = (session != null) ? (Usuario) session.getAttribute("usuarioLogueado") : null;
        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/formulario");
            return;
        }
        if ("CLIENTE".equals(u.getRol())) {
            List<Boleto> pedidos = boletoDAO.obtenerPorUsuario(u.getUsuario());
            request.setAttribute("pedidos", pedidos);
        }
        request.getRequestDispatcher("/perfil.jsp").forward(request, response);
    }
}