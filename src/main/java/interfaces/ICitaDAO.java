package interfaces;

import entidades.Cita;
import java.time.LocalDate;
import java.util.List;

public interface ICitaDAO {
	List<Cita> listar();

	Cita obtener(int id);

	int insertar(Cita c);

	void actualizar(Cita c);

	void eliminar(int id);

	List<Cita> listarPorMedicoRango(int idMedico, LocalDate desde, LocalDate hasta);
}
