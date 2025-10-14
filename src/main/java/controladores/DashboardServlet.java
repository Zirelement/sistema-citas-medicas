package controladores;

import fabrica.DAOFactory;
import interfaces.IEspecialidadDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private final IEspecialidadDAO espDAO = DAOFactory.getInstance().getEspecialidadDAO();

	private static String norm(String rol) {
		if (rol == null)
			return "";
		rol = rol.trim().toUpperCase();
		if (rol.startsWith("RECEPC"))
			return "RECEPCIONISTA";
		if (rol.startsWith("MEDIC"))
			return "MEDICO";
		if (rol.startsWith("ADM"))
			return "ADMIN";
		return rol;
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession ses = req.getSession(false);
		String rol = (ses == null) ? null : (String) ses.getAttribute("rol");
		rol = norm(rol);

		if ("ADMIN".equals(rol)) {
			req.getRequestDispatcher("/WEB-INF/views/dashboard/admin.jsp").forward(req, resp);
			return;
		}

		if ("MEDICO".equals(rol)) {

			req.setAttribute("especialidades", espDAO.listar());
			req.getRequestDispatcher("/WEB-INF/views/dashboard/medico.jsp").forward(req, resp);
			return;
		}

		if ("RECEPCIONISTA".equals(rol)) {
			req.getRequestDispatcher("/WEB-INF/views/dashboard/recepcionista.jsp").forward(req, resp);
			return;
		}

		resp.sendRedirect(req.getContextPath() + "/");
	}
}
