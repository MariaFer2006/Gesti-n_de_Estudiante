<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>
<%@ taglib uri=\"http://java.sun.com/jsp/jstl/core\" prefix=\"c\" %>
<!DOCTYPE html>
<html lang=\"es\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <title>Lista de Estudiantes</title>
    <link rel=\"stylesheet\" href=\"css/styles.css\">
</head>
<body>
    <div class=\"container\">
        <header>
            <h1>Lista de Estudiantes</h1>
        </header>
        
        <nav class=\"menu\">
            <ul>
                <li><a href=\"index.jsp\">Inicio</a></li>
                <li><a href=\"estudiante?accion=nuevo\">Registrar Estudiante</a></li>
                <li><a href=\"estudiante?accion=listar\" class=\"active\">Listar Estudiantes</a></li>
            </ul>
        </nav>
        
        <main>
            <div class=\"table-container\">
                <div class=\"table-header\">
                    <h2>Estudiantes Registrados</h2>
                    <a href=\"estudiante?accion=nuevo\" class=\"btn btn-primary\">+ Nuevo Estudiante</a>
                </div>
                
                <c:choose>
                    <c:when test=\"${empty estudiantes}\">
                        <div class=\"empty-state\">
                            <p>No hay estudiantes registrados.</p>
                            <a href=\"estudiante?accion=nuevo\" class=\"btn btn-primary\">Registrar Primer Estudiante</a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class=\"tabla-estudiantes\">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nombre</th>
                                    <th>Apellido</th>
                                    <th>Email</th>
                                    <th>Teléfono</th>
                                    <th>Programa</th>
                                    <th>Edad</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var=\"estudiante\" items=\"${estudiantes}\">
                                    <tr>
                                        <td>${estudiante.id}</td>
                                        <td>${estudiante.nombre}</td>
                                        <td>${estudiante.apellido}</td>
                                        <td>${estudiante.email}</td>
                                        <td>${estudiante.telefono}</td>
                                        <td>${estudiante.programa}</td>
                                        <td>${estudiante.edad}</td>
                                        <td class=\"acciones\">
                                            <a href=\"estudiante?accion=editar&id=${estudiante.id}\" 
                                               class=\"btn btn-edit\">Editar</a>
                                            <a href=\"estudiante?accion=eliminar&id=${estudiante.id}\" 
                                               class=\"btn btn-delete\" 
                                               onclick=\"return confirm('¿Está seguro de eliminar este estudiante?')\">
                                               Eliminar
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                        
                        <div class=\"table-footer\">
                            <p>Total de estudiantes: <strong>${estudiantes.size()}</strong></p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </main>
    </div>
</body>
</html>
