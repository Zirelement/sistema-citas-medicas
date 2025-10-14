package controladores;

import entidades.Usuario;
import fabrica.DAOFactory;
import interfaces.IUsuarioDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Objects;

@WebServlet("/usuario")
public class UsuarioServlet extends HttpServlet {

	private final IUsuarioDAO dao = DAOFactory.getInstance().getUsuarioDAO();

	private static String param(HttpServletRequest req, String name, String def) {
		String v = req.getParameter(name);
		return (v == null || v.isBlank()) ? def : v.trim();
	}

	private static int intParam(HttpServletRequest req, String name) {
		String v = req.getParameter(name);
		return (v == null || v.isBlank()) ? 0 : Integer.parseInt(v);
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding(StandardCharsets.UTF_8.name());
		String ctx = req.getContextPath();
		String accion = param(req, "accion", "listar");

		try {
			switch (accion) {
			case "nuevo" -> {
				req.getRequestDispatcher("/WEB-INF/views/usuario/usuario_nuevo.jsp").forward(req, resp);
			}
			case "editar" -> {
				int id = intParam(req, "id");
				Usuario u = dao.obtener(id);
				if (u == null) {
					resp.sendRedirect(ctx + "/usuario?accion=listar");
					return;
				}
				req.setAttribute("usuario", u);
				req.getRequestDispatcher("/WEB-INF/views/usuario/usuario_editar.jsp").forward(req, resp);
			}
			default -> {
				req.setAttribute("lista", dao.listar());
				req.getRequestDispatcher("/WEB-INF/views/usuario/usuario_lista.jsp").forward(req, resp);
			}
			}
		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/usuario/usuario_lista.jsp").forward(req, resp);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		req.setCharacterEncoding(StandardCharsets.UTF_8.name());
		String ctx = req.getContextPath();

		String accion = param(req, "accion", param(req, "action", ""));

		try {
			switch (accion) {
			case "insert" -> {
				Usuario u = new Usuario();
				u.setNombreUsuario(param(req, "nombre_usuario", ""));
				u.setClave(param(req, "clave", "")); //
				u.setRol(param(req, "rol", "RECEPCIONISTA").toUpperCase());
				dao.insertar(u);
				resp.sendRedirect(ctx + "/usuario?accion=listar");
			}
			case "update" -> {
				Usuario u = new Usuario();
				u.setIdUsuario(intParam(req, "id"));
				u.setNombreUsuario(param(req, "nombre_usuario", ""));
				u.setClave(param(req, "clave", ""));
				u.setRol(param(req, "rol", "RECEPCIONISTA").toUpperCase());
				dao.actualizar(u);
				resp.sendRedirect(ctx + "/usuario?accion=listar");
			}
			case "delete" -> {
				dao.eliminar(intParam(req, "id"));
				resp.sendRedirect(ctx + "/usuario?accion=listar");
			}
			default -> resp.sendRedirect(ctx + "/usuario?accion=listar");
			}
		} catch (RuntimeException ex) {
			req.setAttribute("error", Objects.toString(ex.getMessage(), "Error de operación"));
			doGet(req, resp);
		}
	}
}
