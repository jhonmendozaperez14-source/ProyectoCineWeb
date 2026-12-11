package app.utils;

import java.sql.Connection;
import java.sql.DriverManager;

public class Mysql {
	public static Connection obtenerConexion() {
		String url = "jdbc:mysql://127.0.0.1:3306/luxury_cinema";
		String usuario = "root";
		String clave = "MySQL"; // Cambia si tu MySQL usa otra clave o ""
		Connection cn = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			cn = DriverManager.getConnection(url, usuario, clave);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return cn;
	}
}
