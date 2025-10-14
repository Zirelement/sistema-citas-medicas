package controladores;

import entidades.Especialidad;
import fabrica.DAOFactory;
import interfaces.IEspecialidadDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/medicoPreferencias")
public class MedicoPreferenciasServlet extends HttpServlet {

	private final IEspecialidadDAO espDAO = DAOFactory.getInstance().getEspecialidadDAO();

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String idStr = req.getParameter("id_especialidad");
		if (idStr == null || idStr.isBlank()) {
			resp.sendRedirect(req.getContextPath() + "/dashboard#especialidad");
			return;
		}

		int id = 0;
		try {
			id = Integer.parseInt(idStr);
		} catch (NumberFormatException ignore) {
		}

		HttpSession ses = req.getSession(true);
		ses.setAttribute("medEspecialidadId", id);

		try {
			Especialidad e = espDAO.obtener(id);
			if (e != null)
				ses.setAttribute("medEspecialidadNombre", e.getNombre());
		} catch (Exception ignore) {
		}

		resp.sendRedirect(req.getContextPath() + "/cita?accion=listar&especialidad=" + id);
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
		resp.sendRedirect(req.getContextPath() + "/dashboard");
	}
}
