<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Editar médico</h3>

  <form method="post" action="${pageContext.request.contextPath}/medico">
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="${medico.idMedico}"/>

    <div class="row g-3">
      <div class="col-md-3">
        <label class="form-label">DNI</label>
        <input name="dni" class="form-control" required value="${medico.dni}">
      </div>
      <div class="col-md-4">
        <label class="form-label">Nombres</label>
        <input name="nombres" class="form-control" required value="${medico.nombres}">
      </div>
      <div class="col-md-5">
        <label class="form-label">Apellidos</label>
        <input name="apellidos" class="form-control" required value="${medico.apellidos}">
      </div>

      <div class="col-md-6">
        <label class="form-label">Correo</label>
        <input name="correo" type="email" class="form-control" value="${medico.correo}">
      </div>
      <div class="col-md-6">
        <label class="form-label">Teléfono</label>
        <input name="telefono" class="form-control" value="${medico.telefono}">
      </div>

      <div class="col-md-6">
        <label class="form-label">Especialidad</label>
        <select name="idEspecialidad" class="form-select" required>
          <c:forEach items="${especialidades}" var="e">
            <option value="${e.idEspecialidad}" ${medico.idEspecialidad == e.idEspecialidad ? 'selected' : ''}>
              <c:out value="${e.nombre}"/>
            </option>
          </c:forEach>
        </select>
      </div>
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/medico?accion=listar">Cancelar</a>
      <button class="btn btn-primary"><i class="bi bi-check-lg"></i> Guardar cambios</button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
