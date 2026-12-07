package app.modelos;

public class Pelicula {
	private int id;
	private String codigo;
	private String titulo;
	private String rating;
	private String genero;
	private String imagen;
	private String descripcion;
	private double precioBase;
	private String textoBoton;
	private String trailerUrl;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public String getCodigo() { return codigo; }
	public void setCodigo(String codigo) { this.codigo = codigo; }
	public String getTitulo() { return titulo; }
	public void setTitulo(String titulo) { this.titulo = titulo; }
	public String getRating() { return rating; }
	public void setRating(String rating) { this.rating = rating; }
	public String getGenero() { return genero; }
	public void setGenero(String genero) { this.genero = genero; }
	public String getImagen() { return imagen; }
	public void setImagen(String imagen) { this.imagen = imagen; }
	public String getDescripcion() { return descripcion; }
	public void setDescripcion(String descripcion) { this.descripcion = descripcion; }
	public double getPrecioBase() { return precioBase; }
	public void setPrecioBase(double precioBase) { this.precioBase = precioBase; }
	public String getTextoBoton() { return textoBoton; }
	public void setTextoBoton(String textoBoton) { this.textoBoton = textoBoton; }
	public String getTrailerUrl() { return trailerUrl; }
	public void setTrailerUrl(String trailerUrl) { this.trailerUrl = trailerUrl; }
}
