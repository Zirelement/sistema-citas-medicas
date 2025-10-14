package interfaces;

import entidades.Paciente;
import java.util.List;

public interface IPacienteDAO {

	List<Paciente> listar();

	Paciente obtener(int id);

	int insertar(Paciente p);

	void actualizar(Paciente p);

	void eliminar(int id);

	boolean existePorDni(String dni);

	Paciente obtenerPorDni(String dni);

}
