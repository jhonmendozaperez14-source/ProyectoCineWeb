package app.controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import app.data.PromocionDAO;
import app.data.interfaces.IPromocion;

@WebServlet("/promociones")
public class PromocionesServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private IPromocion promocionDAO = new PromocionDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String category = request.getParameter("category");
		String location = request.getParameter("location");
		if (category == null || category.isEmpty()) category = "all";
		if (location == null || location.isEmpty()) location = "all";

		request.setAttribute("promociones", promocionDAO.listarFiltrado(category, location));
		request.setAttribute("selectedCategory", category);
		request.setAttribute("selectedLocation", location);
		request.getRequestDispatcher("/promociones.jsp").forward(request, response);
	}
}
