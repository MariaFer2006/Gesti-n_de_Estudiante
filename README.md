# Sistema de Gestión de Estudiantes

**Evidencia:** GA7-220501096-AA2-EV02  
**Módulo:** Construcción de aplicaciones con JAVA  
**Tecnologías:** Java Servlets, JSP, HTML, CSS

## Descripción del Proyecto

Sistema web para la gestión de estudiantes desarrollado con Java Servlets y JSP, implementando el patrón MVC (Modelo-Vista-Controlador).

## Características Técnicas

- ✅ **Servlets Java** para el controlador
- ✅ **JSP** para las vistas
- ✅ **Métodos GET y POST** implementados
- ✅ **Formularios HTML** con validación
- ✅ **Patrón MVC** aplicado
- ✅ **CRUD completo** (Crear, Leer, Actualizar, Eliminar)
- ✅ **Diseño responsive**
- ✅ **Validaciones del lado cliente y servidor**

## Funcionalidades

### 1. Gestión de Estudiantes
- Registro de nuevos estudiantes
- Visualización de lista completa
- Edición de información existente
- Eliminación de registros
- Validación de datos

### 2. Interfaz de Usuario
- Navegación intuitiva
- Formularios responsivos
- Tablas interactivas
- Confirmaciones de acciones
- Mensajes de estado

## Estructura Técnica

### Servlets Implementados

#### EstudianteServlet.java
- **doGet()**: Maneja solicitudes de visualización y navegación
- **doPost()**: Procesa envío de formularios
- Acciones: nuevo, editar, eliminar, listar

#### ListarEstudiantesServlet.java
- Servlet específico para listado
- Optimizado para consultas de solo lectura

### JSP Desarrolladas

1. **index.jsp** - Página principal
2. **formulario.jsp** - Registro/edición
3. **listar.jsp** - Lista de estudiantes
4. **resultado.jsp** - Confirmación de operaciones

## Instalación y Configuración

### Prerrequisitos
- Java JDK 11 o superior
- Apache Tomcat 9.0+
- Maven 3.6+
- IDE (Eclipse, IntelliJ IDEA, NetBeans)

### Pasos de Instalación

1. **Clonar el repositorio**
```bash
git clone [https://github.com/MariaFer2006/Gesti-n_de_Estudiante]
cd gestion-estudiantes