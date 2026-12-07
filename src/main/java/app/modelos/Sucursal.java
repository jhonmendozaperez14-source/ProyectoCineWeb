package app.modelos;

public class Sucursal {
	private int id;
	private String codigo;
	private String nombre;
	private String ubicacion;
	private String direccion;
	private String horario;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public String getCodigo() { return codigo; }
	public void setCodigo(String codigo) { this.codigo = codigo; }
	public String getNombre() { return nombre; }
	public void setNombre(String nombre) { this.nombre = nombre; }
	public String getUbicacion() { return ubicacion; }
	public void setUbicacion(String ubicacion) { this.ubicacion = ubicacion; }
	public String getDireccion() { return direccion; }
	public void setDireccion(String direccion) { this.direccion = direccion; }
	public String getHorario() { return horario; }
	public void setHorario(String horario) { this.horario = horario; }
}
