package controladores;

import entidades.Paciente;
import fabrica.DAOFactory;
import interfaces.IPacienteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

@WebServlet("/registro-paciente")
public class RegistroPacienteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	private final IPacienteDAO dao = DAOFactory.getInstance().getPacienteDAO();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding(StandardCharsets.UTF_8.name());
		String ctx = req.getContextPath();

		Paciente p = new Paciente();
		p.setDni(req.getParameter("dni"));
		p.setNombres(req.getParameter("nombres"));
		p.setApellidos(req.getParameter("apellidos"));
		p.setCorreo(req.getParameter("correo"));
		p.setTelefono(req.getParameter("telefono"));

		try {
			dao.insertar(p);

			resp.sendRedirect(ctx + "/?registro=ok");

		} catch (RuntimeException ex) {
			String msg = ex.getMessage() == null ? "" : ex.getMessage();

			if (msg.contains("DUPLICATE_DNI")) {

				req.setAttribute("errorRegistro", "El DNI " + p.getDni()
						+ " ya está registrado. Si ya eres paciente, puedes agendar tu cita directamente.");
				req.getRequestDispatcher("/index.jsp").forward(req, resp);
			} else {
				req.setAttribute("errorRegistro", "No pudimos completar el registro: " + ex.getMessage());
				req.getRequestDispatcher("/index.jsp").forward(req, resp);
			}
		}
	}
}
