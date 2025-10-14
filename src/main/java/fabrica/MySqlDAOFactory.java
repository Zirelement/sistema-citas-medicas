package fabrica;

import dao.mysql.*;
import interfaces.*;

public class MySqlDAOFactory extends DAOFactory {

	@Override
	public IPacienteDAO getPacienteDAO() {
		return new PacienteDAO();
	}

	@Override
	public IMedicoDAO getMedicoDAO() {
		return new MedicoDAO();
	}

	@Override
	public IEspecialidadDAO getEspecialidadDAO() {
		return new EspecialidadDAO();
	}

	@Override
	public ICitaDAO getCitaDAO() {
		return new CitaDAO();
	}

	@Override
	public IUsuarioDAO getUsuarioDAO() {
		return new UsuarioDAO();
	}
}
