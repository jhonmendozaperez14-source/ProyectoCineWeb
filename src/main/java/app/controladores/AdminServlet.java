package app.controladores;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import app.data.BoletoDAO;
import app.data.MenuDAO;
import app.data.PeliculaDAO;
import app.data.PromocionDAO;
import app.data.UsuarioDAO;
import app.data.interfaces.IBoleto;
import app.data.interfaces.IMenuItem;
import app.data.interfaces.IPelicula;
import app.data.interfaces.IPromocion;
import app.data.interfaces.IUsuario;
import app.modelos.MenuItem;
import app.modelos.Pelicula;
import app.modelos.Promocion;
import app.modelos.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/admin")
@MultipartConfig(fileSizeThreshold = 0x100000, maxFileSize = 0xA00000L)
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private IPelicula peliculaDAO = new PeliculaDAO();
    private IPromocion promocionDAO = new PromocionDAO();
    private IMenuItem menuDAO = new MenuDAO();
    private IBoleto boletoDAO = new BoletoDAO();
    private IUsuario usuarioDAO = new UsuarioDAO();

    private boolean tieneAcceso(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return false;
        }
        Usuario u = (Usuario) session.getAttribute("usuarioLogueado");
        return u != null && u.getRol() != null
                && u.getRol().matches("ADMIN|PROMOCIONES|PELICULAS|DULCERIA");
    }

    private boolean puede(String rol, String accion) {
        if (rol == null || accion == null) {
            return false;
        }
        return switch (rol) {
            case "ADMIN" -> true;
            case "PROMOCIONES" -> accion.endsWith("_promocion");
            case "PELICULAS" -> accion.endsWith("_pelicula") || accion.equals("actualizar_precio_peli");
            case "DULCERIA" -> accion.equals("actualizar_precio_menu") || accion.equals("agregar_menu") || accion.equals("eliminar_menu");
            default -> false;
        };
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!tieneAcceso(request)) {
            request.getSession().setAttribute("MENSAJE_ERROR", "Inicia sesión con una cuenta autorizada.");
            response.sendRedirect(request.getContextPath() + "/formulario");
            return;
        }
        request.setAttribute("peliculas", peliculaDAO.obtenerTodo());
        request.setAttribute("promociones", promocionDAO.obtenerTodo());
        request.setAttribute("menuItems", menuDAO.obtenerTodo());
        request.setAttribute("boletos", boletoDAO.obtenerTodo());
        request.setAttribute("usuarios", usuarioDAO.listar());
        request.getRequestDispatcher("/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        if (!tieneAcceso(request)) {
            response.sendRedirect(request.getContextPath() + "/formulario");
            return;
        }
        HttpSession session = request.getSession();
        String accion = request.getParameter("accion");

        Usuario actual = (Usuario) session.getAttribute("usuarioLogueado");
        boolean esGestionCuentas = "crear_trabajador".equals(accion) || "cambiar_rol".equals(accion);
        boolean esEliminarCuenta = "eliminar_trabajador".equals(accion);
        if (!puede(actual.getRol(), accion)) {
            session.setAttribute("MENSAJE_ERROR", "No tienes permiso para esta acción.");
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        try {
            if (esGestionCuentas) {
                String rol = request.getParameter("rol");
                boolean ok = false;
                if (rol != null && rol.matches("PROMOCIONES|PELICULAS|DULCERIA")) {
                    if ("cambiar_rol".equals(accion)) {
                        ok = usuarioDAO.cambiarRol(Integer.parseInt(request.getParameter("id")), rol);
                    } else {
                        String usuario = request.getParameter("usuario");
                        String clave = request.getParameter("clave");
                        if (usuario != null && usuario.matches("[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ]+")
                                && clave != null && clave.matches("[0-9]{8}")) {
                            ok = usuarioDAO.crearTrabajador(usuario, clave, rol);
                        }
                    }
                }
                session.setAttribute(ok ? "MENSAJE" : "MENSAJE_ERROR",
                        ok ? "Cuenta guardada" : "No se pudo guardar la cuenta (¿el usuario ya existe?)");

            } else if (esEliminarCuenta) {
                boolean ok = usuarioDAO.eliminar(Integer.parseInt(request.getParameter("id")));
                session.setAttribute(ok ? "MENSAJE" : "MENSAJE_ERROR",
                        ok ? "Cuenta eliminada" : "No se pudo eliminar la cuenta");

            } else if ("agregar_pelicula".equals(accion)) {
                Pelicula p = new Pelicula();
                p.setCodigo(request.getParameter("codigo"));
                p.setTitulo(request.getParameter("titulo"));
                p.setRating(request.getParameter("rating"));
                p.setGenero(request.getParameter("genero"));
                p.setDescripcion(request.getParameter("descripcion"));
                p.setPrecioBase(Double.parseDouble(request.getParameter("precioBase")));
                p.setTrailerUrl(request.getParameter("trailerUrl"));
                String rutaImagen = "imagenes/odicea.jpg";
                Part filePart = request.getPart("archivoImagen");
                if (filePart != null && filePart.getSize() > 0L) {
                    String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                    String uploadPath = getServletContext().getRealPath("/imagenes");
                    File dir = new File(uploadPath);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    filePart.write(uploadPath + File.separator + fileName);
                    rutaImagen = "imagenes/" + fileName;
                } else {
                    String rutaManual = request.getParameter("imagenManual");
                    if (rutaManual != null && !rutaManual.trim().isEmpty()) {
                        rutaImagen = rutaManual.trim();
                    }
                }
                p.setImagen(rutaImagen);
                int id = peliculaDAO.registrar(p);
                session.setAttribute(id > 0 ? "MENSAJE" : "MENSAJE_ERROR",
                        id > 0 ? "Película registrada correctamente" : "No se pudo registrar la película");

            } else if ("actualizar_precio_peli".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                double precio = Double.parseDouble(request.getParameter("precio"));
                peliculaDAO.actualizarPrecio(id, precio);
                session.setAttribute("MENSAJE", "Precio de película actualizado");

            } else if ("eliminar_pelicula".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                peliculaDAO.eliminarPorId(id);
                session.setAttribute("MENSAJE", "Película eliminada");

            } else if ("agregar_promocion".equals(accion)) {
                Promocion pr = new Promocion();
                pr.setTitulo(request.getParameter("titulo"));
                pr.setDescripcion(request.getParameter("descripcion"));
                pr.setCategoria(request.getParameter("categoria"));
                pr.setUbicacion(request.getParameter("ubicacion"));
                pr.setDescuento(request.getParameter("descuento"));
                pr.setTipo(request.getParameter("tipo"));
                pr.setVigencia(request.getParameter("vigencia"));
                pr.setAudiencia(request.getParameter("audiencia"));
                pr.setCodigo(request.getParameter("codigo"));
                pr.setIcono("\u2605");
                pr.setGradiente("linear-gradient(135deg, #9b111e, #270006)");
                promocionDAO.registrar(pr);
                session.setAttribute("MENSAJE", "Promoción registrada");

            } else if ("eliminar_promocion".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                promocionDAO.eliminarPorId(id);
                session.setAttribute("MENSAJE", "Promoción eliminada");

            } else if ("agregar_menu".equals(accion)) {
                MenuItem item = new MenuItem();
                item.setTitulo(request.getParameter("titulo"));
                item.setDescripcion(request.getParameter("descripcion"));
                item.setPrecio(Double.parseDouble(request.getParameter("precio")));

                String rutaImagen = request.getParameter("imagenSeleccionada");
                if (rutaImagen == null || rutaImagen.trim().isEmpty()) {
                    rutaImagen = "imagenes/canchita-bebida.jpg";
                }
                Part filePart = request.getPart("archivoImagen");
                if (filePart != null && filePart.getSize() > 0L) {
                    String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                    String uploadPath = getServletContext().getRealPath("/imagenes");
                    File dir = new File(uploadPath);
                    if (!dir.exists()) {
                        dir.mkdirs();
                    }
                    filePart.write(uploadPath + File.separator + fileName);
                    rutaImagen = "imagenes/" + fileName;
                }
                item.setImagen(rutaImagen);
                int id = menuDAO.registrar(item);
                session.setAttribute(id > 0 ? "MENSAJE" : "MENSAJE_ERROR",
                        id > 0 ? "Producto agregado a dulcería" : "No se pudo agregar el producto");

            } else if ("eliminar_menu".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                menuDAO.eliminarPorId(id);
                session.setAttribute("MENSAJE", "Producto eliminado de dulcería");

            } else if ("actualizar_precio_menu".equals(accion)) {
                int id = Integer.parseInt(request.getParameter("id"));
                double precio = Double.parseDouble(request.getParameter("precio"));
                menuDAO.actualizarPrecio(id, precio);
                session.setAttribute("MENSAJE", "Precio del menú actualizado");
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("MENSAJE_ERROR", "Error: " + e.getMessage());
        }
        response.sendRedirect(request.getContextPath() + "/admin");
    }
}