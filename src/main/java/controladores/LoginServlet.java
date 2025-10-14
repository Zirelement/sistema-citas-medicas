package controladores;

import entidades.Usuario;
import fabrica.DAOFactory;
import interfaces.IUsuarioDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private final IUsuarioDAO usuarioDAO = DAOFactory.getInstance().getUsuarioDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		resp.sendRedirect(req.getContextPath() + "/");
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String user = firstNonEmpty(req.getParameter("username"), req.getParameter("usuario"),
				req.getParameter("txtUsuario"), req.getParameter("email"), req.getParameter("user"));
		String pass = firstNonEmpty(req.getParameter("password"), req.getParameter("clave"),
				req.getParameter("txtClave"), req.getParameter("contrasena"), req.getParameter("pass"));

		if (user == null || pass == null) {

			req.setAttribute("error", "Complete usuario y contraseña.");
			req.getRequestDispatcher("/index.jsp").forward(req, resp);
			return;
		}

		try {
			Usuario u = usuarioDAO.login(user, pass);

			if (u == null) {
				req.setAttribute("error", "Usuario o contraseña inválidos.");
				req.getRequestDispatcher("/index.jsp").forward(req, resp);
				return;
			}

			HttpSession old = req.getSession(false);
			if (old != null)
				old.invalidate();

			HttpSession ses = req.getSession(true);
			ses.setMaxInactiveInterval(30 * 60); // 30 min

			ses.setAttribute("usuarioObj", u);

			String mostrar = firstNonEmpty(trimOrNull(u.getNombreUsuario()), user);
			ses.setAttribute("usuario", mostrar);

			String rolNorm = normalizeRole(u.getRol());
			ses.setAttribute("rol", rolNorm);

			resp.sendRedirect(req.getContextPath() + "/dashboard");

		} catch (Exception e) {

			req.setAttribute("error", "Ocurrió un error al iniciar sesión.");
			req.getRequestDispatcher("/index.jsp").forward(req, resp);
		}
	}

	private static String trimOrNull(String s) {
		if (s == null)
			return null;
		s = s.trim();
		return s.isEmpty() ? null : s;
	}

	private static String firstNonEmpty(String... vals) {
		if (vals == null)
			return null;
		for (String v : vals) {
			if (v != null) {
				v = v.trim();
				if (!v.isEmpty())
					return v;
			}
		}
		return null;
	}

	private static String normalizeRole(String r) {
		if (r == null)
			return "";
		r = r.trim().toUpperCase();
		if (r.startsWith("RECEPC"))
			return "RECEPCIONISTA";
		if (r.startsWith("MEDIC"))
			return "MEDICO";
		if (r.startsWith("ADM"))
			return "ADMIN";
		return r;
	}
}
