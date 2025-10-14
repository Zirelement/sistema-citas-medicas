<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="mb-0">Especialidades</h3>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/especialidad?accion=nuevo">
      <i class="bi bi-plus-lg"></i> Nuevo
    </a>
  </div>

  <table class="table table-striped table-hover align-middle">
    <thead>
    <tr>
      <th>#</th>
      <th>Nombre</th>
      <th class="text-end">Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${lista}" var="e" varStatus="s">
      <tr>
        <td>${s.index + 1}</td>
        <td><c:out value="${e.nombre}"/></td>
        <td class="text-end">
          <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/especialidad?accion=editar&id=${e.idEspecialidad}">
            <i class="bi bi-pencil-square"></i> Editar
          </a>
          <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/especialidad?accion=delete&id=${e.idEspecialidad}">
            <i class="bi bi-trash"></i> Eliminar
          </a>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty lista}">
      <tr><td colspan="3" class="text-center text-muted">No hay especialidades.</td></tr>
    </c:if>
    </tbody>
  </table>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
