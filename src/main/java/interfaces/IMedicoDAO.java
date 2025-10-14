package interfaces;

import entidades.Medico;
import java.util.List;

public interface IMedicoDAO {
	List<Medico> listar();

	Medico obtener(int id);

	int insertar(Medico m);

	void actualizar(Medico m);

	void eliminar(int id);
}
