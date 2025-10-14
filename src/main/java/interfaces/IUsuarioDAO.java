package interfaces;

import entidades.Usuario;
import java.util.List;

public interface IUsuarioDAO {
	List<Usuario> listar();

	Usuario obtener(int id);

	void insertar(Usuario u);

	void actualizar(Usuario u);

	void eliminar(int id);

	Usuario login(String nombreUsuario, String clave);
}
