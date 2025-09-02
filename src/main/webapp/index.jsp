<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>
<%@ taglib uri=\"http://java.sun.com/jsp/jstl/core\" prefix=\"c\" %>
<!DOCTYPE html>
<html lang=\"es\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <title>Sistema de Gestión de Estudiantes</title>
    <link rel=\"stylesheet\" href=\"css/styles.css\">
</head>
<body>
    <div class=\"container\">
        <header>
            <h1>Sistema de Gestión de Estudiantes</h1>
            <p>Evidencia GA7-220501096-AA2-EV02</p>
        </header>
        
        <nav class=\"menu\">
            <ul>
                <li><a href=\"index.jsp\" class=\"active\">Inicio</a></li>
                <li><a href=\"estudiante?accion=nuevo\">Registrar Estudiante</a></li>
                <li><a href=\"estudiante?accion=listar\">Listar Estudiantes</a></li>
            </ul>
        </nav>
        
        <main>
            <div class=\"welcome-section\">
                <h2>Bienvenido al Sistema</h2>
                <p>Este sistema permite gestionar información de estudiantes utilizando:</p>
                <ul class=\"features\">
                    <li>✓ Java Servlets</li>
                    <li>✓ JSP (JavaServer Pages)</li>
                    <li>✓ Métodos GET y POST</li>
                    <li>✓ Formularios HTML</li>
                    <li>✓ Patrón MVC</li>
                </ul>
                
                <div class=\"actions\">
                    <a href=\"estudiante?accion=nuevo\" class=\"btn btn-primary\">Registrar Nuevo Estudiante</a>
                    <a href=\"estudiante?accion=listar\" class=\"btn btn-secondary\">Ver Estudiantes</a>
                </div>
            </div>
        </main>
        
        <footer>
            <p>&copy; 2025 - Proyecto Académico SENA</p>
        </footer>
    </div>
</body>
</html>
