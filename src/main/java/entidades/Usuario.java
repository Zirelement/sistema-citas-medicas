package entidades;

public class Usuario {

	private int idUsuario;
	private String nombreUsuario;
	private String clave;
	private String rol; // rol (ADMIN | MEDICO | RECEPCIONISTA)

	public int getIdUsuario() {
		return idUsuario;
	}

	public void setIdUsuario(int idUsuario) {
		this.idUsuario = idUsuario;
	}

	public String getNombreUsuario() {
		return nombreUsuario;
	}

	public void setNombreUsuario(String nombreUsuario) {
		this.nombreUsuario = nombreUsuario;
	}

	public String getClave() {
		return clave;
	}

	public void setClave(String clave) {
		this.clave = clave;
	}

	public String getRol() {
		return rol;
	}

	public void setRol(String rol) {
		this.rol = rol;
	}

	@Override
	public String toString() {
		return "Usuario{idUsuario=" + idUsuario + ", nombreUsuario='" + nombreUsuario + '\'' + ", rol='" + rol + '\''
				+ '}';
	}
}
