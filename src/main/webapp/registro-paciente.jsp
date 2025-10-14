<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Registro de Paciente</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-lg-7">
      <div class="card shadow-sm">
        <div class="card-body">
          <h4 class="mb-3"><i class="bi bi-heart-pulse"></i> Registro de Paciente</h4>

          <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
          </c:if>
          <c:if test="${not empty ok}">
            <div class="alert alert-success">${ok}</div>
          </c:if>

          <!-- Cambia action si tu servlet usa otra URL -->
          <form action="${ctx}/registro-paciente" method="post" class="row g-3">
            <!-- Por si tu servlet espera una acción, no estorba si no la usa -->
            <input type="hidden" name="action" value="insert"/>

            <div class="col-md-3">
              <label class="form-label">DNI</label>
              <input name="dni" class="form-control" required>
            </div>
            <div class="col-md-4">
              <label class="form-label">Nombres</label>
              <input name="nombres" class="form-control" required>
            </div>
            <div class="col-md-5">
              <label class="form-label">Apellidos</label>
              <input name="apellidos" class="form-control" required>
            </div>

            <div class="col-md-4">
              <label class="form-label">Fecha de Nacimiento</label>
              <input type="date" name="fechaNacimiento" class="form-control">
            </div>
            <div class="col-md-3">
              <label class="form-label">Sexo</label>
              <select name="sexo" class="form-select">
                <option value="">--</option>
                <option value="M">Masculino</option>
                <option value="F">Femenino</option>
              </select>
            </div>
            <div class="col-md-5">
              <label class="form-label">Correo</label>
              <input type="email" name="correo" class="form-control">
            </div>

            <div class="col-md-6">
              <label class="form-label">Teléfono</label>
              <input name="telefono" class="form-control">
            </div>
            <div class="col-md-6">
              <label class="form-label">Dirección</label>
              <input name="direccion" class="form-control">
            </div>

            <div class="col-12 d-flex gap-2">
              <button class="btn btn-primary"><i class="bi bi-person-plus"></i> Registrarme</button>
              <a class="btn btn-outline-secondary" href="${ctx}/">Cancelar</a>
            </div>
          </form>

        </div>
      </div>
      <div class="text-center small text-muted mt-3"><a href="${ctx}/">Volver al inicio</a></div>
    </div>
  </div>
</div>


<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</body>
</html>
