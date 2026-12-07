package app.modelos;

public class Boleto {
	private int id;
	private String codigoTicket;
	private String usuarioNombre;
	private String sucursalCodigo;
	private String sucursalNombre;
	private String peliculaCodigo;
	private String peliculaTitulo;
	private String horario;
	private int cantidad;
	private double precioUnitario;
	private double total;
	private String imagen;
	private String fechaCompra;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public String getCodigoTicket() { return codigoTicket; }
	public void setCodigoTicket(String codigoTicket) { this.codigoTicket = codigoTicket; }
	public String getUsuarioNombre() { return usuarioNombre; }
	public void setUsuarioNombre(String usuarioNombre) { this.usuarioNombre = usuarioNombre; }
	public String getSucursalCodigo() { return sucursalCodigo; }
	public void setSucursalCodigo(String sucursalCodigo) { this.sucursalCodigo = sucursalCodigo; }
	public String getSucursalNombre() { return sucursalNombre; }
	public void setSucursalNombre(String sucursalNombre) { this.sucursalNombre = sucursalNombre; }
	public String getPeliculaCodigo() { return peliculaCodigo; }
	public void setPeliculaCodigo(String peliculaCodigo) { this.peliculaCodigo = peliculaCodigo; }
	public String getPeliculaTitulo() { return peliculaTitulo; }
	public void setPeliculaTitulo(String peliculaTitulo) { this.peliculaTitulo = peliculaTitulo; }
	public String getHorario() { return horario; }
	public void setHorario(String horario) { this.horario = horario; }
	public int getCantidad() { return cantidad; }
	public void setCantidad(int cantidad) { this.cantidad = cantidad; }
	public double getPrecioUnitario() { return precioUnitario; }
	public void setPrecioUnitario(double precioUnitario) { this.precioUnitario = precioUnitario; }
	public double getTotal() { return total; }
	public void setTotal(double total) { this.total = total; }
	public String getImagen() { return imagen; }
	public void setImagen(String imagen) { this.imagen = imagen; }
	public String getFechaCompra() { return fechaCompra; }
	public void setFechaCompra(String fechaCompra) { this.fechaCompra = fechaCompra; }
}
