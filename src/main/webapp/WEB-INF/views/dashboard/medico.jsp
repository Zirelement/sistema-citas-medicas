<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Panel Médico"/>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="d-flex justify-content-end mb-3">
  <a href="${ctx}/dashboard" class="btn btn-outline-secondary">
    <i class="bi bi-arrow-left"></i> Regresar al panel
  </a>
</div>

<c:if test="${not empty sessionScope.medEspecialidadNombre}">
  <div class="alert alert-success">
    <i class="bi bi-check2-circle"></i>
    Especialidad seleccionada: <b><c:out value="${sessionScope.medEspecialidadNombre}"/></b>.
  </div>
</c:if>
<c:if test="${empty sessionScope.medEspecialidadNombre}">
  <div class="alert alert-info">
    <i class="bi bi-info-circle"></i>
    Selecciona tu <b>especialidad</b> para ver tus citas.
  </div>
</c:if>

<h5 class="mb-2" id="especialidad">Selecciona tu especialidad</h5>
<div class="row g-3">
  <c:forEach var="e" items="${empty especialidades ? lista : especialidades}">
    <div class="col-12 col-sm-6 col-md-4 col-lg-3">
      <form method="post" action="${ctx}/medicoPreferencias">
        <input type="hidden" name="accion" value="seleccionarEspecialidad"/>
        <input type="hidden" name="id_especialidad" value="${e.idEspecialidad}"/>
        <button type="submit" class="btn btn-outline-primary w-100 text-start card-hover">
          <div class="d-flex align-items-center gap-3 py-3">
            <span class="rounded-circle border d-flex align-items-center justify-content-center" style="width:44px;height:44px">
              <i class="bi bi-clipboard2-pulse"></i>
            </span>
            <div>
              <h6 class="mb-1"><c:out value="${e.nombre}"/></h6>
              <span class="badge text-bg-light">Seleccionar</span>
            </div>
          </div>
        </button>
      </form>
    </div>
  </c:forEach>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>

