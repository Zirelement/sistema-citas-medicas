package dao.mysql;

import db.MySQLConexion;
import entidades.Especialidad;
import interfaces.IEspecialidadDAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EspecialidadDAO implements IEspecialidadDAO {

	@Override
	public List<Especialidad> listar() {
		List<Especialidad> out = new ArrayList<>();
		String sql = "{ call sp_especialidad_listar() }";
		try (Connection cn = MySQLConexion.get();
				CallableStatement cs = cn.prepareCall(sql);
				ResultSet rs = cs.executeQuery()) {
			while (rs.next()) {
				Especialidad e = new Especialidad();
				e.setIdEspecialidad(rs.getInt("id_especialidad"));
				e.setNombre(rs.getString("nombre"));
				out.add(e);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return out;
	}

	@Override
	public Especialidad obtener(int id) {
		String sql = "{ call sp_especialidad_obtener(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			try (ResultSet rs = cs.executeQuery()) {
				if (rs.next()) {
					Especialidad e = new Especialidad();
					e.setIdEspecialidad(rs.getInt("id_especialidad"));
					e.setNombre(rs.getString("nombre"));
					return e;
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return null;
	}

	@Override
	public int insertar(Especialidad e) {
		String sql = "{ call sp_especialidad_insertar(?,?) }"; //
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setString(1, e.getNombre());
			cs.registerOutParameter(2, Types.INTEGER);
			cs.execute();
			return cs.getInt(2);
		} catch (SQLException ex) {
			throw new RuntimeException(ex);
		}
	}

	@Override
	public void actualizar(Especialidad e) {
		String sql = "{ call sp_especialidad_actualizar(?,?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, e.getIdEspecialidad());
			cs.setString(2, e.getNombre());
			cs.execute();
		} catch (SQLException ex) {
			throw new RuntimeException(ex);
		}
	}

	@Override
	public void eliminar(int id) {
		String sql = "{ call sp_especialidad_eliminar(?) }";
		try (Connection cn = MySQLConexion.get(); CallableStatement cs = cn.prepareCall(sql)) {
			cs.setInt(1, id);
			cs.execute();
		} catch (SQLException ex) {
			throw new RuntimeException(ex);
		}
	}
}
