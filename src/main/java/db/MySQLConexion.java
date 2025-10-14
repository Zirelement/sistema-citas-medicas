package db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class MySQLConexion {

	private static final String URL = "jdbc:mysql://localhost:3306/gestion_citas?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
	private static final String USER = "root";
	private static final String PASS = "1234";

	static {
		try {

			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("No se encontró el driver MySQL en el classpath", e);
		}
	}

	public static Connection get() throws SQLException {
		return DriverManager.getConnection(URL, USER, PASS);
	}

	public static Connection getConnection() throws SQLException {
		return get();
	}

	private MySQLConexion() {
	}
}
