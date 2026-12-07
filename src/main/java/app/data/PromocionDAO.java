package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IPromocion;
import app.modelos.Promocion;
import app.utils.Mysql;

public class PromocionDAO implements IPromocion {

	@Override
	public int registrar(Promocion pr) {
		int idGenerado = -1;
		String sql = "INSERT INTO promocion (titulo, descripcion, categoria, ubicacion, descuento, tipo, vigencia, audiencia, codigo, icono, gradiente) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, pr.getTitulo());
			ps.setString(2, pr.getDescripcion());
			ps.setString(3, pr.getCategoria());
			ps.setString(4, pr.getUbicacion());
			ps.setString(5, pr.getDescuento());
			ps.setString(6, pr.getTipo());
			ps.setString(7, pr.getVigencia());
			ps.setString(8, pr.getAudiencia());
			ps.setString(9, pr.getCodigo());
			ps.setString(10, pr.getIcono());
			ps.setString(11, pr.getGradiente());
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

	@Override public Promocion buscarPorId(int id) { return null; }
	@Override public boolean actualizar(Promocion tipo) { return false; }

	@Override
	public boolean eliminarPorId(int id) {
		String sql = "DELETE FROM promocion WHERE id = ?";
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
	public List<Promocion> obtenerTodo() {
		return listarFiltrado("all", "all");
	}

	@Override
	public List<Promocion> listarFiltrado(String categoria, String ubicacion) {
		List<Promocion> lista = new ArrayList<>();
		StringBuilder sql = new StringBuilder(
			"SELECT id, titulo, descripcion, categoria, ubicacion, descuento, tipo, vigencia, audiencia, codigo, icono, gradiente FROM promocion WHERE 1=1"
		);
		List<String> params = new ArrayList<>();
		if (categoria != null && !categoria.isEmpty() && !"all".equals(categoria)) {
			sql.append(" AND categoria = ?");
			params.add(categoria);
		}
		if (ubicacion != null && !ubicacion.isEmpty() && !"all".equals(ubicacion)) {
			sql.append(" AND ubicacion = ?");
			params.add(ubicacion);
		}
		sql.append(" ORDER BY id");

		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql.toString())) {
			for (int i = 0; i < params.size(); i++) {
				ps.setString(i + 1, params.get(i));
			}
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Promocion pr = new Promocion();
					pr.setId(rs.getInt("id"));
					pr.setTitulo(rs.getString("titulo"));
					pr.setDescripcion(rs.getString("descripcion"));
					pr.setCategoria(rs.getString("categoria"));
					pr.setUbicacion(rs.getString("ubicacion"));
					pr.setDescuento(rs.getString("descuento"));
					pr.setTipo(rs.getString("tipo"));
					pr.setVigencia(rs.getString("vigencia"));
					pr.setAudiencia(rs.getString("audiencia"));
					pr.setCodigo(rs.getString("codigo"));
					pr.setIcono(rs.getString("icono"));
					pr.setGradiente(rs.getString("gradiente"));
					lista.add(pr);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}
}
