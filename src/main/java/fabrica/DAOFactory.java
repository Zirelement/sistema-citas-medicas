package fabrica;

import interfaces.*;

public abstract class DAOFactory {

	public static DAOFactory getInstance() {
		return new MySqlDAOFactory();
	}

	public abstract IPacienteDAO getPacienteDAO();

	public abstract IMedicoDAO getMedicoDAO();

	public abstract IEspecialidadDAO getEspecialidadDAO();

	public abstract ICitaDAO getCitaDAO();

	public abstract IUsuarioDAO getUsuarioDAO();
}
