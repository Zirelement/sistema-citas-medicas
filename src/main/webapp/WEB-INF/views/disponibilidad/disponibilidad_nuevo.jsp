<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Nueva Disponibilidad"/>
<jsp:include page="/WEB-INF/views/_layout/header.jspf"/>

<h4 class="mb-3"><i class="bi bi-plus-circle"></i> Nueva Disponibilidad</h4>
<jsp:include page="/WEB-INF/views/disponibilidad/disponibilidad_form.jspf"/>

<jsp:include page="/WEB-INF/views/_layout/footer.jspf"/>
