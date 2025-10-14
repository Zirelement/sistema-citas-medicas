<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Editar cita</h3>

  <form method="post" action="${pageContext.request.contextPath}/cita">
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="${cita.idCita}"/>

    <div class="row g-3">
      <div class="col-md-6">
        <label class="form-label">Paciente</label>
        <select name="idPaciente" class="form-select" required>
          <c:forEach items="${pacientes}" var="p">
            <option value="${p.idPaciente}" ${cita.idPaciente == p.idPaciente ? 'selected' : ''}>
              <c:out value="${p.nombres}"/> <c:out value="${p.apellidos}"/>
            </option>
          </c:forEach>
        </select>
      </div>

      <div class="col-md-6">
        <label class="form-label">Médico</label>
        <select name="idMedico" class="form-select" required>
          <c:forEach items="${medicos}" var="m">
            <option value="${m.idMedico}" ${cita.idMedico == m.idMedico ? 'selected' : ''}>
              <c:out value="${m.nombres}"/> <c:out value="${m.apellidos}"/>
            </option>
          </c:forEach>
        </select>
      </div>

      <div class="col-md-4">
        <label class="form-label">Fecha</label>
        <input type="date" name="fecha" class="form-control" required value="${cita.fecha}">
      </div>
      <div class="col-md-4">
        <label class="form-label">Hora</label>
        <input type="time" name="hora" class="form-control" required value="${cita.hora}">
      </div>
      <div class="col-md-4">
        <label class="form-label">Estado</label>
        <select name="estado" class="form-select">
          <option value="PROGRAMADA" ${cita.estado == 'PROGRAMADA' ? 'selected' : ''}>PROGRAMADA</option>
          <option value="ATENDIDA"   ${cita.estado == 'ATENDIDA'   ? 'selected' : ''}>ATENDIDA</option>
          <option value="CANCELADA"  ${cita.estado == 'CANCELADA'  ? 'selected' : ''}>CANCELADA</option>
        </select>
      </div>

      <div class="col-12">
        <label class="form-label">Motivo</label>
        <textarea name="motivo" class="form-control" rows="3"><c:out value="${cita.motivo}"/></textarea>
      </div>
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/cita?accion=listar">Cancelar</a>
      <button class="btn btn-primary"><i class="bi bi-check-lg"></i> Guardar cambios</button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
