package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IMenuItem;
import app.modelos.MenuItem;
import app.utils.Mysql;

public class MenuDAO implements IMenuItem {

	@Override
	public int registrar(MenuItem item) {
		int idGenerado = -1;
		String sql = "INSERT INTO menu_item (titulo, descripcion, precio, imagen) VALUES (?, ?, ?, ?)";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, item.getTitulo());
			ps.setString(2, item.getDescripcion());
			ps.setDouble(3, item.getPrecio());
			ps.setString(4, item.getImagen());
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

	@Override
	public MenuItem buscarPorId(int id) {
		MenuItem item = null;
		String sql = "SELECT id, titulo, descripcion, precio, imagen FROM menu_item WHERE id = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					item = new MenuItem();
					item.setId(rs.getInt("id"));
					item.setTitulo(rs.getString("titulo"));
					item.setDescripcion(rs.getString("descripcion"));
					item.setPrecio(rs.getDouble("precio"));
					item.setImagen(rs.getString("imagen"));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return item;
	}

	@Override
	public boolean actualizar(MenuItem tipo) {
		return actualizarPrecio(tipo.getId(), tipo.getPrecio());
	}

	@Override
	public boolean eliminarPorId(int id) {
		String sql = "DELETE FROM menu_item WHERE id = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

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