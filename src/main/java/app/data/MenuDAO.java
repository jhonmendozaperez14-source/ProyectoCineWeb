package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IMenuItem;
import app.modelos.MenuItem;
import app.utils.Mysql;

public class MenuDAO implements IMenuItem {

	@Override public int registrar(MenuItem tipo) { return -1; }
	@Override public MenuItem buscarPorId(int id) { return null; }
	@Override public boolean actualizar(MenuItem tipo) { return false; }
	@Override public boolean eliminarPorId(int id) { return false; }

	@Override
	public boolean actualizarPrecio(int id, double precio) {
		String sql = "UPDATE menu_item SET precio = ? WHERE id = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setDouble(1, precio);
			ps.setInt(2, id);
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public List<MenuItem> obtenerTodo() {
		List<MenuItem> lista = new ArrayList<>();
		String sql = "SELECT id, titulo, descripcion, precio, imagen FROM menu_item ORDER BY id";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				MenuItem item = new MenuItem();
				item.setId(rs.getInt("id"));
				item.setTitulo(rs.getString("titulo"));
				item.setDescripcion(rs.getString("descripcion"));
				item.setPrecio(rs.getDouble("precio"));
				item.setImagen(rs.getString("imagen"));
				lista.add(item);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}
}
