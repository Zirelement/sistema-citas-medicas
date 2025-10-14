<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><title>Mi Disponibilidad</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">

  <div class="d-flex justify-content-between align-items-center mb-3">
    <h3 class="mb-0">Disponibilidad</h3>
    <a class="btn btn-primary" href="${ctx}/disponibilidad?accion=nuevo">
      <i class="bi bi-plus-circle"></i> Nuevo Slot
    </a>
  </div>

  <div class="card shadow-sm">
    <div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead class="table-light">
          <tr>
            <th>ID</th>
            <th>Fecha</th>
            <th>Hora inicio</th>
            <th>Hora fin</th>
            <th>Estado</th>
            <th class="text-center" style="width: 160px;">Acciones</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach items="${slots}" var="s">
            <tr>
              <td>${s.idSlot}</td>
              <td>${s.fecha}</td>
              <td>${s.horaInicio}</td>
              <td>${s.horaFin}</td>
              <td>${s.estado}</td>
              <td class="text-center">
                <form class="d-inline" method="post" action="${ctx}/disponibilidad"
                      onsubmit="return confirm('¿Eliminar slot?')">
                  <input type="hidden" name="accion" value="eliminar">
                  <input type="hidden" name="id" value="${s.idSlot}">
                  <button class="btn btn-sm btn-danger">
                    <i class="bi bi-trash"></i> Eliminar
                  </button>
                </form>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty slots}">
            <tr><td colspan="6" class="text-center text-muted py-4">Sin slots definidos.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </div>

</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
