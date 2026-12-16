package app.data.interfaces;

import java.util.List;
import app.modelos.Boleto;

public interface IBoleto extends ICRUD<Boleto> {
	public List<Boleto> obtenerPorUsuario(String usuarioNombre);
}