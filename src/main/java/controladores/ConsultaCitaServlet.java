package controladores;

import fabrica.DAOFactory;
import interfaces.ICitaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/consulta-cita")
public class ConsultaCitaServlet extends HttpServlet {

	private final ICitaDAO citaDAO = DAOFactory.getInstance().getCitaDAO();

	private static String param(HttpServletRequest req, String name, String def) {
		String v = req.getParameter(name);
		return (v == null) ? def : v.trim();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.getRequestDispatcher("/WEB-INF/views/consulta/consulta_rango.jsp").forward(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int idMedico = Integer.parseInt(req.getParameter("idMedico"));
		LocalDate desde = LocalDate.parse(param(req, "desde", LocalDate.now().toString()));
		LocalDate hasta = LocalDate.parse(param(req, "hasta", LocalDate.now().toString()));

		req.setAttribute("resultado", citaDAO.listarPorMedicoRango(idMedico, desde, hasta));
		req.getRequestDispatcher("/WEB-INF/views/consulta/consulta_rango.jsp").forward(req, resp);
	}
}
