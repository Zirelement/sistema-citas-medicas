<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Editar especialidad</h3>

  <form method="post" action="${pageContext.request.contextPath}/especialidad">
    <input type="hidden" name="accion" value="update"/>
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="${especialidad.idEspecialidad}"/>

    <div class="col-md-6">
      <label class="form-label">Nombre</label>
      <input name="nombre" class="form-control" required value="${especialidad.nombre}">
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/especialidad?accion=listar">Cancelar</a>
      <button class="btn btn-primary"><i class="bi bi-check-lg"></i> Guardar cambios</button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
