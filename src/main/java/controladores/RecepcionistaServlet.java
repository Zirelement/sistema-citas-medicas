package controladores;

import entidades.Cita;
import entidades.Medico;
import entidades.Paciente;
import entidades.Especialidad;
import fabrica.DAOFactory;
import interfaces.ICitaDAO;
import interfaces.IMedicoDAO;
import interfaces.IPacienteDAO;
import interfaces.IEspecialidadDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/recepcionista")
public class RecepcionistaServlet extends HttpServlet {

	private final ICitaDAO citaDAO = DAOFactory.getInstance().getCitaDAO();
	private final IPacienteDAO pacienteDAO = DAOFactory.getInstance().getPacienteDAO();
	private final IMedicoDAO medicoDAO = DAOFactory.getInstance().getMedicoDAO();
	private final IEspecialidadDAO espDAO = DAOFactory.getInstance().getEspecialidadDAO();

	// Helpers
	private static String p(HttpServletRequest r, String n, String d) {
		String v = r.getParameter(n);
		return v == null ? d : v.trim();
	}

	private static int pi(HttpServletRequest r, String n) {
		return Integer.parseInt(r.getParameter(n));
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");

		List<Cita> citas = citaDAO.listar();
		List<Paciente> pacientes = pacienteDAO.listar();
		List<Medico> medicos = medicoDAO.listar();
		List<Especialidad> especialidades = espDAO.listar();

		Map<Integer, Paciente> pacById = pacientes.stream().collect(Collectors.toMap(Paciente::getIdPaciente, x -> x));
		Map<Integer, Medico> medById = medicos.stream().collect(Collectors.toMap(Medico::getIdMedico, x -> x));
		Map<Integer, String> espById = especialidades.stream()
				.collect(Collectors.toMap(Especialidad::getIdEspecialidad, Especialidad::getNombre));

		Map<String, Long> resumenEstados = citas.stream().collect(
				Collectors.groupingBy(c -> Optional.ofNullable(c.getEstado()).orElse(""), Collectors.counting()));

		req.setAttribute("citas", citas);
		req.setAttribute("pacientes", pacientes);
		req.setAttribute("medicos", medicos);
		req.setAttribute("especialidades", especialidades);

		req.setAttribute("pacById", pacById);
		req.setAttribute("medById", medById);
		req.setAttribute("espById", espById);
		req.setAttribute("resumenEstados", resumenEstados);

		req.getRequestDispatcher("/WEB-INF/views/recepcionista/recepcionista_panel.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");
		String ctx = req.getContextPath();
		String action = p(req, "action", "");

		try {
			if ("insert".equals(action)) {
				Cita c = new Cita();
				c.setIdPaciente(pi(req, "idPaciente"));
				c.setIdMedico(pi(req, "idMedico"));
				c.setFecha(LocalDate.parse(p(req, "fecha", "")));
				c.setHora(LocalTime.parse(p(req, "hora", "")));
				c.setEstado(p(req, "estado", "PROGRAMADA"));
				c.setMotivo(p(req, "motivo", ""));
				citaDAO.insertar(c);

			} else if ("update".equals(action)) {
				Cita c = new Cita();
				c.setIdCita(pi(req, "id"));
				c.setIdPaciente(pi(req, "idPaciente"));
				c.setIdMedico(pi(req, "idMedico"));
				c.setFecha(LocalDate.parse(p(req, "fecha", "")));
				c.setHora(LocalTime.parse(p(req, "hora", "")));
				c.setEstado(p(req, "estado", "PROGRAMADA"));
				c.setMotivo(p(req, "motivo", ""));
				citaDAO.actualizar(c);
			}

			resp.sendRedirect(ctx + "/recepcionista");

		} catch (RuntimeException ex) {
			req.setAttribute("error", ex.getMessage());
			doGet(req, resp);
		}
	}
}
