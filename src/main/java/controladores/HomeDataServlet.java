package controladores;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

import interfaces.IEspecialidadDAO;
import interfaces.IMedicoDAO;
import entidades.Especialidad;
import entidades.Medico;

import fabrica.DAOFactory;
import fabrica.MySqlDAOFactory;

@WebServlet("/home-data")
public class HomeDataServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private IEspecialidadDAO especialidadDAO;
	private IMedicoDAO medicoDAO;

	@Override
	public void init() {

		DAOFactory fabrica = new MySqlDAOFactory();
		this.especialidadDAO = fabrica.getEspecialidadDAO();
		this.medicoDAO = fabrica.getMedicoDAO();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {

			List<Especialidad> especialidades = especialidadDAO.listar();
			List<Medico> medicos = medicoDAO.listar();

			if (especialidades == null)
				especialidades = Collections.emptyList();
			if (medicos == null)
				medicos = Collections.emptyList();

			req.setAttribute("especialidades", especialidades);
			req.setAttribute("medicos", medicos);

		} catch (Exception e) {
			req.setAttribute("especialidades", Collections.emptyList());
			req.setAttribute("medicos", Collections.emptyList());
			req.setAttribute("homeError", e.getMessage());
		}

	}
}
