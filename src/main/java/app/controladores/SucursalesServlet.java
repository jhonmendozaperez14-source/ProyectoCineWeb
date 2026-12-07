package app.controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import app.data.SucursalDAO;
import app.data.interfaces.ISucursal;

@WebServlet("/sucursales")
public class SucursalesServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private ISucursal sucursalDAO = new SucursalDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setAttribute("sucursales", sucursalDAO.obtenerTodo());
		request.getRequestDispatcher("/sucursales.jsp").forward(request, response);
	}
}
