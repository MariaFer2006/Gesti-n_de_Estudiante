<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>
<%@ taglib uri=\"http://java.sun.com/jsp/jstl/core\" prefix=\"c\" %>
<!DOCTYPE html>
<html lang=\"es\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <title>Resultado de Operación</title>
    <link rel=\"stylesheet\" href=\"css/styles.css\">
</head>
<body>
    <div class=\"container\">
        <header>
            <h1>Resultado de la Operación</h1>
        </header>
        
        <nav class=\"menu\">
            <ul>
                <li><a href=\"index.jsp\">Inicio</a></li>
                <li><a href=\"estudiante?accion=nuevo\">Registrar Estudiante</a></li>
                <li><a href=\"estudiante?accion=listar\">Listar Estudiantes</a></li>
            </ul>
        </nav>
        
        <main>
            <div class=\"resultado-container\">
                <div class=\"mensaje-exito\">
                    <h2>✓ ${mensaje}</h2>
                </div>
                
                <c:if test=\"${estudiante != null}\">
                    <div class=\"info-estudiante\">
                        <h3>Información del Estudiante:</h3>
                        <div class=\"datos\">
                            <p><strong>ID:</strong> ${estudiante.id}</p>
                            <p><strong>Nombre:</strong> ${estudiante.nombre} ${estudiante.apellido}</p>
                            <p><strong>Email:</strong> ${estudiante.email}</p>
                            <p><strong>Teléfono:</strong> ${estudiante.telefono}</p>
                            <p><strong>Programa:</strong> ${estudiante.programa}</p>
                            <p><strong>Edad:</strong> ${estudiante.edad} años</p>
                        </div>
                    </div>
                </c:if>
                
                <div class=\"acciones-resultado\">
                    <a href=\"estudiante?accion=nuevo\" class=\"btn btn-primary\">Registrar Otro Estudiante</a>
                    <a href=\"estudiante?accion=listar\" class=\"btn btn-secondary\">Ver Lista Completa</a>
                    <a href=\"index.jsp\" class=\"btn btn-tertiary\">Volver al Inicio</a>
                </div>
            </div>
        </main>
    </div>
</body>
</html>
