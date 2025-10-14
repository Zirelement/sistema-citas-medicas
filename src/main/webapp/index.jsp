<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!-- Cargar datos desde el servlet (medicos, especialidades, etc.) -->
<c:import url="/home-data" />

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Gestión Médica</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    body { background: #f6f7fb; }
    .navbar-brand { font-weight: 700; letter-spacing:.2px; }
    .nav-link { font-weight: 500; }

    /* Hero */
    .carousel, .carousel-item { position: relative; }
    .carousel-item img { display:block; width:100%; height:auto; max-height:800px; object-fit:cover; }
    .hero-overlay { position:absolute; inset:0; z-index:1; pointer-events:none;
      background: linear-gradient(180deg, rgba(0,0,0,.55) 0%, rgba(0,0,0,.25) 50%, rgba(0,0,0,.55) 100%); }
    .hero-caption { position:absolute; inset:0; z-index:2; display:grid; place-items:center; text-align:center; color:#fff; padding:clamp(16px,4vw,48px); }
    #hero .hero-caption { pointer-events: none; }
    #hero .hero-caption .btn, #hero .hero-caption a, #hero .hero-caption input, #hero .hero-caption button { pointer-events: auto; }
    #hero .carousel-control-prev, #hero .carousel-control-next { z-index: 10; }

    .section-title { font-weight:800; letter-spacing:.2px; }
    .card-hover { transition: transform .12s ease, box-shadow .12s ease; }
    .card-hover:hover { transform: translateY(-3px); box-shadow: 0 .75rem 1.5rem rgba(0,0,0,.08); }
    .icon-pill { width:48px; height:48px; border-radius:50%; display:flex; align-items:center; justify-content:center; background:#eef2ff; }
    footer { background:#fff; }

    .img-especialidad{ width:100%; aspect-ratio:16/9; object-fit:cover; display:block; }

    .pill-ok {
      font-size:.8rem; padding:.15rem .5rem; border-radius:999px;
      background:#e8f7ed; color:#1e7e34; border:1px solid #c9eed5; margin-left:.5rem;
    }
  </style>
</head>
<body>
<c:set var="logeado" value="${not empty sessionScope.rol}" />

<!-- NAV -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top">
  <div class="container">
    <a class="navbar-brand" href="${ctx}/">Gestión Médica</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mnav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="mnav">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link" href="#especialidades">Especialidades</a></li>
        <li class="nav-item"><a class="nav-link" href="#medicos">Médicos</a></li>
        <li class="nav-item"><a class="nav-link" href="#como-funciona">Cómo funciona</a></li>
        <li class="nav-item"><a class="nav-link" href="#contacto">Contacto</a></li>
      </ul>

      <div class="d-flex gap-2">
        <button type="button" class="btn btn-light" data-bs-toggle="modal" data-bs-target="#loginModal">
          <i class="bi bi-box-arrow-in-right"></i> Ingresar
        </button>
        <div class="btn-group">
          <button type="button" class="btn btn-outline-light dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
            <i class="bi bi-person-plus"></i> Registrarse
          </button>
          <ul class="dropdown-menu dropdown-menu-end">
            <li><a href="#" class="dropdown-item" data-bs-toggle="modal" data-bs-target="#registroPacienteModal">
              <i class="bi bi-heart-pulse"></i> Paciente</a>
            </li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</nav>

<!-- MODAL: Ingresar -->
<div class="modal fade" id="loginModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <form id="loginForm" class="modal-content" method="post" action="${ctx}/login">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-box-arrow-in-right"></i> Ingresar</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <c:if test="${not empty error}">
          <div class="alert alert-danger">${error}</div>
        </c:if>
        <div class="mb-3">
          <label class="form-label">Usuario o correo</label>
          <input id="login-username" class="form-control" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Contraseña</label>
          <input id="login-password" type="password" class="form-control" required>
        </div>
        <!-- aliases ocultos -->
        <input type="hidden" name="username"   id="f-username">
        <input type="hidden" name="usuario"    id="f-usuario">
        <input type="hidden" name="txtUsuario" id="f-txtUsuario">
        <input type="hidden" name="email"      id="f-email">
        <input type="hidden" name="password"   id="f-password">
        <input type="hidden" name="clave"      id="f-clave">
        <input type="hidden" name="txtClave"   id="f-txtClave">
        <input type="hidden" name="contrasena" id="f-contrasena">
        <input type="hidden" name="accion" value="login">
        <input type="hidden" name="action" value="login">
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button class="btn btn-primary">Ingresar</button>
      </div>
    </form>
  </div>
</div>

<!-- MODAL: Registro de Paciente -->
<div class="modal fade" id="registroPacienteModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <form class="modal-content" method="post" action="${ctx}/registro-paciente">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-heart-pulse"></i> Registro de Paciente</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <c:if test="${not empty errorRegistro}">
          <div class="alert alert-danger">${errorRegistro}</div>
        </c:if>
        <input type="hidden" name="accion" value="insert">
        <input type="hidden" name="action" value="insert">
        <div class="row g-3">
          <div class="col-md-3"><label class="form-label">DNI</label><input name="dni" class="form-control" required></div>
          <div class="col-md-4"><label class="form-label">Nombres</label><input name="nombres" class="form-control" required></div>
          <div class="col-md-5"><label class="form-label">Apellidos</label><input name="apellidos" class="form-control" required></div>
          <div class="col-md-4"><label class="form-label">Fecha de Nacimiento</label><input type="date" name="fechaNacimiento" class="form-control"></div>
          <div class="col-md-3">
            <label class="form-label">Sexo</label>
            <select name="sexo" class="form-select"><option value="">--</option><option value="M">Masculino</option><option value="F">Femenino</option></select>
          </div>
          <div class="col-md-5"><label class="form-label">Correo</label><input type="email" name="correo" class="form-control"></div>
          <div class="col-md-6"><label class="form-label">Teléfono</label><input name="telefono" class="form-control"></div>
          <div class="col-md-6"><label class="form-label">Dirección</label><input name="direccion" class="form-control"></div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button class="btn btn-primary"><i class="bi bi-person-plus"></i> Registrarme</button>
      </div>
    </form>
  </div>
</div>

<!-- MODAL AVISO: Debe estar registrado -->
<div class="modal fade" id="registroRequeridoModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-info-circle"></i> Registro requerido</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        Para agendar una cita <strong>debes estar registrado como paciente</strong>.
        ¿Deseas registrarte ahora o ya estás registrado?
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="button" class="btn btn-outline-primary" id="btnAvisoRegistrarme">
          <i class="bi bi-person-plus"></i> Registrarme ahora
        </button>
        <button type="button" class="btn btn-primary" id="btnAvisoYaEstoy">
          <i class="bi bi-check2-circle"></i> Ya estoy registrado
        </button>
      </div>
    </div>
  </div>
</div>

<!-- MODAL: Cita Express -->
<div class="modal fade" id="citaExpressModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <form id="citaExpressForm" class="modal-content" method="post" action="${ctx}/cita">
      <div class="modal-header">
        <h5 class="modal-title"><i class="bi bi-calendar-plus"></i> Agendar cita</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <!-- Alert dinámico (éxito/error) -->
        <div id="cx-alert" class="alert d-none" role="alert"></div>

        <input type="hidden" name="accion" value="insertPublic"/>
        <input type="hidden" name="action" value="insertPublic"/>

        <div class="row g-3">
          <div class="col-md-3">
            <label class="form-label">DNI</label>
            <input name="dni" class="form-control" required maxlength="12" autocomplete="off">
            <div id="dni-hint" class="form-text"></div>
          </div>
          <div class="col-md-5">
            <label class="form-label">Nombres <span id="pill-nombres" class="pill-ok d-none">Cargado</span></label>
            <input name="nombres" class="form-control" required>
          </div>
          <div class="col-md-4">
            <label class="form-label">Apellidos <span id="pill-apellidos" class="pill-ok d-none">Cargado</span></label>
            <input name="apellidos" class="form-control" required>
          </div>

          <div class="col-md-4">
            <label class="form-label">Especialidad</label>
            <select id="cx-especialidad" name="idEspecialidad" class="form-select" required>
              <option value="">Seleccione</option>
              <c:forEach var="e" items="${especialidades}">
                <option value="${e.idEspecialidad}"><c:out value="${e.nombre}"/></option>
              </c:forEach>
            </select>
          </div>

          <div class="col-md-4">
            <label class="form-label">Médico</label>
            <select id="cx-medico" name="idMedico" class="form-select">
              <option value="">(Cualquiera)</option>
              <c:forEach var="m" items="${medicos}">
                <option value="${m.idMedico}" data-esp="${m.idEspecialidad}">
                  <c:out value="${m.nombres}"/> <c:out value="${m.apellidos}"/>
                </option>
              </c:forEach>
            </select>
          </div>

          <div class="col-md-2">
            <label class="form-label">Fecha</label>
            <input id="cx-fecha" type="date" name="fecha" class="form-control" required>
          </div>
          <div class="col-md-2">
            <label class="form-label">Hora</label>
            <input type="time" name="hora" class="form-control" step="900" required>
          </div>

          <div class="col-md-6">
            <label class="form-label">Correo <span id="pill-correo" class="pill-ok d-none">Cargado</span></label>
            <input name="correo" type="email" class="form-control" autocomplete="off">
          </div>
          <div class="col-md-6">
            <label class="form-label">Teléfono <span id="pill-telefono" class="pill-ok d-none">Cargado</span></label>
            <input name="telefono" class="form-control" autocomplete="off">
          </div>

          <div class="col-12">
            <label class="form-label">Motivo (opcional)</label>
            <textarea name="motivo" rows="2" class="form-control"></textarea>
          </div>
        </div>

        <div id="cx-check-wrap" class="form-check mt-3">
          <input class="form-check-input" type="checkbox" id="cx-check">
          <label class="form-check-label" for="cx-check">
            Confirmo que <strong>estoy registrado como paciente</strong>.
          </label>
          <div class="form-text">
            ¿Aún no estás registrado? <a href="#" id="cx-link-registrarme">Regístrame ahora</a>.
          </div>
        </div>

        <div class="form-text mt-2">
          * El sistema validará tus datos como paciente al confirmar la cita.
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button id="cx-btn-confirmar" class="btn btn-primary"><i class="bi bi-calendar2-plus"></i> Confirmar cita</button>
      </div>
    </form>
  </div>
</div>

<!-- HERO -->
<section>
  <div id="hero" class="carousel slide" data-bs-ride="carousel" data-bs-interval="6000">
    <div class="carousel-indicators">
      <button type="button" data-bs-target="#hero" data-bs-slide-to="0" class="active"></button>
      <button type="button" data-bs-target="#hero" data-bs-slide-to="1"></button>
      <button type="button" data-bs-target="#hero" data-bs-slide-to="2"></button>
      <button type="button" data-bs-target="#hero" data-bs-slide-to="3"></button>
    </div>

    <div class="carousel-inner">
      <div class="carousel-item active">
        <img src="${ctx}/images/1m.png" alt="Centro médico">
        <div class="hero-overlay"></div>
        <div class="hero-caption">
          <div>
            <h1 class="display-5 mb-3">Salud a un clic</h1>
            <p class="lead mb-4">Agenda tus citas y lleva el seguimiento de tu atención médica.</p>
            <c:choose>
              <c:when test="${logeado}">
                <a href="${ctx}/cita?accion=nuevo" class="btn btn-lg btn-primary"><i class="bi bi-calendar-plus"></i> Agendar cita</a>
              </c:when>
              <c:otherwise>
                <button class="btn btn-lg btn-primary js-cita-express" data-especialidad="" data-medico="">
                  <i class="bi bi-calendar-plus"></i> Agendar cita
                </button>
              </c:otherwise>
            </c:choose>
            <a href="#especialidades" class="btn btn-lg btn-outline-light ms-2">Ver especialidades</a>
          </div>
        </div>
      </div>

      <div class="carousel-item">
        <img src="${ctx}/images/2m.png" alt="Equipo médico">
        <div class="hero-overlay"></div>
        <div class="hero-caption">
          <div>
            <h1 class="display-6 mb-3">Médicos certificados</h1>
            <p class="lead mb-4">Un equipo con experiencia y vocación de servicio.</p>
            <a href="#medicos" class="btn btn-lg btn-primary">Conocer médicos</a>
          </div>
        </div>
      </div>

      <div class="carousel-item">
        <img src="${ctx}/images/3m.png" alt="Especialidades médicas">
        <div class="hero-overlay"></div>
        <div class="hero-caption">
          <div>
            <h1 class="display-6 mb-3">Todas tus especialidades</h1>
            <p class="lead mb-4">Desde medicina general hasta subespecialidades.</p>
            <a href="#especialidades" class="btn btn-lg btn-outline-light">Explorar especialidades</a>
          </div>
        </div>
      </div>

      <div class="carousel-item">
        <img src="${ctx}/images/4m.png" alt="Tecnología médica">
        <div class="hero-overlay"></div>
        <div class="hero-caption">
          <div>
            <h1 class="display-6 mb-3">Tecnología de punta</h1>
            <p class="lead mb-4">Equipamiento moderno para un diagnóstico preciso.</p>
            <a href="#especialidades" class="btn btn-lg btn-primary">Ver servicios</a>
          </div>
        </div>
      </div>
    </div>

    <button class="carousel-control-prev" type="button" data-bs-target="#hero" data-bs-slide="prev">
      <span class="carousel-control-prev-icon"></span><span class="visually-hidden">Anterior</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#hero" data-bs-slide="next">
      <span class="carousel-control-next-icon"></span><span class="visually-hidden">Siguiente</span>
    </button>
  </div>
</section>

<!-- ESPECIALIDADES -->
<section id="especialidades" class="py-5">
  <div class="container">
    <div class="d-flex justify-content-between align-items-end mb-3">
      <h2 class="section-title mb-0">Especialidades</h2>
      <span></span>
    </div>

    <div class="row g-3">
      <c:forEach var="e" items="${especialidades}">
        <c:set var="norm" value="${fn:trim(e.nombre)}" />
        <c:set var="norm" value="${fn:replace(norm,' ','')}" />
        <c:set var="norm" value="${fn:replace(norm,'á','a')}" />
        <c:set var="norm" value="${fn:replace(norm,'é','e')}" />
        <c:set var="norm" value="${fn:replace(norm,'í','i')}" />
        <c:set var="norm" value="${fn:replace(norm,'ó','o')}" />
        <c:set var="norm" value="${fn:replace(norm,'ú','u')}" />
        <c:set var="norm" value="${fn:replace(norm,'Á','A')}" />
        <c:set var="norm" value="${fn:replace(norm,'É','E')}" />
        <c:set var="norm" value="${fn:replace(norm,'Í','I')}" />
        <c:set var="norm" value="${fn:replace(norm,'Ó','O')}" />
        <c:set var="norm" value="${fn:replace(norm,'Ú','U')}" />
        <c:set var="norm" value="${fn:replace(norm,'ñ','n')}" />
        <c:set var="norm" value="${fn:replace(norm,'Ñ','N')}" />

        <div class="col-12 col-sm-6 col-lg-4">
          <div class="card card-hover h-100">
            <img src="${ctx}/images/${norm}.png" class="card-img-top img-especialidad" alt="${e.nombre}" loading="lazy">
            <div class="card-body">
              <h5 class="mb-1"><c:out value="${e.nombre}"/></h5>
              <p class="text-muted mb-2">Atención especializada y cercana.</p>

              <c:choose>
                <c:when test="${logeado}">
                  <a href="${ctx}/cita?accion=nuevo&especialidad=${e.idEspecialidad}" class="btn btn-sm btn-primary">
                    <i class="bi bi-calendar2-plus"></i> Agendar
                  </a>
                </c:when>
                <c:otherwise>
                  <button class="btn btn-sm btn-primary js-cita-express"
                          data-especialidad="${e.idEspecialidad}">
                    <i class="bi bi-calendar2-plus"></i> Agendar
                  </button>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>
      </c:forEach>

      <c:if test="${empty especialidades}">
        <div class="text-center text-muted">No hay especialidades registradas.</div>
      </c:if>
    </div>
  </div>
</section>

<!-- MÉDICOS -->
<section id="medicos" class="py-5 bg-white">
  <div class="container">
    <div class="d-flex justify-content-between align-items-end mb-3">
      <h2 class="section-title mb-0">Nuestros Médicos</h2>
      <span></span>
    </div>

    <div class="row g-3">
      <c:forEach var="m" items="${medicos}">
        <c:set var="nombreLower" value="${fn:toLowerCase(m.nombres)}" />
        <c:set var="src" value="${ctx}/medicos/${m.idMedico}.jpg" />
        <c:choose>
          <c:when test="${fn:contains(nombreLower,'ana')}">
            <c:set var="src" value="${ctx}/images/ana.png" />
          </c:when>
          <c:when test="${fn:contains(nombreLower,'cirilin')}">
            <c:set var="src" value="${ctx}/images/cirilin.png" />
          </c:when>
          <c:when test="${fn:contains(nombreLower,'julia')}">
            <c:set var="src" value="${ctx}/images/julia.png" />
          </c:when>
          <c:when test="${fn:contains(nombreLower,'maruja')}">
            <c:set var="src" value="${ctx}/images/maruja.png" />
          </c:when>
        </c:choose>

        <div class="col-12 col-sm-6 col-lg-4">
          <div class="card card-hover h-100">
            <img src="${src}" class="card-img-top" alt="${m.nombres} ${m.apellidos}" style="object-fit:cover;height:220px;">
            <div class="card-body">
              <h5 class="card-title mb-1"><c:out value="${m.nombres}"/> <c:out value="${m.apellidos}"/></h5>
              <p class="text-muted mb-2">Médico del staff</p>
              <c:choose>
                <c:when test="${logeado}">
                  <a href="${ctx}/cita?accion=nuevo&id_medico=${m.idMedico}" class="btn btn-sm btn-primary">
                    <i class="bi bi-calendar2-plus"></i> Agendar con <c:out value="${m.nombres}"/>
                  </a>
                </c:when>
                <c:otherwise>
                  <button class="btn btn-sm btn-primary js-cita-express"
                          data-medico="${m.idMedico}" data-especialidad="${m.idEspecialidad}">
                    <i class="bi bi-calendar2-plus"></i> Agendar con <c:out value="${m.nombres}"/>
                  </button>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>
      </c:forEach>

      <c:if test="${empty medicos}">
        <div class="text-center text-muted">No hay médicos registrados.</div>
      </c:if>
    </div>
  </div>
</section>

<!-- CÓMO FUNCIONA -->
<section id="como-funciona" class="py-5">
  <div class="container">
    <h2 class="section-title mb-4">¿Cómo funciona?</h2>
    <div class="row g-3">
      <div class="col-md-4"><div class="card h-100 card-hover"><div class="card-body">
        <div class="icon-pill mb-3"><i class="bi bi-search fs-5 text-primary"></i></div>
        <h5>1. Elige una especialidad</h5><p class="text-muted">Explora y selecciona la atención que necesitas.</p>
      </div></div></div>
      <div class="col-md-4"><div class="card h-100 card-hover"><div class="card-body">
        <div class="icon-pill mb-3"><i class="bi bi-calendar-check fs-5 text-primary"></i></div>
        <h5>2. Agenda la cita</h5><p class="text-muted">Escoge fecha y hora disponibles.</p>
      </div></div></div>
      <div class="col-md-4"><div class="card h-100 card-hover"><div class="card-body">
        <div class="icon-pill mb-3"><i class="bi bi-heart-pulse fs-5 text-primary"></i></div>
        <h5>3. Recibe atención</h5><p class="text-muted">Te acompañamos en todo el proceso.</p>
      </div></div></div>
    </div>
    <div class="text-center mt-4">
      <c:choose>
        <c:when test="${logeado}">
          <a href="${ctx}/cita?accion=nuevo" class="btn btn-lg btn-primary"><i class="bi bi-calendar-plus"></i> Agendar ahora</a>
        </c:when>
        <c:otherwise>
          <button class="btn btn-lg btn-primary js-cita-express" data-especialidad="" data-medico="">
            <i class="bi bi-calendar-plus"></i> Agendar ahora
          </button>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</section>

<!-- CONTACTO -->
<section id="contacto" class="py-5 bg-white">
  <div class="container">
    <div class="row g-4">
      <div class="col-lg-6">
        <h3 class="section-title">Contáctanos</h3>
        <ul class="list-unstyled text-muted mb-0">
          <li><i class="bi bi-geo-alt me-2"></i> Av. Salud 123, Ciudad</li>
          <li><i class="bi bi-telephone me-2"></i> (01) 123-4567</li>
          <li><i class="bi bi-envelope me-2"></i> contacto@centrodesalud.com</li>
        </ul>
      </div>
      <div class="col-lg-6">
        <div class="card shadow-sm"><div class="card-body">
          <h5 class="mb-3">Escríbenos</h5>
          <form>
            <div class="row g-3">
              <div class="col-md-6"><input class="form-control" placeholder="Nombre"></div>
              <div class="col-md-6"><input class="form-control" placeholder="Correo"></div>
              <div class="col-12"><textarea class="form-control" rows="3" placeholder="Mensaje"></textarea></div>
            </div>
            <button class="btn btn-primary mt-3" type="button">Enviar</button>
          </form>
        </div></div>
      </div>
    </div>
  </div>
</section>

<footer class="border-top py-4">
  <div class="container small text-secondary text-center">&copy; 2025 Centro de Salud Privado</div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // Aliases para login
  (function(){
    const u = document.getElementById('login-username');
    const p = document.getElementById('login-password');
    function sync(){
      const vU = u.value.trim(), vP = p.value;
      ['f-username','f-usuario','f-txtUsuario','f-email'].forEach(id => { const x=document.getElementById(id); if(x) x.value=vU; });
      ['f-password','f-clave','f-txtClave','f-contrasena'].forEach(id => { const x=document.getElementById(id); if(x) x.value=vP; });
    }
    if(u && p){
      u.addEventListener('input', sync);
      p.addEventListener('input', sync);
      window.addEventListener('DOMContentLoaded', sync);
      const form = document.getElementById('loginForm'); form && form.addEventListener('submit', sync);
    }
  })();

  // ===== Config general =====
  const CTX = '${ctx}';
  const LOGEADO = ${empty sessionScope.rol ? 'false' : 'true'};
  const CITA_ERR = `<c:out value='${param.citaErr}'/>`;   // puede venir vacío
  const CITA_OK  = `<c:out value='${param.citaOk}'/>`;    // "1" si ok

  async function fetchJSON(url) {
    const r = await fetch(url, { headers: { 'Accept': 'application/json' } });
    if (!r.ok) throw new Error('HTTP ' + r.status);
    return await r.json();
  }

  async function lookupPacientePorDni(dniStr){
    const url = CTX + '/api/paciente?dni=' + encodeURIComponent(dniStr);
    const data = await fetchJSON(url).catch(() => null);
    if (data && data.found) return data;
    return null;
  }

  (function(){
    const selEsp = document.getElementById('cx-especialidad');
    const selMed = document.getElementById('cx-medico');
    const fecha  = document.getElementById('cx-fecha');
    const wrap   = document.getElementById('cx-check-wrap');
    const check  = document.getElementById('cx-check');
    const btnC   = document.getElementById('cx-btn-confirmar');

    const form   = document.getElementById('citaExpressForm');
    const iDni   = form ? form.querySelector('input[name="dni"]') : null;
    const iNom   = form ? form.querySelector('input[name="nombres"]') : null;
    const iApe   = form ? form.querySelector('input[name="apellidos"]') : null;
    const iCor   = form ? form.querySelector('input[name="correo"]') : null;
    const iTel   = form ? form.querySelector('input[name="telefono"]') : null;
    const pillN  = document.getElementById('pill-nombres');
    const pillA  = document.getElementById('pill-apellidos');
    const pillC  = document.getElementById('pill-correo');
    const pillT  = document.getElementById('pill-telefono');
    const dniHint= document.getElementById('dni-hint');

    const alertBox = document.getElementById('cx-alert');

    function showAlert(type, msg){
      if(!alertBox) return;
      alertBox.className = 'alert alert-' + type;
      alertBox.textContent = msg || '';
    }
    function hideAlert(){
      if(!alertBox) return;
      alertBox.className = 'alert d-none';
      alertBox.textContent = '';
    }

    if (fecha){
      const hoy = new Date(); hoy.setHours(0,0,0,0);
      fecha.min = hoy.toISOString().slice(0,10);
    }

    function filtrarMedicos(idEsp, preselect){
      if(!selMed) return;
      [].forEach.call(selMed.options, function(opt, idx){
        if(idx === 0){ opt.hidden = false; return; }
        const mostrar = !idEsp || String(opt.dataset.esp) === String(idEsp);
        opt.hidden = !mostrar;
      });
      if(preselect){
        selMed.value = String(preselect);
        const o = selMed.selectedOptions[0];
        if(o && o.hidden) selMed.value = "";
      }else{
        const o = selMed.selectedOptions[0];
        if(o && o.hidden) selMed.value = "";
      }
    }

    function updateConfirmState(){
      if (!wrap) return;
      if (LOGEADO){
        wrap.classList.add('d-none');
        if(btnC) btnC.disabled = false;
      }else{
        wrap.classList.remove('d-none');
        if(btnC) btnC.disabled = !(check && check.checked);
      }
    }

    selEsp && selEsp.addEventListener('change', function(){
      filtrarMedicos(this.value, null);
    });
    check && check.addEventListener('change', updateConfirmState);

    // --- Lanzar modal desde botones ---
    let pending = {esp:"", med:""};
    function openCitaExpress(idEsp, idMed){
      if(selEsp && idEsp){ selEsp.value = idEsp; }
      filtrarMedicos(idEsp, idMed);
      check && (check.checked = false);
      updateConfirmState();
      hideAlert();
      new bootstrap.Modal(document.getElementById('citaExpressModal')).show();
    }

    document.querySelectorAll('.js-cita-express').forEach(btn => {
      btn.addEventListener('click', () => {
        const idEsp = btn.getAttribute('data-especialidad') || "";
        const idMed = btn.getAttribute('data-medico') || "";
        pending = {esp:idEsp, med:idMed};
        if (LOGEADO){
          openCitaExpress(idEsp, idMed);
        }else{
          new bootstrap.Modal(document.getElementById('registroRequeridoModal')).show();
        }
      });
    });

    // Aviso: acciones
    const btnAvisoYaEstoy = document.getElementById('btnAvisoYaEstoy');
    const btnAvisoRegistrarme = document.getElementById('btnAvisoRegistrarme');
    btnAvisoYaEstoy && btnAvisoYaEstoy.addEventListener('click', () => {
      const m = bootstrap.Modal.getInstance(document.getElementById('registroRequeridoModal'));
      m && m.hide();
      openCitaExpress(pending.esp, pending.med);
    });
    btnAvisoRegistrarme && btnAvisoRegistrarme.addEventListener('click', () => {
      const m = bootstrap.Modal.getInstance(document.getElementById('registroRequeridoModal'));
      m && m.hide();
      new bootstrap.Modal(document.getElementById('registroPacienteModal')).show();
    });

    // Link dentro del modal de cita para ir a registro
    const linkReg = document.getElementById('cx-link-registrarme');
    linkReg && linkReg.addEventListener('click', function(e){
      e.preventDefault();
      const c = bootstrap.Modal.getInstance(document.getElementById('citaExpressModal'));
      c && c.hide();
      new bootstrap.Modal(document.getElementById('registroPacienteModal')).show();
    });

    // ===== Autocompletar por DNI =====
    function toggleBadge(el, on){ if (!el) return; el.classList.toggle('d-none', !on); }
    function setIf(val, target){
      if (!target) return;
      if (val && String(val).trim().length > 0) target.value = val;
    }
    async function onDniChange(){
      if (!iDni) return;
      const dni = iDni.value.trim();
      toggleBadge(pillN,false); toggleBadge(pillA,false); toggleBadge(pillC,false); toggleBadge(pillT,false);
      if (dni.length < 6){ dniHint.textContent = ''; return; }

      dniHint.textContent = 'Buscando paciente…';
      const data = await lookupPacientePorDni(dni).catch(() => null);
      dniHint.textContent = '';

      if (data){
        setIf(data.nombres,   iNom);     toggleBadge(pillN, !!data.nombres);
        setIf(data.apellidos, iApe);     toggleBadge(pillA, !!data.apellidos);
        setIf(data.correo,    iCor);     toggleBadge(pillC, !!data.correo);
        setIf(data.telefono,  iTel);     toggleBadge(pillT, !!data.telefono);
      }
    }
    if (iDni){
      let timer = null;
      iDni.addEventListener('input', function(){
        clearTimeout(timer);
        timer = setTimeout(onDniChange, 450);
      });
      iDni.addEventListener('blur', onDniChange);
    }

    // ===== Si venimos de redirección con ?citaErr o ?citaOk, mostrar modal + alerta =====
    window.addEventListener('DOMContentLoaded', function(){
      if (CITA_ERR && CITA_ERR.trim().length){
        showAlert('danger', CITA_ERR);
        new bootstrap.Modal(document.getElementById('citaExpressModal')).show();
      } else if (CITA_OK && CITA_OK.trim().length){
        showAlert('success', '¡Tu cita fue registrada correctamente!');
        new bootstrap.Modal(document.getElementById('citaExpressModal')).show();
      }
    });

    // Estado inicial del botón confirmar
    updateConfirmState();
  })();
</script>

<c:if test="${not empty error}">
  <script>
    window.addEventListener('DOMContentLoaded', function(){
      var m = new bootstrap.Modal(document.getElementById('loginModal')); m.show();
    });
  </script>
</c:if>
<c:if test="${not empty errorRegistro}">
  <script>
    window.addEventListener('DOMContentLoaded', function(){
      var m = new bootstrap.Modal(document.getElementById('registroPacienteModal')); m.show();
    });
  </script>
</c:if>

</body>
</html>

