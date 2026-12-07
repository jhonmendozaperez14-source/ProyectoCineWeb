package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import app.data.interfaces.IUsuario;
import app.modelos.Usuario;
import app.utils.Mysql;

public class UsuarioDAO implements IUsuario {

	@Override
	public Usuario iniciarSesion(String usuario, String clave) {
		Usuario u = null;
		String sql = "SELECT id, usuario, clave, rol FROM usuario WHERE usuario = ? AND clave = ?";
		try (Connection cnx = Mysql.obtenerConexion();
		     PreparedStatement ps = cnx.prepareStatement(sql)) {
			ps.setString(1, usuario);
			ps.setString(2, clave);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					u = new Usuario();
					u.setId(rs.getInt("id"));
					u.setUsuario(rs.getString("usuario"));
					u.setClave(rs.getString("clave"));
					u.setRol(rs.getString("rol"));
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public boolean registrarCliente(String usuario, String clave) {
		String checkSql = "SELECT id FROM usuario WHERE usuario = ?";
		String insertSql = "INSERT INTO usuario (usuario, clave, rol) VALUES (?, ?, 'CLIENTE')";
		try (Connection cnx = Mysql.obtenerConexion()) {
			try (PreparedStatement psCheck = cnx.prepareStatement(checkSql)) {
				psCheck.setString(1, usuario);
				try (ResultSet rs = psCheck.executeQuery()) {
					if (rs.next()) return false;
				}
			}
			try (PreparedStatement psIns = cnx.prepareStatement(insertSql)) {
				psIns.setString(1, usuario);
				psIns.setString(2, clave);
				return psIns.executeUpdate() == 1;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
