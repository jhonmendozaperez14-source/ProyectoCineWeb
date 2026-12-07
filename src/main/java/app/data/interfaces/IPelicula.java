package app.data.interfaces;

import app.modelos.Pelicula;

public interface IPelicula extends ICRUD<Pelicula> {
	public Pelicula buscarPorCodigo(String codigo);
	public boolean actualizarPrecio(int id, double precioBase);
}
