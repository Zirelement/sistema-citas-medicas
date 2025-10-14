<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Panel Recepción"/>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="d-flex justify-content-end mb-3">
  <a href="${ctx}/dashboard" class="btn btn-outline-secondary">
    <i class="bi bi-arrow-left"></i> Regresar al panel
  </a>
</div>

<h2 class="mb-4">Bienvenida/o, <span class="text-primary">${sessionScope.usuario}</span></h2>

<div class="row g-4">
  <!-- Pacientes -->
  <div class="col-md-6">
    <div class="card shadow-sm h-100">
      <div class="card-body">
        <div class="d-flex align-items-center justify-content-between">
          <div class="d-flex align-items-center gap-3">
            <i class="bi bi-person-vcard fs-1 text-primary"></i>
            <div>
              <h5 class="mb-1">Pacientes</h5>
              <small class="text-secondary">Registro y administración</small>
            </div>
          </div>
          <div class="btn-group">
            <a class="btn btn-primary" href="${ctx}/paciente?accion=nuevo">
              <i class="bi bi-plus-lg"></i> Nuevo
            </a>
            <a class="btn btn-outline-primary" href="${ctx}/paciente?accion=listar">
              <i class="bi bi-list-ul"></i> Listar
            </a>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Citas -->
  <div class="col-md-6">
    <div class="card shadow-sm h-100">
      <div class="card-body">
        <div class="d-flex align-items-center justify-content-between">
          <div class="d-flex align-items-center gap-3">
            <i class="bi bi-calendar-check fs-1 text-primary"></i>
            <div>
              <h5 class="mb-1">Citas</h5>
              <small class="text-secondary">Programación y seguimiento</small>
            </div>
          </div>
          <div class="btn-group">
            <a class="btn btn-primary" href="${ctx}/cita?accion=nuevo">
              <i class="bi bi-calendar-plus"></i> Agendar
            </a>
            <a class="btn btn-outline-primary" href="${ctx}/cita?accion=listar">
              <i class="bi bi-list-ul"></i> Listar
            </a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>

