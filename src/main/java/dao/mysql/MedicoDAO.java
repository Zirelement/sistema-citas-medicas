package dao.mysql;

import db.MySQLConexion;
import entidades.Medico;
import interfaces.IMedicoDAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedicoDAO implements IMedicoDAO {

	@Override
	public List<Medico> listar() {
		List<Medico> out = new ArrayList<>();
		String sql = "{ call sp_medico_listar() }";
		try (Connection cn = MySQLConexion.get();
				CallableStatement cs = cn.prepareCall(sql);
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				Medico m = new Medico();
				m.setIdMedico(rs.getInt("id_medico"));
				m.setDni(rs.getString("dni"));
				m.setNombres(rs.getString("nombres"));
				m.setApellidos(rs.getString("apellidos"));
				m.setCorreo(rs.getString("correo"));
				m.setTelefono(rs.getString("telefono"));
				m.setIdEspecialidad(rs.getInt("id_especialidad"));
				try {
					m.setNombreEspecialidad(rs.getString("nombre_especialidad"));
				} catch (SQLException ignore) {
				}
				out.add(m);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return out;
	}

	@Override
	public Medico obtener(int id) {
		String sql = "{ call sp_medico_obtener(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					Medico m = new Medico();
					m.setIdMedico(rs.getInt("id_medico"));
					m.setDni(rs.getString("dni"));
					m.setNombres(rs.getString("nombres"));
					m.setApellidos(rs.getString("apellidos"));
					m.setCorreo(rs.getString("correo"));
					m.setTelefono(rs.getString("telefono"));
					m.setIdEspecialidad(rs.getInt("id_especialidad"));
					return m;
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return null;
	}

	@Override
	public int insertar(Medico m) {

		String sql = "{ call sp_medico_insertar(?,?,?,?,?, ?, ?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setString(1, m.getDni());
			cs.setString(2, m.getNombres());
			cs.setString(3, m.getApellidos());
			cs.setInt(4, m.getIdEspecialidad());
			cs.setString(5, m.getCorreo());
			cs.setString(6, m.getTelefono());
			cs.registerOutParameter(7, Types.INTEGER);
			cs.execute();
			return cs.getInt(7);
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	@Override
	public void actualizar(Medico m) {
		String sql = "{ call sp_medico_actualizar(?,?,?,?,?,?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, m.getIdMedico());
			cs.setString(2, m.getDni());
			cs.setString(3, m.getNombres());
			cs.setString(4, m.getApellidos());
			cs.setInt(5, m.getIdEspecialidad());
			cs.setString(6, m.getCorreo());
			cs.setString(7, m.getTelefono());
			cs.execute();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	@Override
	public void eliminar(int id) {
		String sql = "{ call sp_medico_eliminar(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			cs.execute();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}
