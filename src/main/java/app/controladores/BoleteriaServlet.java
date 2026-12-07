package app.controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import app.data.BoletoDAO;
import app.data.PeliculaDAO;
import app.data.SucursalDAO;
import app.data.interfaces.IBoleto;
import app.data.interfaces.IPelicula;
import app.data.interfaces.ISucursal;
import app.modelos.Boleto;
import app.modelos.Pelicula;
import app.modelos.Sucursal;
import app.modelos.Usuario;

@WebServlet("/boleteria")
public class BoleteriaServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private ISucursal sucursalDAO = new SucursalDAO();
	private IPelicula peliculaDAO = new PeliculaDAO();
	private IBoleto boletoDAO = new BoletoDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		cargarCatalogos(request);
		String movieId = request.getParameter("movieId");
		request.setAttribute("selectedMovieId", movieId != null ? movieId : "p1");
		request.getRequestDispatcher("/boleteria.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		HttpSession session = request.getSession();
		Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");
		String peliculaCodigo = request.getParameter("pelicula");

		if (usuarioLogueado == null) {
			session.setAttribute("MENSAJE", "Inicia sesión para completar la compra");
			String movieParam = (peliculaCodigo != null && !peliculaCodigo.isEmpty()) ? "?movieId=" + peliculaCodigo : "";
			response.sendRedirect(request.getContextPath() + "/formulario" + movieParam);
			return;
		}

		String sucursalCodigo = request.getParameter("sucursal");
		String horario = request.getParameter("hora");
		int cantidad = 1;
		try {
			cantidad = Math.max(1, Integer.parseInt(request.getParameter("cantidad")));
		} catch (NumberFormatException ignored) {
			cantidad = 1;
		}

		Sucursal suc = sucursalDAO.buscarPorCodigo(sucursalCodigo);
		Pelicula pel = peliculaDAO.buscarPorCodigo(peliculaCodigo);

		if (suc != null && pel != null) {
			String millis = String.valueOf(System.currentTimeMillis());
			String codigoTicket = "T-" + millis.substring(Math.max(0, millis.length() - 6));

			Boleto ticket = new Boleto();
			ticket.setCodigoTicket(codigoTicket);
			ticket.setUsuarioNombre(usuarioLogueado.getUsuario());
			ticket.setSucursalCodigo(suc.getCodigo());
			ticket.setSucursalNombre(suc.getNombre());
			ticket.setPeliculaCodigo(pel.getCodigo());
			ticket.setPeliculaTitulo(pel.getTitulo());
			ticket.setHorario(horario);
			ticket.setCantidad(cantidad);
			ticket.setPrecioUnitario(pel.getPrecioBase());
			ticket.setTotal(pel.getPrecioBase() * cantidad);
			ticket.setImagen(pel.getImagen());

			boletoDAO.registrar(ticket);
			request.setAttribute("ticket", ticket);
			session.setAttribute("MENSAJE", "¡Compra registrada con éxito!");
		}

		cargarCatalogos(request);
		request.setAttribute("selectedSucursal", sucursalCodigo);
		request.setAttribute("selectedMovieId", peliculaCodigo);
		request.setAttribute("selectedHora", horario);
		request.setAttribute("selectedCantidad", cantidad);
		request.getRequestDispatcher("/boleteria.jsp").forward(request, response);
	}

	private void cargarCatalogos(HttpServletRequest request) {
		request.setAttribute("sucursales", sucursalDAO.obtenerTodo());
		request.setAttribute("peliculas", peliculaDAO.obtenerTodo());
	}
}
