<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Panel Recepcionista"/>
<jsp:include page="/WEB-INF/views/_layout/header.jspf"/>

<h4 class="mb-3"><i class="bi bi-briefcase"></i> Panel — Recepcionista</h4>

<div class="row g-3">
  <div class="col-md-4">
    <a class="btn btn-light w-100 text-start border card-hover" href="${ctx}/paciente?accion=listar">
      <i class="bi bi-people me-2"></i> Gestionar Pacientes
    </a>
  </div>
  <div class="col-md-4">
    <a class="btn btn-light w-100 text-start border card-hover" href="${ctx}/cita?accion=listar">
      <i class="bi bi-calendar-event me-2"></i> Gestionar Citas
    </a>
  </div>
</div>

<jsp:include page="/WEB-INF/views/_layout/footer.jspf"/>
