package controladores;

import entidades.Cita;
import entidades.Medico;
import entidades.Paciente;
import entidades.Especialidad;
import fabrica.DAOFactory;
import interfaces.ICitaDAO;
import interfaces.IMedicoDAO;
import interfaces.IPacienteDAO;
import interfaces.IEspecialidadDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/cita")
public class CitaServlet extends HttpServlet {

  private final ICitaDAO citaDAO = DAOFactory.getInstance().getCitaDAO();
  private final IPacienteDAO pacienteDAO = DAOFactory.getInstance().getPacienteDAO();
  private final IMedicoDAO medicoDAO = DAOFactory.getInstance().getMedicoDAO();
  private final IEspecialidadDAO espDAO = DAOFactory.getInstance().getEspecialidadDAO();

  // -------- helpers básicos --------
  private static String param(HttpServletRequest req, String name, String def) {
    String v = req.getParameter(name);
    return (v == null) ? def : v.trim();
  }
  private static int intParam(HttpServletRequest req, String name) {
    return Integer.parseInt(req.getParameter(name));
  }
  private static Integer intOrNull(String s) {
    try {
      if (s == null || s.isBlank()) return null;
      return Integer.valueOf(s.trim());
    } catch (Exception ignore) { return null; }
  }
  private static Integer intFromObj(Object o) {
    if (o == null) return null;
    if (o instanceof Integer i) return i;
    if (o instanceof Number n) return n.intValue();
    if (o instanceof String s) return intOrNull(s);
    return null;
  }

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");
    final String accion = param(req, "accion", "listar");

    try {
      switch (accion) {
        // -------- NUEVA CITA (admin/recep) --------
        case "nuevo": {
          req.setAttribute("pacientes", pacienteDAO.listar());
          req.setAttribute("especialidades", espDAO.listar());
          req.setAttribute("isEdit", false);
          req.getRequestDispatcher("/WEB-INF/views/cita/cita_nuevo.jsp").forward(req, resp);
          break;
        }

        // -------- EDITAR CITA (admin/recep) --------
        case "editar": {
          int id = intParam(req, "id");
          Cita c = citaDAO.obtener(id);
          if (c == null) {
            resp.sendRedirect(req.getContextPath() + "/cita?accion=listar");
            return;
          }
          req.setAttribute("cita", c);
          req.setAttribute("pacientes", pacienteDAO.listar());
          req.setAttribute("medicos", medicoDAO.listar());
          req.setAttribute("especialidades", espDAO.listar());
          req.setAttribute("isEdit", true);
          req.getRequestDispatcher("/WEB-INF/views/cita/cita_editar.jsp").forward(req, resp);
          break;
        }

        // -------- LISTAR --------
        case "listar":
        default: {

          // Rol de sesión
          HttpSession ses = req.getSession(false);
          String rol = (ses == null) ? null : (String) (ses.getAttribute("rol"));
          String rolUp = (rol == null) ? "" : rol.toUpperCase();
          boolean isMedico = "MEDICO".equals(rolUp);

          // Si es MÉDICO, mostramos vista "cards" y filtramos por SU médico
          if (isMedico) {
            List<Cita> citas = citaDAO.listar();
            List<Paciente> pacientes = pacienteDAO.listar();
            List<Medico> medicos = medicoDAO.listar();
            List<Especialidad> especialidades = espDAO.listar();

            // id del médico: querystring o sesión
            Integer idMedTmp = intOrNull(req.getParameter("idMedico"));
            if (idMedTmp == null && ses != null) {
              idMedTmp = intFromObj(ses.getAttribute("medId"));
            }
            final Integer idMedF = idMedTmp;

            if (idMedF != null) {
              citas = citas.stream()
                  .filter(c -> Objects.equals(c.getIdMedico(), idMedF))
                  .collect(Collectors.toList());
            }

            // Filtro opcional por especialidad
            Integer espFilter = intOrNull(req.getParameter("especialidad"));
            if (espFilter == null && ses != null) {
              espFilter = intFromObj(ses.getAttribute("medEspecialidadId"));
            }
            if (espFilter != null && espFilter > 0) {
              final int espF = espFilter;
              Set<Integer> medIdsEsp = medicos.stream()
                  .filter(m -> m.getIdEspecialidad() == espF)
                  .map(Medico::getIdMedico)
                  .collect(Collectors.toSet());
              citas = citas.stream()
                  .filter(c -> medIdsEsp.contains(c.getIdMedico()))
                  .collect(Collectors.toList());

              Especialidad e = espDAO.obtener(espFilter);
              if (e != null) {
                req.setAttribute("filtroEspecialidadId", espFilter);
                req.setAttribute("filtroEspecialidadNombre", e.getNombre());
              }
            }

            // Mapas para mostrar nombres
            Map<Integer, String> pacientesById = new HashMap<>();
            for (Paciente p : pacientes) {
              pacientesById.put(p.getIdPaciente(), p.getNombres() + " " + p.getApellidos());
            }
            Map<Integer, String> medicosById = new HashMap<>();
            for (Medico m : medicos) {
              medicosById.put(m.getIdMedico(), m.getNombres() + " " + m.getApellidos());
            }
            Map<Integer, String> especialidadesById = new HashMap<>();
            for (Especialidad e : especialidades) {
              especialidadesById.put(e.getIdEspecialidad(), e.getNombre());
            }
            Map<Integer, String> medEspNombreByMedId = new HashMap<>();
            for (Medico m : medicos) {
              String nom = especialidadesById.get(m.getIdEspecialidad());
              medEspNombreByMedId.put(m.getIdMedico(), (nom != null ? nom : "-"));
            }

            req.setAttribute("lista", citas);
            req.setAttribute("pacientesById", pacientesById);
            req.setAttribute("medicosById", medicosById);
            req.setAttribute("especialidadesById", especialidadesById);
            req.setAttribute("medEspNombreByMedId", medEspNombreByMedId);
            req.setAttribute("isCards", true);
            req.getRequestDispatcher("/WEB-INF/views/cita/citas_cards.jsp").forward(req, resp);
            return;
          }

          // ---- LISTA normal (admin/recep) con posible filtro por especialidad ----
          List<Cita> citas = citaDAO.listar();
          List<Paciente> pacientes = pacienteDAO.listar();
          List<Medico> medicos = medicoDAO.listar();
          List<Especialidad> especialidades = espDAO.listar();

          Integer espFilter = intOrNull(req.getParameter("especialidad"));
          if (espFilter != null && espFilter > 0) {
            Map<Integer, Integer> medToEsp = new HashMap<>();
            for (Medico m : medicos) medToEsp.put(m.getIdMedico(), m.getIdEspecialidad());
            List<Cita> filtradas = new ArrayList<>();
            for (Cita c : citas) {
              Integer espM = medToEsp.get(c.getIdMedico());
              if (espM != null && espM == espFilter) filtradas.add(c);
            }
            citas = filtradas;
            Especialidad e = espDAO.obtener(espFilter);
            if (e != null) {
              req.setAttribute("filtroEspecialidadNombre", e.getNombre());
              req.setAttribute("filtroEspecialidadId", espFilter);
            }
          }

          Map<Integer, String> pacientesById = new HashMap<>();
          for (Paciente p : pacientes) pacientesById.put(p.getIdPaciente(), p.getNombres() + " " + p.getApellidos());
          Map<Integer, String> medicosById = new HashMap<>();
          for (Medico m : medicos) medicosById.put(m.getIdMedico(), m.getNombres() + " " + m.getApellidos());
          Map<Integer, String> especialidadesById = new HashMap<>();
          for (Especialidad e : especialidades) especialidadesById.put(e.getIdEspecialidad(), e.getNombre());
          Map<Integer, String> medEspNombreByMedId = new HashMap<>();
          for (Medico m : medicos) {
            String nom = especialidadesById.get(m.getIdEspecialidad());
            medEspNombreByMedId.put(m.getIdMedico(), (nom != null ? nom : "-"));
          }

          req.setAttribute("lista", citas);
          req.setAttribute("pacientesById", pacientesById);
          req.setAttribute("medicosById", medicosById);
          req.setAttribute("especialidadesById", especialidadesById);
          req.setAttribute("medEspNombreByMedId", medEspNombreByMedId);
          req.getRequestDispatcher("/WEB-INF/views/cita/cita_lista.jsp").forward(req, resp);
        }
      }

    } catch (Exception e) {
      req.setAttribute("error", e.getMessage());
      req.getRequestDispatcher("/WEB-INF/views/cita/cita_lista.jsp").forward(req, resp);
    }
  }

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");
    final String ctx = req.getContextPath();
    final String action = param(req, "action", param(req, "accion", ""));

    try {
      
      if ("insertPublic".equalsIgnoreCase(action)) {
        insertarDesdePortada(req, resp);
        return;
      }

   
      if ("updateEstado".equalsIgnoreCase(action)) {
          HttpSession ses = req.getSession(false);
          String rol = (ses != null) ? (String) ses.getAttribute("rol") : null;
          String rolUp = (rol == null) ? "" : rol.toUpperCase();
          boolean allowed = "ADMIN".equals(rolUp) || rolUp.startsWith("RECEPC") || "MEDICO".equals(rolUp);
          if (!allowed) {
            resp.setStatus(HttpServletResponse.SC_FORBIDDEN);
            resp.setContentType("application/json");
            resp.getWriter().write("{\"ok\":false,\"msg\":\"No autorizado\"}");
            return;
          }

          int id = Integer.parseInt(req.getParameter("id"));
          String estTxt = param(req, "estado", ""); // ATENDIDA | CANCELADA

         
          String nuevoEstado;
          switch (estTxt.toUpperCase()) {
            case "ATENDIDA"  -> nuevoEstado = "ATENDIDA";
            case "CANCELADA" -> nuevoEstado = "CANCELADA";
            default -> throw new RuntimeException("Estado inválido");
          }

          Cita c = citaDAO.obtener(id);
          if (c == null) throw new RuntimeException("Cita no encontrada");

          if ("MEDICO".equals(rolUp)) {
            Integer medIdSes = null;
            Object medAttr = (ses != null) ? ses.getAttribute("medId") : null;
            if (medAttr instanceof Number n) medIdSes = n.intValue();
            else if (medAttr instanceof String s) try { medIdSes = Integer.parseInt(s); } catch (Exception ignored) {}
            if (medIdSes != null && !java.util.Objects.equals(medIdSes, c.getIdMedico())) {
              resp.setStatus(HttpServletResponse.SC_FORBIDDEN);
              resp.setContentType("application/json");
              resp.getWriter().write("{\"ok\":false,\"msg\":\"No autorizado\"}");
              return;
            }
          }

         
          c.setEstado(nuevoEstado);
          citaDAO.actualizar(c);

          resp.setContentType("application/json");
          resp.setCharacterEncoding("UTF-8");
          resp.getWriter().write("{\"ok\":true,\"id\":" + id + ",\"estado\":\"" + nuevoEstado + "\"}");
          return;
      }

      HttpSession ses = req.getSession(false);
      String rol = (ses != null) ? (String) ses.getAttribute("rol") : null;
      String rolUp = (rol == null) ? "" : rol.toUpperCase();
      boolean isRecep = rolUp.startsWith("RECEPC");
      boolean canWrite = "ADMIN".equals(rolUp) || isRecep;

      if ("insert".equalsIgnoreCase(action)) {
        if (!canWrite) {
          req.setAttribute("error", "No autorizado para crear citas.");
          doGet(req, resp);
          return;
        }
        Cita c = buildCitaDesdeForm(req, false);
        c.validar();
        citaDAO.insertar(c);

      } else if ("update".equalsIgnoreCase(action)) {
        if (!canWrite) {
          req.setAttribute("error", "No autorizado para actualizar citas.");
          doGet(req, resp);
          return;
        }
        Cita c = buildCitaDesdeForm(req, false);
        c.setIdCita(Integer.parseInt(req.getParameter("id")));
        c.validar();
        citaDAO.actualizar(c);

      } else if ("delete".equalsIgnoreCase(action)) {
        if (!"ADMIN".equals(rolUp)) {
          req.setAttribute("error", "No autorizado para eliminar citas.");
          doGet(req, resp);
          return;
        }
        citaDAO.eliminar(Integer.parseInt(req.getParameter("id")));
      }

      resp.sendRedirect(ctx + "/cita?accion=listar");

    } catch (RuntimeException ex) {
      req.setAttribute("error", ex.getMessage());
      doGet(req, resp);
    }
  }


  private Cita buildCitaDesdeForm(HttpServletRequest req, boolean forPublic) {
    Cita c = new Cita();

    if (!forPublic) {
      c.setIdPaciente(Integer.parseInt(req.getParameter("idPaciente")));
    }

    int idMedico = 0;
    String sMed = param(req, "idMedico", "");
    if (!sMed.isEmpty()) {
      idMedico = Integer.parseInt(sMed);
    } else {
      String sEsp = param(req, "idEspecialidad", "");
      if (!sEsp.isEmpty()) {
        int idEsp = Integer.parseInt(sEsp);
        for (Medico m : medicoDAO.listar()) {
          if (m.getIdEspecialidad() == idEsp) { idMedico = m.getIdMedico(); break; }
        }
      }
    }
    if (idMedico == 0) throw new RuntimeException("Debe seleccionar un médico o una especialidad válida.");

    c.setIdMedico(idMedico);
    c.setFecha(LocalDate.parse(req.getParameter("fecha")));
    c.setHora(LocalTime.parse(req.getParameter("hora")));
    c.setEstado(Cita.ESTADO_PROGRAMADA);
    c.setMotivo(param(req, "motivo", ""));
    return c;
  }

  private void insertarDesdePortada(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    String dni = param(req, "dni", "");
    if (dni.isEmpty()) {
      req.setAttribute("errorHome", "Debes indicar el DNI.");
      req.getRequestDispatcher("/index.jsp").forward(req, resp);
      return;
    }

    Paciente pac = pacienteDAO.obtenerPorDni(dni);
    if (pac == null) {
      req.setAttribute("errorHome", "No encontramos un paciente con ese DNI. Regístrate primero.");
      req.getRequestDispatcher("/index.jsp").forward(req, resp);
      return;
    }

    Cita c = buildCitaDesdeForm(req, true);
    c.setIdPaciente(pac.getIdPaciente());

    try {
      c.validar();
      citaDAO.insertar(c);
      req.setAttribute("okHome", "Tu cita fue registrada correctamente.");
      req.getRequestDispatcher("/index.jsp").forward(req, resp);
    } catch (IllegalArgumentException ex) {
      req.setAttribute("errorHome", ex.getMessage());
      req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
  }
}

