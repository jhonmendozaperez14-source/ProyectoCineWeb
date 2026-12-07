package app.data.interfaces;

import app.modelos.Usuario;

public interface IUsuario {
	public Usuario iniciarSesion(String usuario, String clave);
	public boolean registrarCliente(String usuario, String clave);
}
