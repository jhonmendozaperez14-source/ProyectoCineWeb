package app.controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import app.data.MenuDAO;
import app.data.interfaces.IMenuItem;
import app.modelos.CarritoItem;
import app.modelos.MenuItem;
import app.modelos.Usuario;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private IMenuItem menuDAO = new MenuDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		request.setAttribute("menuItems", menuDAO.obtenerTodo());

		Object pedidoConfirmado = session.getAttribute("pedidoDulceria");
		if (pedidoConfirmado != null) {
			request.setAttribute("pedidoDulceria", pedidoConfirmado);
			session.removeAttribute("pedidoDulceria");
		}

		request.getRequestDispatcher("/menu.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		HttpSession session = request.getSession();
		Usuario usuarioLogueado = (Usuario) session.getAttribute("usuarioLogueado");

		if (usuarioLogueado == null) {
			session.setAttribute("MENSAJE_ERROR", "Inicia sesión para confirmar tu compra en dulcería");
			response.sendRedirect(request.getContextPath() + "/formulario");
			return;
		}

		String[] ids = request.getParameterValues("itemId");
		String[] cantidades = request.getParameterValues("itemCantidad");

		if (ids == null || cantidades == null || ids.length == 0) {
			session.setAttribute("MENSAJE_ERROR", "Tu carrito está vacío");
			response.sendRedirect(request.getContextPath() + "/menu");
			return;
		}

		try {
			double total = 0;
			int cantidadTotal = 0;
			List<CarritoItem> itemsPedido = new ArrayList<>();

			for (int i = 0; i < ids.length; i++) {
				int id = Integer.parseInt(ids[i]);
				int cant = Math.max(1, Integer.parseInt(cantidades[i]));
				MenuItem prod = menuDAO.buscarPorId(id);
				if (prod != null) {
					total += prod.getPrecio() * cant;
					cantidadTotal += cant;
					itemsPedido.add(new CarritoItem(prod, cant));
				}
			}

			if (cantidadTotal == 0) {
				session.setAttribute("MENSAJE_ERROR", "No se encontraron productos válidos");
				response.sendRedirect(request.getContextPath() + "/menu");
				return;
			}

			String millis = String.valueOf(System.currentTimeMillis());
			String codigoPedido = "D-" + millis.substring(Math.max(0, millis.length() - 6));

			session.setAttribute("pedidoDulceria",
				codigoPedido + "|" + usuarioLogueado.getUsuario() + "|" + cantidadTotal + "|" + String.format("%.2f", total));

			@SuppressWarnings("unchecked")
			List<Object> historialDulceria = (List<Object>) session.getAttribute("pedidosDulceriaHistorial");
			if (historialDulceria == null) {
				historialDulceria = new ArrayList<>();
			}
			Map<String, Object> resumenPedido = new HashMap<>();
			resumenPedido.put("codigoPedido", codigoPedido);
			resumenPedido.put("cantidadTotal", cantidadTotal);
			resumenPedido.put("total", total);
			resumenPedido.put("items", itemsPedido);
			historialDulceria.add(0, resumenPedido);
			session.setAttribute("pedidosDulceriaHistorial", historialDulceria);

			session.setAttribute("MENSAJE", "¡Pedido confirmado! Código " + codigoPedido);
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("MENSAJE_ERROR", "No se pudo procesar el pedido");
		}

		response.sendRedirect(request.getContextPath() + "/menu");
	}
}