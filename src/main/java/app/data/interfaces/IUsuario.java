package app.data.interfaces;

import java.util.List;

import app.modelos.Usuario;

public interface IUsuario {
    Usuario iniciarSesion(String usuario, String clave);
    boolean registrarCliente(String usuario, String clave);

    // NUEVO: gestión de trabajadores
    boolean crearTrabajador(String usuario, String clave, String rol);
    boolean cambiarRol(int id, String rol);
    boolean eliminar(int id);
    List<Usuario> listar();
}