<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Gestión de Tareas</title>

<style>
body { font-family: Arial; max-width: 700px; margin: auto; }
table { width: 100%; border-collapse: collapse; }
th, td { border: 1px solid #ccc; padding: 8px; }
th { background: #065A82; color: white; }
.error { color: red; }
</style>
</head>

<body>

<h1>Lista de Tareas</h1>

<c:if test="${not empty error}">
<p class="error">${error}</p>
</c:if>

<form method="post" action="${pageContext.request.contextPath}/tareas">
<input type="hidden" name="accion" value="agregar">
<input type="text" name="titulo" required>
<button type="submit">Agregar</button>
</form>

<table>
<tr>
<th>ID</th>
<th>Título</th>
<th>Acción</th>
</tr>

<c:forEach var="t" items="${tareas}">
<tr>
<td>${t.id}</td>
<td>${t.titulo}</td>
<td>
<form method="post" action="${pageContext.request.contextPath}/tareas">
<input type="hidden" name="accion" value="eliminar">
<input type="hidden" name="id" value="${t.id}">
<button type="submit">Eliminar</button>
</form>
</td>
</tr>
</c:forEach>

</table>

</body>
</html>