package interfaces;

import entidades.Especialidad;
import java.util.List;

public interface IEspecialidadDAO {
	List<Especialidad> listar();

	Especialidad obtener(int id);

	int insertar(Especialidad e);

	void actualizar(Especialidad e);

	void eliminar(int id);
}
