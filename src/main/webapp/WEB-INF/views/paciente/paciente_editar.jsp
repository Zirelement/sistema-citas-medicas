<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Editar paciente</h3>

  <form method="post" action="${pageContext.request.contextPath}/paciente">
    <input type="hidden" name="accion" value="update"/>
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="${paciente.idPaciente}"/>

    <div class="row g-3">
      <div class="col-md-3">
        <label class="form-label">DNI</label>
        <input name="dni" class="form-control" required value="${paciente.dni}">
      </div>
      <div class="col-md-4">
        <label class="form-label">Nombres</label>
        <input name="nombres" class="form-control" required value="${paciente.nombres}">
      </div>
      <div class="col-md-5">
        <label class="form-label">Apellidos</label>
        <input name="apellidos" class="form-control" required value="${paciente.apellidos}">
      </div>

      <div class="col-md-4">
        <label class="form-label">Fecha de Nacimiento</label>
        <input type="date" name="fechaNacimiento" class="form-control" value="${paciente.fechaNacimiento}">
      </div>
      <div class="col-md-3">
        <label class="form-label">Sexo</label>
        <select name="sexo" class="form-select">
          <option value="" ${empty paciente.sexo ? 'selected' : ''}>--</option>
          <option value="M" ${paciente.sexo=='M' ? 'selected' : ''}>Masculino</option>
          <option value="F" ${paciente.sexo=='F' ? 'selected' : ''}>Femenino</option>
        </select>
      </div>

      <div class="col-md-5">
        <label class="form-label">Correo</label>
        <input type="email" name="correo" class="form-control" value="${paciente.correo}">
      </div>
      <div class="col-md-6">
        <label class="form-label">Teléfono</label>
        <input name="telefono" class="form-control" value="${paciente.telefono}">
      </div>
      <div class="col-md-6">
        <label class="form-label">Dirección</label>
        <input name="direccion" class="form-control" value="${paciente.direccion}">
      </div>
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/paciente?accion=listar">Cancelar</a>
      <button class="btn btn-primary"><i class="bi bi-check-lg"></i> Guardar cambios</button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
