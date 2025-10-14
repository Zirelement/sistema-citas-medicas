package controladores;

import entidades.Medico;
import entidades.Especialidad;
import fabrica.DAOFactory;
import interfaces.IEspecialidadDAO;
import interfaces.IMedicoDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.Collections;
import java.util.Locale;
import java.util.stream.Collectors;

@WebServlet("/medico")
public class MedicoServlet extends HttpServlet {

  private final IMedicoDAO dao = DAOFactory.getInstance().getMedicoDAO();
  private final IEspecialidadDAO espDAO = DAOFactory.getInstance().getEspecialidadDAO();

  // ---------- helpers ----------
  private static String param(HttpServletRequest req, String name, String def) {
    String v = req.getParameter(name);
    return (v == null) ? def : v.trim();
  }

  private static Integer intOrNull(String s) {
    try {
      if (s == null || s.trim().isEmpty()) return null;
      return Integer.valueOf(s.trim());
    } catch (Exception e) {
      return null;
    }
  }

  private static int intParam(HttpServletRequest req, String name) {
    return Integer.parseInt(req.getParameter(name));
  }

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");
    final String ctx    = req.getContextPath();
    final String accion = param(req, "accion", "listar");

    try {
      switch (accion) {
        // -------- nuevo --------
        case "nuevo": {
          req.setAttribute("especialidades", espDAO.listar());
          req.getRequestDispatcher("/WEB-INF/views/medico/medico_nuevo.jsp").forward(req, resp);
          break;
        }

        // -------- editar --------
        case "editar": {
          int id = intParam(req, "id");
          Medico m = dao.obtener(id);
          if (m == null) {
            resp.sendRedirect(ctx + "/medico?accion=listar");
            return;
          }
          req.setAttribute("medico", m);
          req.setAttribute("especialidades", espDAO.listar());
          req.getRequestDispatcher("/WEB-INF/views/medico/medico_editar.jsp").forward(req, resp);
          break;
        }

        // -------- listar (con filtro opcional de especialidad) --------
        case "listar":
        default: {
          List<Especialidad> especialidades = espDAO.listar();
          Map<Integer, String> espMap = especialidades.stream()
              .collect(Collectors.toMap(
                  e -> e.getIdEspecialidad(),
                  e -> e.getNombre()
              ));

          List<Medico> medicos = dao.listar();

          Integer espFilter = intOrNull(req.getParameter("especialidad"));
          if (espFilter != null && espFilter > 0) {
            final int espF = espFilter; // evitar autoboxing en el predicado
            medicos = medicos.stream()
                .filter(m -> m.getIdEspecialidad() == espF)
                .collect(Collectors.toList());

            req.setAttribute("filtroEspecialidadId", espFilter);
            req.setAttribute("filtroEspecialidadNombre", espMap.getOrDefault(espFilter, "-"));
          }

          req.setAttribute("lista", medicos);
          req.setAttribute("espMap", espMap);
          req.setAttribute("especialidadById", espMap);

          req.getRequestDispatcher("/WEB-INF/views/medico/medico_lista.jsp").forward(req, resp);
          break;
        }
      }

    } catch (Exception e) {
      req.setAttribute("error", e.getMessage());
      req.setAttribute("espMap", Collections.emptyMap());
      req.setAttribute("especialidadById", Collections.emptyMap());
      req.getRequestDispatcher("/WEB-INF/views/medico/medico_lista.jsp").forward(req, resp);
    }
  }

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");
    final String ctx    = req.getContextPath();
    final String action = param(req, "action", param(req, "accion", ""));

    try {
      if ("insert".equalsIgnoreCase(action)) {
        Medico m = new Medico();
        m.setDni(param(req, "dni", ""));
        m.setNombres(param(req, "nombres", ""));
        m.setApellidos(param(req, "apellidos", ""));

        Integer idEsp = intOrNull(req.getParameter("idEspecialidad"));
        if (idEsp == null) throw new RuntimeException("Especialidad requerida.");
        m.setIdEspecialidad(idEsp);

        m.setCorreo(param(req, "correo", ""));
        m.setTelefono(param(req, "telefono", ""));
        dao.insertar(m);

      } else if ("update".equalsIgnoreCase(action)) {
        Integer id = intOrNull(req.getParameter("id"));
        if (id == null) throw new RuntimeException("Id inválido.");

        Medico m = new Medico();
        m.setIdMedico(id);
        m.setDni(param(req, "dni", ""));
        m.setNombres(param(req, "nombres", ""));
        m.setApellidos(param(req, "apellidos", ""));

        Integer idEsp = intOrNull(req.getParameter("idEspecialidad"));
        if (idEsp == null) throw new RuntimeException("Especialidad requerida.");
        m.setIdEspecialidad(idEsp);

        m.setCorreo(param(req, "correo", ""));
        m.setTelefono(param(req, "telefono", ""));
        dao.actualizar(m);

      } else if ("delete".equalsIgnoreCase(action)) {
        Integer id = intOrNull(req.getParameter("id"));
        if (id == null) throw new RuntimeException("Id inválido.");
        dao.eliminar(id);
      }

      resp.sendRedirect(ctx + "/medico?accion=listar");

    } catch (RuntimeException ex) {
      req.setAttribute("error", ex.getMessage());
      doGet(req, resp);
    }
  }
}
