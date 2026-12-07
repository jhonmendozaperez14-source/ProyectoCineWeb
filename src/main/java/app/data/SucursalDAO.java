package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.ISucursal;
import app.modelos.Sucursal;
import app.utils.Mysql;

public class SucursalDAO implements ISucursal {

	@Override public int registrar(Sucursal tipo) { return -1; }
	@Override public Sucursal buscarPorId(int id) { return null; }
	@Override public boolean actualizar(Sucursal tipo) { return false; }
	@Override public boolean eliminarPorId(int id) { return false; }

	@Override
	public Sucursal buscarPorCodigo(String codigo) {
		Sucursal s = null;
		String sql = "SELECT id, codigo, nombre, ubicacion, direccion, horario FROM sucursal WHERE codigo = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setString(1, codigo);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					s = new Sucursal();
					s.setId(rs.getInt("id"));
					s.setCodigo(rs.getString("codigo"));
					s.setNombre(rs.getString("nombre"));
					s.setUbicacion(rs.getString("ubicacion"));
					s.setDireccion(rs.getString("direccion"));
					s.setHorario(rs.getString("horario"));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return s;
	}

	@Override
	public List<Sucursal> obtenerTodo() {
		List<Sucursal> lista = new ArrayList<>();
		String sql = "SELECT id, codigo, nombre, ubicacion, direccion, horario FROM sucursal ORDER BY id";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Sucursal s = new Sucursal();
				s.setId(rs.getInt("id"));
				s.setCodigo(rs.getString("codigo"));
				s.setNombre(rs.getString("nombre"));
				s.setUbicacion(rs.getString("ubicacion"));
				s.setDireccion(rs.getString("direccion"));
				s.setHorario(rs.getString("horario"));
				lista.add(s);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}
}
