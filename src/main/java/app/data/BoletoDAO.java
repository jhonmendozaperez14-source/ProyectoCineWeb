package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IBoleto;
import app.modelos.Boleto;
import app.utils.Mysql;

public class BoletoDAO implements IBoleto {

	@Override
	public int registrar(Boleto b) {
		int idGenerado = -1;
		String sql = "INSERT INTO boleto (codigo_ticket, usuario_nombre, sucursal_codigo, sucursal_nombre, pelicula_codigo, pelicula_titulo, horario, cantidad, precio_unitario, total, imagen) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, b.getCodigoTicket());
			ps.setString(2, b.getUsuarioNombre());
			ps.setString(3, b.getSucursalCodigo());
			ps.setString(4, b.getSucursalNombre());
			ps.setString(5, b.getPeliculaCodigo());
			ps.setString(6, b.getPeliculaTitulo());
			ps.setString(7, b.getHorario());
			ps.setInt(8, b.getCantidad());
			ps.setDouble(9, b.getPrecioUnitario());
			ps.setDouble(10, b.getTotal());
			ps.setString(11, b.getImagen());
			if (ps.executeUpdate() == 1) {
				try (ResultSet rs = ps.getGeneratedKeys()) {
					if (rs.next()) idGenerado = rs.getInt(1);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return idGenerado;
	}

	@Override public Boleto buscarPorId(int id) { return null; }
	@Override public boolean actualizar(Boleto tipo) { return false; }
	@Override public boolean eliminarPorId(int id) { return false; }

	@Override
	public List<Boleto> obtenerTodo() {
		List<Boleto> lista = new ArrayList<>();
		String sql = "SELECT id, codigo_ticket, usuario_nombre, sucursal_nombre, pelicula_titulo, horario, cantidad, precio_unitario, total, fecha_compra FROM boleto ORDER BY id DESC";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Boleto b = new Boleto();
				b.setId(rs.getInt("id"));
				b.setCodigoTicket(rs.getString("codigo_ticket"));
				b.setUsuarioNombre(rs.getString("usuario_nombre"));
				b.setSucursalNombre(rs.getString("sucursal_nombre"));
				b.setPeliculaTitulo(rs.getString("pelicula_titulo"));
				b.setHorario(rs.getString("horario"));
				b.setCantidad(rs.getInt("cantidad"));
				b.setPrecioUnitario(rs.getDouble("precio_unitario"));
				b.setTotal(rs.getDouble("total"));
				b.setFechaCompra(rs.getString("fecha_compra"));
				lista.add(b);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public List<Boleto> obtenerPorUsuario(String usuarioNombre) {
		List<Boleto> lista = new ArrayList<>();
		String sql = "SELECT id, codigo_ticket, usuario_nombre, sucursal_codigo, sucursal_nombre, pelicula_codigo, pelicula_titulo, horario, cantidad, precio_unitario, total, imagen, fecha_compra FROM boleto WHERE usuario_nombre = ? ORDER BY id DESC";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setString(1, usuarioNombre);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Boleto b = new Boleto();
					b.setId(rs.getInt("id"));
					b.setCodigoTicket(rs.getString("codigo_ticket"));
					b.setUsuarioNombre(rs.getString("usuario_nombre"));
					b.setSucursalCodigo(rs.getString("sucursal_codigo"));
					b.setSucursalNombre(rs.getString("sucursal_nombre"));
					b.setPeliculaCodigo(rs.getString("pelicula_codigo"));
					b.setPeliculaTitulo(rs.getString("pelicula_titulo"));
					b.setHorario(rs.getString("horario"));
					b.setCantidad(rs.getInt("cantidad"));
					b.setPrecioUnitario(rs.getDouble("precio_unitario"));
					b.setTotal(rs.getDouble("total"));
					b.setImagen(rs.getString("imagen"));
					b.setFechaCompra(rs.getString("fecha_compra"));
					lista.add(b);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}
}