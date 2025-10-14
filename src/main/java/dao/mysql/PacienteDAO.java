package dao.mysql;

import db.MySQLConexion;
import entidades.Paciente;
import interfaces.IPacienteDAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PacienteDAO implements IPacienteDAO {

	private boolean dniExiste(Connection cn, String dni) throws SQLException {
		final String sql = "SELECT 1 FROM paciente WHERE dni=? LIMIT 1";
		try (PreparedStatement ps = cn.prepareStatement(sql)) {
			ps.setString(1, dni);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		}
	}

	/** Marca para distinguir duplicado de DNI en el servlet */
	private static final String DUPLICATE_DNI_MARK = "DUPLICATE_DNI";

	@Override
	public List<Paciente> listar() {
		List<Paciente> out = new ArrayList<>();
		String sql = "{ call sp_paciente_listar() }";
		try (Connection cn = MySQLConexion.get();
				CallableStatement cs = cn.prepareCall(sql);
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				Paciente p = new Paciente();
				p.setIdPaciente(rs.getInt("id_paciente"));
				p.setDni(rs.getString("dni"));
				p.setNombres(rs.getString("nombres"));
				p.setApellidos(rs.getString("apellidos"));
				p.setCorreo(rs.getString("correo"));
				p.setTelefono(rs.getString("telefono"));
				Timestamp ts = rs.getTimestamp("fecha_registro");
				if (ts != null)
					p.setFechaRegistro(ts.toLocalDateTime());
				out.add(p);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return out;
	}

	@Override
	public Paciente obtener(int id) {
		String sql = "{ call sp_paciente_obtener(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					Paciente p = new Paciente();
					p.setIdPaciente(rs.getInt("id_paciente"));
					p.setDni(rs.getString("dni"));
					p.setNombres(rs.getString("nombres"));
					p.setApellidos(rs.getString("apellidos"));
					p.setCorreo(rs.getString("correo"));
					p.setTelefono(rs.getString("telefono"));
					Timestamp ts = rs.getTimestamp("fecha_registro");
					if (ts != null)
						p.setFechaRegistro(ts.toLocalDateTime());
					return p;
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return null;
	}

	@Override
	public int insertar(Paciente p) {
		String sql = "{ call sp_paciente_insertar(?,?,?,?,?,?) }";
		try (Connection cn = MySQLConexion.get()) {

			if (dniExiste(cn, p.getDni())) {
				throw new RuntimeException(DUPLICATE_DNI_MARK);
			}

			try (CallableStatement cs = cn.prepareCall(sql)) {
				cs.setString(1, p.getDni());
				cs.setString(2, p.getNombres());
				cs.setString(3, p.getApellidos());
				cs.setString(4, p.getCorreo());
				cs.setString(5, p.getTelefono());
				cs.registerOutParameter(6, Types.INTEGER);
				cs.execute();
				return cs.getInt(6);
			}

		} catch (SQLException e) {

			if (e instanceof SQLIntegrityConstraintViolationException || "23000".equals(e.getSQLState())
					|| (e.getMessage() != null && e.getMessage().toLowerCase().contains("duplicate"))) {
				throw new RuntimeException(DUPLICATE_DNI_MARK, e);
			}
			throw new RuntimeException(e);
		}
	}

	@Override
	public void actualizar(Paciente p) {
		String sql = "{ call sp_paciente_actualizar(?,?,?,?,?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, p.getIdPaciente());
			cs.setString(2, p.getDni());
			cs.setString(3, p.getNombres());
			cs.setString(4, p.getApellidos());
			cs.setString(5, p.getCorreo());
			cs.setString(6, p.getTelefono());
			cs.execute();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	@Override
	public void eliminar(int id) {
		String sql = "{ call sp_paciente_eliminar(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			cs.execute();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	@Override
	public boolean existePorDni(String dni) {
		try (Connection cn = MySQLConexion.get()) {
			return dniExiste(cn, dni);
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	@Override
	public Paciente obtenerPorDni(String dni) {
		final String sql = "SELECT id_paciente, dni, nombres, apellidos, correo, telefono, fecha_registro "
				+ "FROM paciente WHERE dni=? LIMIT 1";
		try (Connection cn = MySQLConexion.get(); PreparedStatement ps = cn.prepareStatement(sql)) {
			ps.setString(1, dni);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Paciente p = new Paciente();
					p.setIdPaciente(rs.getInt("id_paciente"));
					p.setDni(rs.getString("dni"));
					p.setNombres(rs.getString("nombres"));
					p.setApellidos(rs.getString("apellidos"));
					p.setCorreo(rs.getString("correo"));
					p.setTelefono(rs.getString("telefono"));
					Timestamp ts = rs.getTimestamp("fecha_registro");
					if (ts != null)
						p.setFechaRegistro(ts.toLocalDateTime());
					return p;
				}
				return null;
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}
