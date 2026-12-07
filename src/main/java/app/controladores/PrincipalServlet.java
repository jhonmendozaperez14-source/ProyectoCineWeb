package app.controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import app.data.PeliculaDAO;
import app.data.interfaces.IPelicula;

@WebServlet("/principal")
public class PrincipalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private IPelicula peliculaDAO;

	public PrincipalServlet() {
		super();
		peliculaDAO = new PeliculaDAO();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setAttribute("peliculas", peliculaDAO.obtenerTodo());
		request.getRequestDispatcher("/principal.jsp").forward(request, response);
	}
}
