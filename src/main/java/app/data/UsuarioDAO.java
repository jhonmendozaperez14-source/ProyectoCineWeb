package app.data;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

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

    // Reconstruido a partir del .class (no se pudo decompilar exacto).
    // Hace lo mismo: si el usuario existe devuelve false, si no lo inserta como CLIENTE.
    @Override
    public boolean registrarCliente(String usuario, String clave) {
        String checkSql = "SELECT id FROM usuario WHERE usuario = ?";
        String insertSql = "INSERT INTO usuario (usuario, clave, rol) VALUES (?, ?, 'CLIENTE')";
        try (Connection cnx = Mysql.obtenerConexion()) {
            try (PreparedStatement ps = cnx.prepareStatement(checkSql)) {
                ps.setString(1, usuario);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        return false;
                    }
                }
            }
            try (PreparedStatement ps = cnx.prepareStatement(insertSql)) {
                ps.setString(1, usuario);
                ps.setString(2, clave);
                return ps.executeUpdate() > 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // ===================== NUEVO =====================

    @Override
    public boolean crearTrabajador(String usuario, String clave, String rol) {
        String sql = "INSERT INTO usuario (usuario, clave, rol) "
                   + "SELECT ?, ?, ? FROM DUAL "
                   + "WHERE NOT EXISTS (SELECT 1 FROM usuario WHERE usuario = ?)";
        try (Connection cn = Mysql.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, usuario);
            ps.setString(2, clave);
            ps.setString(3, rol);
            ps.setString(4, usuario);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean cambiarRol(int id, String rol) {
        String sql = "UPDATE usuario SET rol = ? WHERE id = ? AND rol NOT IN ('ADMIN', 'CLIENTE')";
        try (Connection cn = Mysql.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, rol);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Elimina un trabajador; nunca borra a un ADMIN ni a un CLIENTE.
    @Override
    public boolean eliminar(int id) {
        String sql = "DELETE FROM usuario WHERE id = ? AND rol NOT IN ('ADMIN', 'CLIENTE')";
        try (Connection cn = Mysql.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Usuario> listar() {
        List<Usuario> lista = new ArrayList<>();
        String sql = "SELECT id, usuario, rol FROM usuario WHERE rol <> 'CLIENTE' ORDER BY usuario";
        try (Connection cn = Mysql.obtenerConexion();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Usuario u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setUsuario(rs.getString("usuario"));
                u.setRol(rs.getString("rol"));
                lista.add(u);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }
}


