<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><title>Atender Cita</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Atender Cita #<c:out value="${cita.idCita}"/></h3>
    <a class="btn btn-outline-secondary" href="${ctx}/consulta?accion=listar">Volver a Agenda</a>
  </div>

  <div class="row g-3">
    <div class="col-lg-4">
      <div class="card shadow-sm">
        <div class="card-header bg-dark text-white"><strong>Datos de la Cita</strong></div>
        <div class="card-body">
          <p class="mb-1"><strong>Paciente:</strong>
            <c:choose>
              <c:when test="${not empty cita.pacienteNombre}">${cita.pacienteNombre}</c:when>
              <c:otherwise>#${cita.idPaciente}</c:otherwise>
            </c:choose>
          </p>
          <p class="mb-1"><strong>Fecha:</strong> ${cita.fecha}</p>
          <p class="mb-1"><strong>Hora:</strong> ${cita.hora}</p>
          <p class="mb-1"><strong>Estado:</strong> ${cita.estado}</p>
          <p class="mb-0"><strong>Motivo:</strong> ${cita.motivo}</p>
        </div>
      </div>
    </div>

    <div class="col-lg-8">
      <div class="card shadow-sm">
        <div class="card-header bg-primary text-white"><strong>Registro de Atención</strong></div>
        <div class="card-body">
          <jsp:include page="consulta_atender_form.jspf"/>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
