<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="container py-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="mb-0">Citas</h3>
    <a class="btn btn-primary" href="${ctx}/cita?accion=nuevo">
      <i class="bi bi-plus-lg"></i> Nuevo
    </a>
  </div>

  <div class="table-responsive">
    <table class="table table-striped table-hover align-middle">
      <thead>
      <tr>
        <th>#</th>
        <th>Fecha</th>
        <th>Hora</th>
        <th>Paciente</th>
        <th>Médico</th>
        <th>Especialidad</th>
        <th class="text-end">Acciones</th>
      </tr>
      </thead>
      <tbody>
      <c:choose>
        <c:when test="${not empty lista}">
          <c:forEach items="${lista}" var="cita" varStatus="st">
           
            <c:set var="pac"    value="${pacientesById[cita.idPaciente]}"/>
            <c:set var="med"    value="${medicosById[cita.idMedico]}"/>
            <c:set var="espNom" value="${medEspNombreByMedId[cita.idMedico]}"/>

            <tr>
              <td class="text-muted">${st.index + 1}</td>
              <td><c:out value="${cita.fecha}"/></td>
              <td><c:out value="${cita.hora}"/></td>

             
              <td><c:out value="${empty pac ? cita.idPaciente : pac}"/></td>
              <td><c:out value="${empty med ? cita.idMedico   : med}"/></td>
              <td><c:out value="${empty espNom ? '-' : espNom}"/></td>

              <td class="text-end">
                <a class="btn btn-sm btn-warning"
                   href="${ctx}/cita?accion=editar&id=${cita.idCita}">
                  <i class="bi bi-pencil-square"></i> Editar
                </a>

                <form action="${ctx}/cita" method="post" class="d-inline"
                      onsubmit="return confirm('¿Deseas eliminar esta cita?');">
                  <input type="hidden" name="action" value="delete"/>
                  <input type="hidden" name="id" value="${cita.idCita}"/>
                  <button class="btn btn-sm btn-outline-danger">
                    <i class="bi bi-trash"></i> Eliminar
                  </button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </c:when>
        <c:otherwise>
          <tr><td colspan="7" class="text-center text-muted">No hay citas.</td></tr>
        </c:otherwise>
      </c:choose>
      </tbody>
    </table>
  </div>

  <c:if test="${not empty error}">
    <div class="alert alert-danger mt-3"><c:out value="${error}"/></div>
  </c:if>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
