<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*,entidades.Cita,entidades.Paciente,entidades.Medico" %>
<%
  String ctx = request.getContextPath();
  String espNombre = (String) request.getAttribute("especialidadNombre");
  List<Cita> proximas = (List<Cita>) request.getAttribute("proximas");
  List<Cita> historial = (List<Cita>) request.getAttribute("historial");
  Map<Integer, Paciente> pacById = (Map<Integer, Paciente>) request.getAttribute("pacById");
  Map<Integer, Medico>   medById = (Map<Integer, Medico>) request.getAttribute("medById");
%>
<jsp:include page="/WEB-INF/views/_layout/header.jspf"/>
<h4 class="mb-3"><i class="bi bi-calendar2-event"></i> Agenda — <span class="text-primary"><%= (espNombre!=null?espNombre:"") %></span></h4>

<div class="row g-4">
  <!-- Próximas -->
  <div class="col-12 col-xl-7">
    <div class="card shadow-sm">
      <div class="card-header d-flex justify-content-between align-items-center">
        <strong><i class="bi bi-calendar2-event me-2"></i>Próximas citas</strong>
      </div>
      <div class="card-body p-0">
        <div class="table-responsive">
          <table class="table table-sm align-middle mb-0">
            <thead class="table-light">
              <tr>
                <th>Fecha</th>
                <th>Paciente</th>
                <th>Médico</th>
                <th class="text-end">Acciones</th>
              </tr>
            </thead>
            <tbody>
            <%
               if (proximas == null || proximas.isEmpty()) {
            %>
              <tr><td colspan="4" class="text-center text-muted py-4">Sin próximas citas.</td></tr>
            <%
               } else {
                 for (Cita c : proximas) {
                   Paciente p = pacById.get(c.getIdPaciente());
                   Medico   m = medById.get(c.getIdMedico());
            %>
              <tr>
                <td><%= c.getFecha() %> <small class="text-muted"><%= c.getHora() %></small></td>
                <td><%= (p!=null? (p.getNombres()+" "+p.getApellidos()) : "-") %></td>
                <td><%= (m!=null? (m.getNombres()+" "+m.getApellidos()) : "-") %></td>
                <td class="text-end">
                  <a class="btn btn-sm btn-outline-primary" href="<%=ctx%>/cita?accion=ver&id=<%=c.getIdCita()%>">
                    <i class="bi bi-eye"></i> Ver
                  </a>
                  <a class="btn btn-sm btn-outline-success" href="<%=ctx%>/consulta?accion=atender&id=<%=c.getIdCita()%>">
                    <i class="bi bi-stethoscope"></i> Atender
                  </a>
                </td>
              </tr>
            <%
                 }
               }
            %>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

 
  <div class="col-12 col-xl-5">
    <div class="card shadow-sm h-100">
      <div class="card-header">
        <strong><i class="bi bi-clock-history me-2"></i>Historial</strong>
      </div>
      <div class="card-body p-0">
        <div class="table-responsive">
          <table class="table table-sm align-middle mb-0">
            <thead class="table-light">
              <tr>
                <th>Fecha</th>
                <th>Paciente</th>
                <th>Médico</th>
              </tr>
            </thead>
            <tbody>
            <%
               if (historial == null || historial.isEmpty()) {
            %>
              <tr><td colspan="3" class="text-center text-muted py-4">Sin atenciones aún.</td></tr>
            <%
               } else {
                 for (Cita c : historial) {
                   Paciente p = pacById.get(c.getIdPaciente());
                   Medico   m = medById.get(c.getIdMedico());
            %>
              <tr>
                <td><%= c.getFecha() %> <small class="text-muted"><%= c.getHora() %></small></td>
                <td><%= (p!=null? (p.getNombres()+" "+p.getApellidos()) : "-") %></td>
                <td><%= (m!=null? (m.getNombres()+" "+m.getApellidos()) : "-") %></td>
              </tr>
            <%
                 }
               }
            %>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<div class="mt-4">
  <a href="<%=ctx%>/dashboard" class="btn btn-outline-secondary"><i class="bi bi-arrow-left"></i> Cambiar especialidad</a>
</div>

<jsp:include page="/WEB-INF/views/_layout/footer.jspf"/>
