package dao.mysql;

import db.MySQLConexion;
import entidades.Usuario;
import interfaces.IUsuarioDAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO implements IUsuarioDAO {

	private static final String SQL_LISTAR = "SELECT id_usuario, nombre_usuario, clave, rol FROM usuario ORDER BY id_usuario";

	private static final String SQL_OBTENER = "SELECT id_usuario, nombre_usuario, clave, rol FROM usuario WHERE id_usuario=?";

	private static final String SQL_INSERT = "INSERT INTO usuario (nombre_usuario, clave, rol) VALUES (?,?,?)";

	private static final String SQL_UPDATE = "UPDATE usuario SET nombre_usuario=?, clave=?, rol=? WHERE id_usuario=?";

	private static final String SQL_DELETE = "DELETE FROM usuario WHERE id_usuario=?";

	private static final String SQL_LOGIN = "SELECT id_usuario, nombre_usuario, clave, rol FROM usuario WHERE nombre_usuario=? AND clave=?";

	private Usuario map(ResultSet rs) throws SQLException {
		Usuario u = new Usuario();
		u.setIdUsuario(rs.getInt("id_usuario"));
		u.setNombreUsuario(rs.getString("nombre_usuario"));
		u.setClave(rs.getString("clave"));
		u.setRol(rs.getString("rol"));
		return u;
	}

	@Override
	public List<Usuario> listar() {
		List<Usuario> lista = new ArrayList<>();
		try (Connection cn = MySQLConexion.get();
				PreparedStatement ps = cn.prepareStatement(SQL_LISTAR);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next())
				lista.add(map(rs));
		} catch (SQLException e) {
			throw new RuntimeException("Error listando usuarios", e);
		}
		return lista;
	}

	@Override
	public Usuario obtener(int id) {
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(SQL_OBTENER)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return map(rs);
			}
		} catch (SQLException e) {
			throw new RuntimeException("Error obteniendo usuario id=" + id, e);
		}
		return null;
	}

	@Override
	public void insertar(Usuario u) {
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(SQL_INSERT)) {
			ps.setString(1, u.getNombreUsuario());
			ps.setString(2, u.getClave());
			ps.setString(3, u.getRol());
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Error insertando usuario", e);
		}
	}

	@Override
	public void actualizar(Usuario u) {
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(SQL_UPDATE)) {
			ps.setString(1, u.getNombreUsuario());
			ps.setString(2, u.getClave());
			ps.setString(3, u.getRol());
			ps.setInt(4, u.getIdUsuario());
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Error actualizando usuario", e);
		}
	}

	@Override
	public void eliminar(int id) {
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(SQL_DELETE)) {
			ps.setInt(1, id);
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Error eliminando usuario id=" + id, e);
		}
	}

	@Override
	public Usuario login(String nombreUsuario, String clave) {
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(SQL_LOGIN)) {
			ps.setString(1, nombreUsuario);
			ps.setString(2, clave);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return map(rs);
			}
		} catch (SQLException e) {
			throw new RuntimeException("Error en login", e);
		}
		return null;
	}
}
