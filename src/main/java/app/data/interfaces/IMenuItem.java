package app.data.interfaces;

import app.modelos.MenuItem;

public interface IMenuItem extends ICRUD<MenuItem> {
	public boolean actualizarPrecio(int id, double precio);
}
