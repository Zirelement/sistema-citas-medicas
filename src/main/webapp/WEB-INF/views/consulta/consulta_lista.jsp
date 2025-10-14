<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Consultas / Atenciones"/>
<jsp:include page="/WEB-INF/views/_layout/header.jspf"/>

<h4 class="mb-3"><i class="bi bi-clipboard2-pulse"></i> Consultas / Atenciones</h4>

<div class="card">
  <div class="table-responsive">
    <table class="table table-hover align-middle mb-0">
      <thead class="table-light">
        <tr>
          <th>#</th>
          <th>Fecha</th>
          <th>Hora</th>
          <th>Paciente</th>
          <th>Médico</th>
          <th>Estado</th>
          <th class="text-end">Acciones</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="c" items="${lista}" varStatus="st">
          <tr>
            <td class="text-muted">${st.index + 1}</td>
            <td>${c.fecha}</td>
            <td>${c.hora}</td>
            <td>${c.pacienteNombre}</td>
            <td>${c.medicoNombre}</td>
            <td>
              <c:choose>
                <c:when test="${c.estado=='ATENDIDA'}"><span class="badge text-bg-success">ATENDIDA</span></c:when>
                <c:when test="${c.estado=='CANCELADA'}"><span class="badge text-bg-secondary">CANCELADA</span></c:when>
                <c:otherwise><span class="badge text-bg-info">PROGRAMADA</span></c:otherwise>
              </c:choose>
            </td>
            <td class="text-end">
              <a class="btn btn-sm btn-outline-primary" href="${ctx}/cita?accion=ver&id=${c.idCita}">
                <i class="bi bi-eye"></i>
              </a>
              <a class="btn btn-sm btn-outline-success" href="${ctx}/consulta?accion=atender&id=${c.idCita}">
                <i class="bi bi-stethoscope"></i>
              </a>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty lista}">
          <tr><td colspan="7" class="text-center text-muted py-4">Sin consultas registradas.</td></tr>
        </c:if>
      </tbody>
    </table>
  </div>
</div>

<jsp:include page="/WEB-INF/views/_layout/footer.jspf"/>

