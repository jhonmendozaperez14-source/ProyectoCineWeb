package app.modelos;

public class CarritoItem {
	private MenuItem item;
	private int cantidad;

	public CarritoItem() {
	}

	public CarritoItem(MenuItem item, int cantidad) {
		this.item = item;
		this.cantidad = cantidad;
	}

	public MenuItem getItem() {
		return item;
	}

	public void setItem(MenuItem item) {
		this.item = item;
	}

	public int getCantidad() {
		return cantidad;
	}

	public void setCantidad(int cantidad) {
		this.cantidad = cantidad;
	}

	public double getSubtotal() {
		return (item != null ? item.getPrecio() : 0.0) * cantidad;
	}
}