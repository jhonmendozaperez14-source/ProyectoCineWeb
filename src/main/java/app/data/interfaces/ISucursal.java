package app.data.interfaces;

import app.modelos.Sucursal;

public interface ISucursal extends ICRUD<Sucursal> {
	public Sucursal buscarPorCodigo(String codigo);
}
