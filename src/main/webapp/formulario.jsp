<%@ page contentType=\"text/html;charset=UTF-8\" language=\"java\" %>
<%@ taglib uri=\"http://java.sun.com/jsp/jstl/core\" prefix=\"c\" %>
<!DOCTYPE html>
<html lang=\"es\">
<head>
    <meta charset=\"UTF-8\">
    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">
    <title>Formulario de Estudiante</title>
    <link rel=\"stylesheet\" href=\"css/styles.css\">
</head>
<body>
    <div class=\"container\">
        <header>
            <h1>
                <c:choose>
                    <c:when test=\"${estudiante != null}\">
                        Editar Estudiante
                    </c:when>
                    <c:otherwise>
                        Registrar Nuevo Estudiante
                    </c:otherwise>
                </c:choose>
            </h1>
        </header>
        
        <nav class=\"menu\">
            <ul>
                <li><a href=\"index.jsp\">Inicio</a></li>
                <li><a href=\"estudiante?accion=nuevo\" class=\"active\">Registrar Estudiante</a></li>
                <li><a href=\"estudiante?accion=listar\">Listar Estudiantes</a></li>
            </ul>
        </nav>
        
        <main>
            <form class=\"form-estudiante\" action=\"estudiante\" method=\"post\">
                <c:choose>
                    <c:when test=\"${estudiante != null}\">
                        <input type=\"hidden\" name=\"accion\" value=\"actualizar\">
                        <input type=\"hidden\" name=\"id\" value=\"${estudiante.id}\">
                    </c:when>
                    <c:otherwise>
                        <input type=\"hidden\" name=\"accion\" value=\"guardar\">
                    </c:otherwise>
                </c:choose>
                
                <div class=\"form-group\">
                    <label for=\"nombre\">Nombre:</label>
                    <input type=\"text\" id=\"nombre\" name=\"nombre\" 
                           value=\"${estudiante != null ? estudiante.nombre : ''}\" 
                           required maxlength=\"50\">
                </div>
                
                <div class=\"form-group\">
                    <label for=\"apellido\">Apellido:</label>
                    <input type=\"text\" id=\"apellido\" name=\"apellido\" 
                           value=\"${estudiante != null ? estudiante.apellido : ''}\" 
                           required maxlength=\"50\">
                </div>
                
                <div class=\"form-group\">
                    <label for=\"email\">Email:</label>
                    <input type=\"email\" id=\"email\" name=\"email\" 
                           value=\"${estudiante != null ? estudiante.email : ''}\" 
                           required>
                </div>
                
                <div class=\"form-group\">
                    <label for=\"telefono\">Teléfono:</label>
                    <input type=\"tel\" id=\"telefono\" name=\"telefono\" 
                           value=\"${estudiante != null ? estudiante.telefono : ''}\" 
                           required pattern=\"[0-9]{10}\" title=\"Ingrese 10 dígitos\">
                </div>
                
                <div class=\"form-group\">
                    <label for=\"programa\">Programa Académico:</label>
                    <select id=\"programa\" name=\"programa\" required>
                        <option value=\"\">Seleccione un programa</option>
                        <option value=\"Sistemas\" ${estudiante != null && estudiante.programa == 'Sistemas' ? 'selected' : ''}>
                            Análisis y Desarrollo de Sistemas de Información
                        </option>
                        <option value=\"Industrial\" ${estudiante != null && estudiante.programa == 'Industrial' ? 'selected' : ''}>
                            Ingeniería Industrial
                        </option>
                        <option value=\"Contabilidad\" ${estudiante != null && estudiante.programa == 'Contabilidad' ? 'selected' : ''}>
                            Contabilidad y Finanzas
                        </option>
                        <option value=\"Mercadeo\" ${estudiante != null && estudiante.programa == 'Mercadeo' ? 'selected' : ''}>
                            Mercadeo y Ventas
                        </option>
                    </select>
                </div>
                
                <div class=\"form-group\">
                    <label for=\"edad\">Edad:</label>
                    <input type=\"number\" id=\"edad\" name=\"edad\" 
                           value=\"${estudiante != null ? estudiante.edad : ''}\" 
                           required min=\"16\" max=\"65\">
                </div>
                
                <div class=\"form-actions\">
                    <button type=\"submit\" class=\"btn btn-primary\">
                        <c:choose>
                            <c:when test=\"${estudiante != null}\">
                                Actualizar Estudiante
                            </c:when>
                            <c:otherwise>
                                Registrar Estudiante
                            </c:otherwise>
                        </c:choose>
                    </button>
                    <a href=\"estudiante?accion=listar\" class=\"btn btn-secondary\">Cancelar</a>
                </div>
            </form>
        </main>
    </div>
    
    <script>
        document.querySelector('.form-estudiante').addEventListener('submit', function(e) {
            const telefono = document.getElementById('telefono').value;
            if (!/^[0-9]{10}$/.test(telefono)) {
                e.preventDefault();
                alert('El teléfono debe tener exactamente 10 dígitos');
                return false;
            }
        });
    </script>
</body>
</html>
