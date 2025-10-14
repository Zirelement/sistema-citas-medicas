package dao.mysql;

import db.MySQLConexion;
import entidades.Cita;
import interfaces.ICitaDAO;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class CitaDAO implements ICitaDAO {

	private static boolean hasColumn(ResultSet rs, String column) {
		try {
			ResultSetMetaData md = rs.getMetaData();
			int cols = md.getColumnCount();
			for (int i = 1; i <= cols; i++) {
				if (column.equalsIgnoreCase(md.getColumnLabel(i)) || column.equalsIgnoreCase(md.getColumnName(i))) {
					return true;
				}
			}
		} catch (SQLException ignored) {
		}
		return false;
	}

	@Override
	public List<Cita> listar() {
		List<Cita> out = new ArrayList<>();
		final String sql = "{ call sp_cita_listar() }";
		try (Connection cn = MySQLConexion.get();
				CallableStatement cs = cn.prepareCall(sql);
				ResultSet rs = cs.executeQuery()) {

			while (rs.next()) {
				Cita c = new Cita();

				c.setIdCita(rs.getInt("id_cita"));

				Date f = rs.getDate("fecha");
				if (f != null)
					c.setFecha(f.toLocalDate());

				Time h = rs.getTime("hora");
				if (h != null)
					c.setHora(h.toLocalTime());

				if (hasColumn(rs, "estado"))
					c.setEstado(rs.getString("estado"));

				if (hasColumn(rs, "id_paciente"))
					c.setIdPaciente(rs.getInt("id_paciente"));
				if (hasColumn(rs, "id_medico"))
					c.setIdMedico(rs.getInt("id_medico"));
				if (hasColumn(rs, "motivo"))
					c.setMotivo(rs.getString("motivo"));

				out.add(c);
			}
		} catch (SQLException e) {
			throw new RuntimeException("Error al listar citas", e);
		}
		return out;
	}

	@Override
	public Cita obtener(int id) {
		final String sql = "{ call sp_cita_obtener(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setInt(1, id);

			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					Cita c = new Cita();

					c.setIdCita(rs.getInt("id_cita"));

					if (hasColumn(rs, "id_paciente"))
						c.setIdPaciente(rs.getInt("id_paciente"));
					if (hasColumn(rs, "id_medico"))
						c.setIdMedico(rs.getInt("id_medico"));

					Date f = rs.getDate("fecha");
					if (f != null)
						c.setFecha(f.toLocalDate());

					Time h = rs.getTime("hora");
					if (h != null)
						c.setHora(h.toLocalTime());

					if (hasColumn(rs, "estado"))
						c.setEstado(rs.getString("estado"));
					if (hasColumn(rs, "motivo"))
						c.setMotivo(rs.getString("motivo"));

					return c;
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException("Error al obtener cita id=" + id, e);
		}
		return null;
	}

	@Override
	public int insertar(Cita c) {
		final String sql = "{ call sp_cita_insertar(?,?,?,?,?,?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setInt(1, c.getIdPaciente());
			cs.setInt(2, c.getIdMedico());
			cs.setDate(3, Date.valueOf(c.getFecha()));
			cs.setTime(4, Time.valueOf(c.getHora()));

			if (c.getEstado() == null || c.getEstado().trim().isEmpty()) {
				cs.setNull(5, Types.VARCHAR);
			} else {
				cs.setString(5, c.getEstado());
			}

			cs.setString(6, c.getMotivo());
			cs.registerOutParameter(7, Types.INTEGER);

			cs.execute();
			return cs.getInt(7);

		} catch (SQLException e) {
			if (e.getErrorCode() == 1062) {
				throw new RuntimeException("Horario ocupado para ese médico.");
			}
			throw new RuntimeException("Error al insertar cita", e);
		}
	}

	@Override
	public void actualizar(Cita c) {
		final String sql = "{ call sp_cita_actualizar(?,?,?,?,?,?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setInt(1, c.getIdCita());
			cs.setInt(2, c.getIdPaciente());
			cs.setInt(3, c.getIdMedico());
			cs.setDate(4, Date.valueOf(c.getFecha()));
			cs.setTime(5, Time.valueOf(c.getHora()));

			if (c.getEstado() == null || c.getEstado().trim().isEmpty()) {
				cs.setNull(6, Types.VARCHAR);
			} else {
				cs.setString(6, c.getEstado());
			}

			cs.setString(7, c.getMotivo());
			cs.execute();

		} catch (SQLException e) {
			throw new RuntimeException("Error al actualizar cita", e);
		}
	}

	@Override
	public void eliminar(int id) {
		final String sql = "{ call sp_cita_eliminar(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setInt(1, id);
			cs.execute();

		} catch (SQLException e) {
			throw new RuntimeException("Error al eliminar cita id=" + id, e);
		}
	}

	@Override
	public List<Cita> listarPorMedicoRango(int idMedico, LocalDate desde, LocalDate hasta) {
		List<Cita> out = new ArrayList<>();
		final String sql = "{ call sp_cita_listar_por_medico_rango(?,?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {

			cs.setInt(1, idMedico);
			cs.setDate(2, Date.valueOf(desde));
			cs.setDate(3, Date.valueOf(hasta));

			try (ResultSet rs = cs.executeQuery()) {
				while (rs.next()) {
					Cita c = new Cita();

					c.setIdCita(rs.getInt("id_cita"));

					if (hasColumn(rs, "id_paciente"))
						c.setIdPaciente(rs.getInt("id_paciente"));
					if (hasColumn(rs, "id_medico"))
						c.setIdMedico(rs.getInt("id_medico"));

					Date f = rs.getDate("fecha");
					if (f != null)
						c.setFecha(f.toLocalDate());

					Time h = rs.getTime("hora");
					if (h != null)
						c.setHora(h.toLocalTime());

					if (hasColumn(rs, "estado"))
						c.setEstado(rs.getString("estado"));
					if (hasColumn(rs, "motivo"))
						c.setMotivo(rs.getString("motivo"));

					out.add(c);
				}
			}

		} catch (SQLException e) {
			throw new RuntimeException("Error al listar citas por médico en rango", e);
		}
		return out;
	}
}
