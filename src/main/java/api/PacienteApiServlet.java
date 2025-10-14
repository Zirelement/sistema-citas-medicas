package api;

import entidades.Paciente;
import fabrica.DAOFactory;
import interfaces.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/api/paciente")
public class PacienteApiServlet extends HttpServlet {
	private final IPacienteDAO dao = DAOFactory.getInstance().getPacienteDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		resp.setCharacterEncoding("UTF-8");
		resp.setContentType("application/json;charset=UTF-8");

		String dni = req.getParameter("dni");
		try (PrintWriter out = resp.getWriter()) {
			if (dni == null || dni.isBlank()) {
				out.print("{\"found\":false,\"msg\":\"dni requerido\"}");
				return;
			}

			Paciente p = dao.obtenerPorDni(dni.trim());
			if (p == null) {
				out.print("{\"found\":false}");
				return;
			}

			out.print("{" + "\"found\":true," + "\"idPaciente\":" + p.getIdPaciente() + "," + "\"dni\":\""
					+ esc(p.getDni()) + "\"," + "\"nombres\":\"" + esc(p.getNombres()) + "\"," + "\"apellidos\":\""
					+ esc(p.getApellidos()) + "\"," + "\"correo\":\"" + escEmpty(p.getCorreo()) + "\","
					+ "\"telefono\":\"" + escEmpty(p.getTelefono()) + "\"" + "}");
		}
	}

	private static String esc(String s) {
		if (s == null)
			return "";
		return s.replace("\\", "\\\\").replace("\"", "\\\"");
	}

	private static String escEmpty(String s) {
		return esc(s == null ? "" : s);
	}
}
