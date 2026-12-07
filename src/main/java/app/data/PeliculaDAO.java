package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import app.data.interfaces.IPelicula;
import app.modelos.Pelicula;
import app.utils.Mysql;

public class PeliculaDAO implements IPelicula {

	@Override
	public int registrar(Pelicula p) {
		int idGenerado = -1;
		String sql = "INSERT INTO pelicula (codigo, titulo, rating, genero, imagen, descripcion, precio_base, texto_boton, trailer_url) VALUES (?, ?, ?, ?, ?, ?, ?, 'ENTRADAS', ?)";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, p.getCodigo());
			ps.setString(2, p.getTitulo());
			ps.setString(3, p.getRating());
			ps.setString(4, p.getGenero());
			ps.setString(5, p.getImagen());
			ps.setString(6, p.getDescripcion());
			ps.setDouble(7, p.getPrecioBase());
			ps.setString(8, p.getTrailerUrl());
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
	public Pelicula buscarPorId(int id) {
		return null;
	}

	@Override
	public Pelicula buscarPorCodigo(String codigo) {
		Pelicula p = null;
		String sql = "SELECT id, codigo, titulo, rating, genero, imagen, descripcion, precio_base, texto_boton, trailer_url FROM pelicula WHERE codigo = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setString(1, codigo);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					p = mapear(rs);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return p;
	}

	@Override
	public boolean actualizar(Pelicula p) {
		return actualizarPrecio(p.getId(), p.getPrecioBase());
	}

	@Override
	public boolean actualizarPrecio(int id, double precioBase) {
		String sql = "UPDATE pelicula SET precio_base = ? WHERE id = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setDouble(1, precioBase);
			ps.setInt(2, id);
			return ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean eliminarPorId(int id) {
		String sql = "DELETE FROM pelicula WHERE id = ?";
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
	public List<Pelicula> obtenerTodo() {
		List<Pelicula> lista = new ArrayList<>();
		String sql = "SELECT id, codigo, titulo, rating, genero, imagen, descripcion, precio_base, texto_boton, trailer_url FROM pelicula ORDER BY id";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				lista.add(mapear(rs));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	private Pelicula mapear(ResultSet rs) throws Exception {
		Pelicula p = new Pelicula();
		p.setId(rs.getInt("id"));
		p.setCodigo(rs.getString("codigo"));
		p.setTitulo(rs.getString("titulo"));
		p.setRating(rs.getString("rating"));
		p.setGenero(rs.getString("genero"));
		p.setImagen(rs.getString("imagen"));
		p.setDescripcion(rs.getString("descripcion"));
		p.setPrecioBase(rs.getDouble("precio_base"));
		p.setTextoBoton(rs.getString("texto_boton"));
		p.setTrailerUrl(rs.getString("trailer_url"));
		return p;
	}
}
