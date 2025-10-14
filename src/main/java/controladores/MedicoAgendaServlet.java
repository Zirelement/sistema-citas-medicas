package controladores;

import entidades.Cita;
import entidades.Medico;
import entidades.Paciente;
import fabrica.DAOFactory;
import interfaces.ICitaDAO;
import interfaces.IMedicoDAO;
import interfaces.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;
import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;

@WebServlet("/medico/agenda")
public class MedicoAgendaServlet extends HttpServlet {

	private final ICitaDAO citaDAO = DAOFactory.getInstance().getCitaDAO();
	private final IMedicoDAO medicoDAO = DAOFactory.getInstance().getMedicoDAO();
	private final IPacienteDAO pacienteDAO = DAOFactory.getInstance().getPacienteDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession ses = req.getSession(false);
		String ctx = req.getContextPath();

		if (ses == null || !"MEDICO".equalsIgnoreCase((String) ses.getAttribute("rol"))) {
			resp.sendRedirect(ctx + "/");
			return;
		}

		Integer idEsp = (Integer) ses.getAttribute("idEspecialidad");
		String nomEsp = (String) ses.getAttribute("especialidadNombre");

		if (idEsp == null) {

			resp.sendRedirect(ctx + "/dashboard");
			return;
		}

		List<Cita> todas = citaDAO.listar();
		Map<Integer, Medico> medById = medicoDAO.listar().stream()
				.collect(Collectors.toMap(Medico::getIdMedico, Function.identity()));
		Map<Integer, Paciente> pacById = pacienteDAO.listar().stream()
				.collect(Collectors.toMap(Paciente::getIdPaciente, Function.identity()));

		List<Cita> deEsp = todas.stream().filter(c -> {
			Medico m = medById.get(c.getIdMedico());
			return (m != null && Objects.equals(m.getIdEspecialidad(), idEsp));
		}).collect(Collectors.toList());

		LocalDate hoy = LocalDate.now();

		List<Cita> proximas = deEsp.stream().filter(c -> !"ATENDIDA".equalsIgnoreCase(c.getEstado()))
				.sorted(Comparator.comparing(Cita::getFecha).thenComparing(Cita::getHora)).collect(Collectors.toList());

		List<Cita> historial = deEsp.stream().filter(c -> "ATENDIDA".equalsIgnoreCase(c.getEstado()))
				.sorted(Comparator.comparing(Cita::getFecha).reversed().thenComparing(Cita::getHora).reversed())
				.collect(Collectors.toList());

		req.setAttribute("especialidadNombre", nomEsp);
		req.setAttribute("proximas", proximas);
		req.setAttribute("historial", historial);
		req.setAttribute("medById", medById);
		req.setAttribute("pacById", pacById);

		req.getRequestDispatcher("/WEB-INF/views/medico/medico_agenda.jsp").forward(req, resp);
	}
}
