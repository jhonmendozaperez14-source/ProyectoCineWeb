package app.data.interfaces;

import java.util.List;

public interface ICRUD<Tipo> {
	public int registrar(Tipo tipo);
	public Tipo buscarPorId(int id);
	public boolean actualizar(Tipo tipo);
	public boolean eliminarPorId(int id);
	public List<Tipo> obtenerTodo();
}
