<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="mb-0">Pacientes</h3>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/paciente?accion=nuevo">
      <i class="bi bi-plus-lg"></i> Nuevo
    </a>
  </div>

  <table class="table table-striped table-hover align-middle">
    <thead>
    <tr>
      <th>#</th>
      <th>DNI</th>
      <th>Nombre</th>
      <th>Correo</th>
      <th>Teléfono</th>
      <th class="text-end">Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${lista}" var="p" varStatus="s">
      <tr>
        <td>${s.index + 1}</td>
        <td><c:out value="${p.dni}"/></td>
        <td><c:out value="${p.nombres}"/> <c:out value="${p.apellidos}"/></td>
        <td><c:out value="${p.correo}"/></td>
        <td><c:out value="${p.telefono}"/></td>
        <td class="text-end">
          <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/paciente?accion=editar&id=${p.idPaciente}">
            <i class="bi bi-pencil-square"></i> Editar
          </a>
          <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/paciente?accion=delete&id=${p.idPaciente}">
            <i class="bi bi-trash"></i> Eliminar
          </a>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty lista}">
      <tr><td colspan="6" class="text-center text-muted">No hay pacientes.</td></tr>
    </c:if>
    </tbody>
  </table>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>

