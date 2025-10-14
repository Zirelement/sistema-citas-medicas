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

@WebServlet("/paciente")
public class PacienteServlet extends HttpServlet {

	private final IPacienteDAO dao = DAOFactory.getInstance().getPacienteDAO();

	private static String param(HttpServletRequest req, String name, String def) {
		String v = req.getParameter(name);
		return (v == null) ? def : v.trim();
	}

	private static int intParam(HttpServletRequest req, String name) {
		return Integer.parseInt(req.getParameter(name));
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");
		final String ctx = req.getContextPath();
		final String accion = param(req, "accion", "listar");

		try {
			switch (accion) {
			case "nuevo": {
				req.getRequestDispatcher("/WEB-INF/views/paciente/paciente_nuevo.jsp").forward(req, resp);
				break;
			}
			case "editar": {
				int id = intParam(req, "id");
				Paciente p;
				try {

					p = dao.obtener(id);
				} catch (Throwable ignore) {

					p = dao.listar().stream().filter(x -> x.getIdPaciente() == id).findFirst().orElse(null);
				}
				if (p == null) {
					resp.sendRedirect(ctx + "/paciente?accion=listar");
					return;
				}
				req.setAttribute("paciente", p);
				req.getRequestDispatcher("/WEB-INF/views/paciente/paciente_editar.jsp").forward(req, resp);
				break;
			}
			case "listar":
			default: {
				req.setAttribute("lista", dao.listar());
				req.getRequestDispatcher("/WEB-INF/views/paciente/paciente_lista.jsp").forward(req, resp);
				break;
			}
			}
		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.setAttribute("lista", dao.listar());
			req.getRequestDispatcher("/WEB-INF/views/paciente/paciente_lista.jsp").forward(req, resp);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding("UTF-8");
		final String ctx = req.getContextPath();
		final String action = param(req, "action", "");

		try {
			if ("insert".equals(action)) {
				Paciente p = new Paciente();
				p.setDni(req.getParameter("dni"));
				p.setNombres(req.getParameter("nombres"));
				p.setApellidos(req.getParameter("apellidos"));
				p.setCorreo(req.getParameter("correo"));
				p.setTelefono(req.getParameter("telefono"));
				dao.insertar(p);

			} else if ("update".equals(action)) {
				Paciente p = new Paciente();
				p.setIdPaciente(intParam(req, "id"));
				p.setDni(req.getParameter("dni"));
				p.setNombres(req.getParameter("nombres"));
				p.setApellidos(req.getParameter("apellidos"));
				p.setCorreo(req.getParameter("correo"));
				p.setTelefono(req.getParameter("telefono"));
				dao.actualizar(p);

			} else if ("delete".equals(action)) {
				dao.eliminar(intParam(req, "id"));
			}

			resp.sendRedirect(ctx + "/paciente?accion=listar");

		} catch (RuntimeException ex) {
			req.setAttribute("error", ex.getMessage());
			doGet(req, resp);
		}
	}
}
