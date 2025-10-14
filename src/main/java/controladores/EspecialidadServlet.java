package controladores;

import entidades.Especialidad;
import fabrica.DAOFactory;
import interfaces.IEspecialidadDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet("/especialidad")
public class EspecialidadServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final IEspecialidadDAO dao = DAOFactory.getInstance().getEspecialidadDAO();

	private static String param(HttpServletRequest req, String name, String def) {
		String v = req.getParameter(name);
		return (v == null) ? def : v.trim();
	}

	private static int intParam(HttpServletRequest req, String name) {
		return Integer.parseInt(req.getParameter(name));
	}

	private static final String BASE = "/WEB-INF/views/especialidad/";
	private static final String V_LISTA = BASE + "especialidad_lista.jsp";
	private static final String V_NUEVO = BASE + "especialidad_nuevo.jsp";
	private static final String V_EDITAR = BASE + "especialidad_editar.jsp";

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding(StandardCharsets.UTF_8.name());
		String ctx = req.getContextPath();
		String accion = param(req, "accion", "listar");

		try {
			switch (accion) {

			case "nuevo": {

				req.getRequestDispatcher(V_NUEVO).forward(req, resp);
				break;
			}

			case "editar": {
				int id = intParam(req, "id");

				Especialidad encontrada = null;
				List<Especialidad> todas = dao.listar();
				for (Especialidad e : todas) {
					if (e.getIdEspecialidad() == id) {
						encontrada = e;
						break;
					}
				}

				if (encontrada == null) {
					resp.sendRedirect(ctx + "/especialidad?accion=listar");
					return;
				}

				req.setAttribute("especialidad", encontrada);
				req.getRequestDispatcher(V_EDITAR).forward(req, resp);
				break;
			}

			case "delete": {
				int id = intParam(req, "id");
				dao.eliminar(id);
				resp.sendRedirect(ctx + "/especialidad?accion=listar");
				break;
			}

			case "listar":
			default: {
				req.setAttribute("lista", dao.listar());
				req.getRequestDispatcher(V_LISTA).forward(req, resp);
				break;
			}
			}

		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher(V_LISTA).forward(req, resp);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding(StandardCharsets.UTF_8.name());
		String ctx = req.getContextPath();

		String action = param(req, "action", param(req, "accion", ""));

		try {
			if ("insert".equalsIgnoreCase(action)) {
				Especialidad e = new Especialidad();
				e.setNombre(req.getParameter("nombre"));
				dao.insertar(e);

			} else if ("update".equalsIgnoreCase(action)) {
				Especialidad e = new Especialidad();
				e.setIdEspecialidad(Integer.parseInt(req.getParameter("id")));
				e.setNombre(req.getParameter("nombre"));
				dao.actualizar(e);

			} else if ("delete".equalsIgnoreCase(action)) {
				dao.eliminar(Integer.parseInt(req.getParameter("id")));
			}

			resp.sendRedirect(ctx + "/especialidad?accion=listar");

		} catch (RuntimeException ex) {
			req.setAttribute("error", ex.getMessage());
			doGet(req, resp);
		}
	}
}
