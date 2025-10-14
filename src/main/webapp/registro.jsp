<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Registro"/>
<jsp:include page="/WEB-INF/views/_layout/header.jspf"/>

<h4 class="mb-3"><i class="bi bi-person-add"></i> Registro de usuario</h4>
<form action="${ctx}/auth" method="post" class="row g-3">
  <input type="hidden" name="accion" value="registrar"/>
  <div class="col-md-6">
    <label class="form-label">Usuario</label>
    <input name="username" class="form-control" required>
  </div>
  <div class="col-md-6">
    <label class="form-label">Correo</label>
    <input type="email" name="correo" class="form-control" required>
  </div>
  <div class="col-md-6">
    <label class="form-label">Contraseña</label>
    <input type="password" name="password" class="form-control" required>
  </div>
  <div class="col-md-6">
    <label class="form-label">Confirmar Contraseña</label>
    <input type="password" name="password_confirm" class="form-control" required>
  </div>
  <div class="col-12 d-flex gap-2">
    <button class="btn btn-primary">Crear cuenta</button>
    <a class="btn btn-outline-secondary" href="${ctx}/">Cancelar</a>
  </div>
</form>

<jsp:include page="/WEB-INF/views/_layout/footer.jspf"/>
