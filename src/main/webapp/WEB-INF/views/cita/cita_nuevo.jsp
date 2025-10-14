<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="/WEB-INF/views/_layout/header.jspf" %>

<div class="container py-4">
  <h3 class="mb-3">Nueva cita</h3>

  <form method="post" action="${pageContext.request.contextPath}/cita">
    <input type="hidden" name="action" value="insert"/>

    <div class="row g-3">
      
      <div class="col-md-6">
        <label class="form-label">Paciente</label>
        <select name="idPaciente" class="form-select" required>
          <option value="">-- Seleccione paciente --</option>
          <c:forEach items="${pacientes}" var="p">
            <option value="${p.idPaciente}">
              <c:out value="${p.nombres}"/> <c:out value="${p.apellidos}"/> (DNI ${p.dni})
            </option>
          </c:forEach>
        </select>
      </div>

      
      <div class="col-md-6">
        <label class="form-label">Especialidad</label>
        <select name="idEspecialidad" class="form-select" required>
          <option value="">-- Seleccione especialidad --</option>
          <c:forEach items="${especialidades}" var="e">
            <option value="${e.idEspecialidad}">
              <c:out value="${e.nombre}"/>
            </option>
          </c:forEach>
        </select>
        <div class="form-text">Seleccione la especialidad médica requerida</div>
      </div>

   
      <div class="col-md-4">
        <label class="form-label">Fecha</label>
        <input type="date" name="fecha" class="form-control" required>
        <div class="form-text">Seleccione la fecha de la cita</div>
      </div>

 
      <div class="col-md-4">
        <label class="form-label">Hora</label>
        <input type="time" name="hora" class="form-control" required 
               step="1800" min="08:00" max="18:00">
        <div class="form-text">8:00 AM - 6:00 PM (cada 30 min)</div>
      </div>

   
      <div class="col-md-4">
        <label class="form-label">Estado</label>
        <input type="hidden" name="estado" value="PROGRAMADA"/>
        <input type="text" class="form-control" value="PROGRAMADA" disabled>
        <div class="form-text">Las nuevas citas se registran como <b>PROGRAMADA</b></div>
      </div>

     
      <div class="col-12">
        <label class="form-label">Motivo de la consulta</label>
        <textarea name="motivo" class="form-control" rows="3" maxlength="500"
                  placeholder="Describa el motivo de la cita (máximo 500 caracteres)"></textarea>
        <div class="form-text">
          <span id="motivoCount">0</span>/500 caracteres
        </div>
      </div>
    </div>

    <div class="mt-4 d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/cita?accion=listar">
        <i class="bi bi-x-circle"></i> Cancelar
      </a>
      <button class="btn btn-primary">
        <i class="bi bi-check-lg"></i> Guardar Cita
      </button>
    </div>
  </form>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    // Contador de caracteres para el motivo
    const motivoTextarea = document.querySelector('textarea[name="motivo"]');
    const motivoCount = document.getElementById('motivoCount');
    
    if (motivoTextarea && motivoCount) {
        function updateCount() {
            const count = motivoTextarea.value.length;
            motivoCount.textContent = count;
            if (count > 450) {
                motivoCount.style.color = 'red';
            } else if (count > 400) {
                motivoCount.style.color = 'orange';
            } else {
                motivoCount.style.color = 'green';
            }
        }
        updateCount();
        motivoTextarea.addEventListener('input', updateCount);
    }
    
    // Debug para verificar datos cargados
    console.log('Datos cargados:');
    console.log('- Pacientes:', document.querySelectorAll('select[name="idPaciente"] option').length - 1);
    console.log('- Especialidades:', document.querySelectorAll('select[name="idEspecialidad"] option').length - 1);
});
</script>

<%@ include file="/WEB-INF/views/_layout/footer.jspf" %>

