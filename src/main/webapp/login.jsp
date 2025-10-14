<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Ingresar</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-md-5">
      <div class="card shadow-sm">
        <div class="card-body">
          <h4 class="mb-3">Ingresar</h4>

          <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
          </c:if>

          <!-- Cambia action si tu LoginServlet usa otra URL -->
          <form method="post" action="${ctx}/login">
            <div class="mb-3">
              <label class="form-label">Usuario o correo</label>
              <input class="form-control" name="username" required>
            </div>
            <div class="mb-3">
              <label class="form-label">Contraseña</label>
              <input type="password" class="form-control" name="password" required>
            </div>
            <button class="btn btn-primary w-100">Ingresar</button>
          </form>

          <div class="text-center mt-3">
            ¿No tienes cuenta? <a href="${ctx}/registro-paciente.jsp">Registrarse como paciente</a>
          </div>
        </div>
      </div>
      <div class="text-center small text-muted mt-3"><a href="${ctx}/">Volver a inicio</a></div>
    </div>
  </div>
</div>
</body>
</html>
