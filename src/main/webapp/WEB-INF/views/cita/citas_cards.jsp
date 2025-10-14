<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Mis Citas</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    .badge-pill{border-radius:999px;padding:.35rem .6rem;font-weight:600}
    .card-cita{box-shadow:0 .25rem .75rem rgba(0,0,0,.05)}
    body{background:#f6f7fb;}
  </style>
</head>
<body>

<!-- NAVBAR simple -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand fw-bold" href="${ctx}/">Gestión Médica</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#topnav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="topnav">
      <ul class="navbar-nav me-auto"></ul>
      <div class="d-flex gap-2">
        <!-- Nuevo botón: Panel Médico (ajusta la URL si tu panel usa otra ruta) -->
        <a class="btn btn-outline-light" href="${ctx}/dashboard">
          <i class="bi bi-stethoscope"></i> Panel Médico
        </a>
        <a class="btn btn-outline-light" href="${ctx}/">
          <i class="bi bi-house"></i> Inicio
        </a>
        <a class="btn btn-light" href="${ctx}/logout">
          <i class="bi bi-box-arrow-right"></i> Salir
        </a>
      </div>
    </div>
  </div>
</nav>


<div class="container py-4">
  <h2 class="mb-3">Mis Citas</h2>

  <c:if test="${not empty filtroEspecialidadNombre}">
    <div class="alert alert-info">
      Mostrando citas de la especialidad: <strong>${filtroEspecialidadNombre}</strong>
    </div>
  </c:if>

  <!-- zona de mensajes -->
  <div id="msgZone"></div>

  <div class="row g-3">
    <c:forEach var="c" items="${lista}">
      <div class="col-12 col-md-6">
        <div class="card card-cita h-100" data-id="${c.idCita}">
          <div class="card-body">
            <div class="d-flex justify-content-between align-items-center mb-1">
              <h5 class="mb-0">
                <i class="bi bi-person-badge"></i>
                <c:out value="${pacientesById[c.idPaciente]}"/>
              </h5>
              <span class="badge badge-pill
                           ${c.estado == 'ATENDIDA' ? 'bg-success' : (c.estado == 'CANCELADA' ? 'bg-danger' : 'bg-warning text-dark')} estado-badge">
                <c:out value="${c.estado}"/>
              </span>
            </div>

            <div class="text-muted small mb-2">
              <i class="bi bi-calendar3"></i> ${c.fecha}
              &nbsp; <i class="bi bi-clock"></i> ${fn:substring(c.hora,0,5)}
            </div>

            <div class="mb-2">
              <div><strong>Médico</strong><br><c:out value="${medicosById[c.idMedico]}"/></div>
            </div>

            <div class="mb-2">
              <div><strong>Especialidad</strong><br>
                <c:out value="${medEspNombreByMedId[c.idMedico]}"/></div>
            </div>

            <c:if test="${not empty c.motivo}">
              <div class="mb-3">
                <div><strong>Motivo</strong></div>
                <div class="text-muted"><c:out value="${c.motivo}"/></div>
              </div>
            </c:if>

            <div class="d-flex gap-2">
              <button class="btn btn-sm btn-success btn-estado" data-estado="ATENDIDA">
                <i class="bi bi-check2-circle"></i> Atendida
              </button>
              <button class="btn btn-sm btn-outline-secondary btn-estado" data-estado="CANCELADA">
                <i class="bi bi-x-circle"></i> Cancelar
              </button>
            </div>

          </div>
        </div>
      </div>
    </c:forEach>

    <c:if test="${empty lista}">
      <div class="col-12">
        <div class="alert alert-secondary">No hay citas para mostrar.</div>
      </div>
    </c:if>
  </div>
</div>

<footer class="border-top py-4 mt-4">
  <div class="container small text-secondary text-center">Proyecto LP1 Gestion Medica</div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  const CTX = '${ctx}';

  function showMsg(ok, text){
    const zone = document.getElementById('msgZone');
    const div = document.createElement('div');
    div.className = 'alert ' + (ok ? 'alert-success' : 'alert-danger');
    div.textContent = text;
    zone.innerHTML = '';
    zone.appendChild(div);
    setTimeout(() => { div.remove(); }, 3500);
  }

  async function postEstado(id, estadoTxt){
    const body = new URLSearchParams();
    body.append('action','updateEstado');
    body.append('id', id);
    body.append('estado', estadoTxt);
    const r = await fetch(CTX + '/cita', {
      method: 'POST',
      headers: {'Content-Type':'application/x-www-form-urlencoded'},
      body
    });
    if(!r.ok) throw new Error('HTTP '+r.status);
    return await r.json();
  }

  document.querySelectorAll('.btn-estado').forEach(btn => {
    btn.addEventListener('click', async () => {
      const card = btn.closest('.card');
      const id   = card?.dataset.id;
      const est  = btn.dataset.estado; // ATENDIDA | CANCELADA
      if (!id || !est) return;

      try{
        const res = await postEstado(id, est);
        if(res.ok){
          const badge = card.querySelector('.estado-badge');
          badge.textContent = est;
          badge.classList.remove('bg-warning','text-dark','bg-success','bg-danger');
          if(est === 'ATENDIDA'){ badge.classList.add('bg-success'); }
          else if(est === 'CANCELADA'){ badge.classList.add('bg-danger'); }
          showMsg(true, 'Cita #' + id + ' actualizada a ' + est + '.');
        }else{
          showMsg(false, res.msg || 'No se pudo actualizar.');
        }
      }catch(err){
        showMsg(false, 'Error de red: ' + err.message);
      }
    });
  });
</script>
</body>
</html>
