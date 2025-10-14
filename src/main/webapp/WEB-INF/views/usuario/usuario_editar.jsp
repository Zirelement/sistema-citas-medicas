<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Editar usuario</h3>

  <form method="post" action="${pageContext.request.contextPath}/usuario">
    <input type="hidden" name="accion" value="update"/>
    <input type="hidden" name="id" value="${usuario.idUsuario}"/>

    <div class="row g-3">
      <div class="col-md-6">
        <label class="form-label">Usuario</label>
        <input name="nombre_usuario" class="form-control" required value="${usuario.nombreUsuario}">
      </div>
      <div class="col-md-6">
        <label class="form-label">Clave</label>
        <input name="clave" type="password" class="form-control" value="${usuario.clave}">
      </div>
      <div class="col-md-6">
        <label class="form-label">Rol</label>
        <select name="rol" class="form-select" required>
          <option value="ADMIN"      ${usuario.rol == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
          <option value="RECEPCION"  ${usuario.rol == 'RECEPCION' ? 'selected' : ''}>RECEPCION</option>
          <option value="MEDICO"     ${usuario.rol == 'MEDICO' ? 'selected' : ''}>MEDICO</option>
        </select>
      </div>
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/usuario?accion=listar">Cancelar</a>
      <button class="btn btn-primary"><i class="bi bi-check-lg"></i> Guardar cambios</button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
