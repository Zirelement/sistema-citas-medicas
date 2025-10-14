<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <div class="d-flex align-items-center justify-content-between mb-3">
    <h3 class="mb-0">Usuarios</h3>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/usuario?accion=nuevo">
      <i class="bi bi-plus-lg"></i> Nuevo
    </a>
  </div>

  <c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
  </c:if>

  <table class="table table-striped table-hover align-middle">
    <thead>
    <tr>
      <th>ID</th>
      <th>Usuario</th>
      <th>Rol</th>
      <th class="text-end">Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${lista}" var="u">
      <tr>
        <td>${u.idUsuario}</td>
        <td><c:out value="${u.nombreUsuario}"/></td>
        <td><c:out value="${u.rol}"/></td>
        <td class="text-end">
          <a class="btn btn-sm btn-warning" href="${pageContext.request.contextPath}/usuario?accion=editar&id=${u.idUsuario}">
            <i class="bi bi-pencil-square"></i> Editar
          </a>
          <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/usuario?accion=delete&id=${u.idUsuario}">
            <i class="bi bi-trash"></i> Eliminar
          </a>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty lista}">
      <tr><td colspan="4" class="text-center text-muted">No hay usuarios.</td></tr>
    </c:if>
    </tbody>
  </table>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>
