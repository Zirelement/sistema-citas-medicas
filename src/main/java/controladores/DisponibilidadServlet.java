package controladores;

import fabrica.DAOFactory;
import interfaces.ICitaDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet("/api/disponibilidad")
public class DisponibilidadServlet extends HttpServlet {
	private final ICitaDAO citaDAO = DAOFactory.getInstance().getCitaDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int idMedico = Integer.parseInt(req.getParameter("idMedico"));
		LocalDate fecha = LocalDate.parse(req.getParameter("fecha"));
		LocalTime hora = LocalTime.parse(req.getParameter("hora"));

		boolean ocupado = citaDAO.listarPorMedicoRango(idMedico, fecha, fecha).stream()
				.anyMatch(c -> hora.equals(c.getHora()));

		resp.setContentType("application/json; charset=UTF-8");
		try (PrintWriter out = resp.getWriter()) {
			out.write("{\"disponible\":" + (!ocupado) + "}");
		}
	}
}
