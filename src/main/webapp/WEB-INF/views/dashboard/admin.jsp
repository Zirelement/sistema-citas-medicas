<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="pageTitle" value="Dashboard Admin"/>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<h2 class="mb-4">Bienvenido, <span class="text-primary">${sessionScope.usuario}</span></h2>

<div class="row g-4">
  <div class="col-md-4">
    <a href="${ctx}/usuario?accion=listar" class="text-decoration-none">
      <div class="card card-hover shadow-sm">
        <div class="card-body text-center py-5">
          <i class="bi bi-people fs-1 text-primary"></i>
          <h5 class="mt-3 mb-1">Gestión de Usuarios</h5>
          <small class="text-secondary">Crear, editar y eliminar cuentas</small>
        </div>
      </div>
    </a>
  </div>

  <div class="col-md-4">
    <a href="${ctx}/medico?accion=listar" class="text-decoration-none">
      <div class="card card-hover shadow-sm">
        <div class="card-body text-center py-5">
          <i class="bi bi-badge-sd fs-1 text-primary"></i>
          <h5 class="mt-3 mb-1">Gestión de Médicos</h5>
          <small class="text-secondary">Alta, edición y listado</small>
        </div>
      </div>
    </a>
  </div>

  <div class="col-md-4">
    <a href="${ctx}/especialidad?accion=listar" class="text-decoration-none">
      <div class="card card-hover shadow-sm">
        <div class="card-body text-center py-5">
          <i class="bi bi-journal-medical fs-1 text-primary"></i>
          <h5 class="mt-3 mb-1">Especialidades</h5>
          <small class="text-secondary">Administrar tipos de especialidad</small>
        </div>
      </div>
    </a>
  </div>

  <div class="col-md-4">
    <a href="${ctx}/paciente?accion=listar" class="text-decoration-none">
      <div class="card card-hover shadow-sm">
        <div class="card-body text-center py-5">
          <i class="bi bi-person-vcard fs-1 text-primary"></i>
          <h5 class="mt-3 mb-1">Pacientes</h5>
          <small class="text-secondary">Registro y consultas</small>
        </div>
      </div>
    </a>
  </div>

  <div class="col-md-4">
    <a href="${ctx}/cita?accion=listar" class="text-decoration-none">
      <div class="card card-hover shadow-sm">
        <div class="card-body text-center py-5">
          <i class="bi bi-calendar-check fs-1 text-primary"></i>
          <h5 class="mt-3 mb-1">Citas</h5>
          <small class="text-secondary">Agendar y revisar citas</small>
        </div>
      </div>
    </a>
  </div>

  <div class="col-md-4">
    <div class="card card-hover shadow-sm">
      <div class="card-body text-center py-5">
        <i class="bi bi-bar-chart-line fs-1 text-primary"></i>
        <h5 class="mt-3 mb-1">Reportes de Citas</h5>
        <small class="text-secondary">Consultas avanzadas</small>
      </div>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>


