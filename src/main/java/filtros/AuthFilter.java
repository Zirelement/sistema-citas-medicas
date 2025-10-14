package filtros;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Set;

@WebFilter("/*")
public class AuthFilter implements Filter {

  private static final Set<String> PUBLIC_PATHS = Set.of(
      "/", "/index.jsp",
      "/home-data",
      "/login", "/login.jsp",
      "/logout",
      "/registro-paciente", "/registro-paciente.jsp",
      "/favicon.ico"
  );

  private static boolean isStatic(String path) {
    return path.startsWith("/assets/") || path.startsWith("/static/") ||
           path.startsWith("/resources/") || path.startsWith("/css/") ||
           path.startsWith("/js/") || path.startsWith("/img/") ||
           path.startsWith("/webjars/") ||
           path.endsWith(".css") || path.endsWith(".js") ||
           path.endsWith(".png") || path.endsWith(".jpg") ||
           path.endsWith(".jpeg") || path.endsWith(".webp") ||
           path.endsWith(".svg") || path.endsWith(".ico") ||
           path.endsWith(".woff") || path.endsWith(".woff2") ||
           path.endsWith(".ttf");
  }

  private static boolean startsWithAny(String p, String... prefixes) {
    for (String pre : prefixes) if (p.startsWith(pre)) return true;
    return false;
  }

  private static String norm(String rol) {
    if (rol == null) return "";
    rol = rol.trim().toUpperCase();
    if (rol.startsWith("RECEPC")) return "RECEPCIONISTA";
    if (rol.startsWith("MEDIC"))  return "MEDICO";
    if (rol.startsWith("ADM"))    return "ADMIN";
    return rol;
  }

  private static boolean isPublicInsertCita(HttpServletRequest req, String path) {
    if (!"/cita".equals(path)) return false;
    if (!"POST".equalsIgnoreCase(req.getMethod())) return false;
    String act = req.getParameter("action");
    if (act == null || act.isBlank()) act = req.getParameter("accion");
    return act != null && act.equalsIgnoreCase("insertPublic");
  }

  // Permitir al MÉDICO ver GET /cita y hacer POST updateEstado
  private static boolean medicoCitaPermitido(HttpServletRequest req, String path) {
    if (!"/cita".equals(path)) return false;
    if ("GET".equalsIgnoreCase(req.getMethod())) return true;
    if ("POST".equalsIgnoreCase(req.getMethod())) {
      String act = req.getParameter("action");
      if (act == null || act.isBlank()) act = req.getParameter("accion");
      return act != null && act.equalsIgnoreCase("updateEstado");
    }
    return false;
  }

  @Override
  public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
      throws IOException, ServletException {

    HttpServletRequest req  = (HttpServletRequest) request;
    HttpServletResponse resp = (HttpServletResponse) response;

    String ctx  = req.getContextPath();
    String path = req.getRequestURI().substring(ctx.length());
    if (path.isEmpty()) path = "/";

    if (isStatic(path) || PUBLIC_PATHS.contains(path)) { chain.doFilter(request, response); return; }
    if (path.startsWith("/api/")) { chain.doFilter(request, response); return; }

    // GET sin login para catálogos (si lo usas así)
    if ("GET".equalsIgnoreCase(req.getMethod()) &&
        (path.startsWith("/medico") || path.startsWith("/especialidad"))) {
      chain.doFilter(request, response); return;
    }

    // POST público: crear cita desde index
    if (isPublicInsertCita(req, path)) { chain.doFilter(request, response); return; }

    // A partir de aquí requiere sesión
    HttpSession ses = req.getSession(false);
    String rol = (ses == null) ? null : (String) ses.getAttribute("rol");
    if (rol == null) { resp.sendRedirect(ctx + "/"); return; }
    rol = norm(rol);

    if (path.equals("/dashboard") || path.startsWith("/dashboard/")) {
      chain.doFilter(request, response); return;
    }

    switch (rol) {
      case "ADMIN" -> chain.doFilter(request, response);

      case "MEDICO" -> {
        if (medicoCitaPermitido(req, path) || startsWithAny(path, "/consulta", "/medico", "/logout", "/")) {
          chain.doFilter(request, response);
        } else {
          resp.sendRedirect(ctx + "/cita?accion=listar");
        }
      }

      case "RECEPCIONISTA" -> {
        if (startsWithAny(path, "/cita", "/paciente", "/logout", "/")) {
          chain.doFilter(request, response);
        } else {
          resp.sendRedirect(ctx + "/dashboard");
        }
      }

      default -> resp.sendRedirect(ctx + "/");
    }
  }
}

