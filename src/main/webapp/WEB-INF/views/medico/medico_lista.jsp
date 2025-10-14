<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="mb-0">Médicos</h3>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/medico?accion=nuevo">
      <i class="bi bi-plus-lg"></i> Nuevo
    </a>
  </div>

  <table class="table table-striped table-hover align-middle">
    <thead>
    <tr>
      <th>ID</th>
      <th>Nombre</th>
      <th>Teléfono</th>
      <th>Especialidad</th>
      <th class="text-end">Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${lista}" var="m">
      <tr>
        <td><c:out value="${m.idMedico}"/></td>
        <td><c:out value="${m.nombres}"/> <c:out value="${m.apellidos}"/></td>
        <td><c:out value="${m.telefono}"/></td>
        <c:set var="espNombre" value="${empty especialidadById ? espMap[m.idEspecialidad] : especialidadById[m.idEspecialidad]}"/>
        <td><c:out value="${empty espNombre ? m.idEspecialidad : espNombre}"/></td>
        <td class="text-end">
          <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/medico?accion=editar&id=${m.idMedico}">
            <i class="bi bi-pencil-square"></i> Editar
          </a>
          <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/medico?accion=delete&id=${m.idMedico}">
            <i class="bi bi-trash"></i> Eliminar
          </a>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty lista}">
      <tr><td colspan="5" class="text-center text-muted">No hay médicos.</td></tr>
    </c:if>
    </tbody>
  </table>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
