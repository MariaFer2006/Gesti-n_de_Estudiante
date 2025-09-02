package com.gestion.controlador;

import com.gestion.dao.EstudianteDAO;
import com.gestion.modelo.Estudiante;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = \"EstudianteServlet\", urlPatterns = {\"/estudiante\"})
public class EstudianteServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter(\"accion\");
        
        if (accion == null) {
            accion = \"listar\";
        }
        
        switch (accion) {
            case \"nuevo\":
                mostrarFormulario(request, response);
                break;
            case \"editar\":
                mostrarFormularioEdicion(request, response);
                break;
            case \"eliminar\":
                eliminarEstudiante(request, response);
                break;
            default:
                listarEstudiantes(request, response);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter(\"accion\");
        
        if (\"guardar\".equals(accion)) {
            guardarEstudiante(request, response);
        } else if (\"actualizar\".equals(accion)) {
            actualizarEstudiante(request, response);
        }
    }
    
    private void listarEstudiantes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute(\"estudiantes\", EstudianteDAO.obtenerTodos());
        request.getRequestDispatcher(\"/listar.jsp\").forward(request, response);
    }
    
    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher(\"/formulario.jsp\").forward(request, response);
    }
    
    private void mostrarFormularioEdicion(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter(\"id\"));
        Estudiante estudiante = EstudianteDAO.obtenerPorId(id);
        request.setAttribute(\"estudiante\", estudiante);
        request.getRequestDispatcher(\"/formulario.jsp\").forward(request, response);
    }
    
    private void guardarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String nombre = request.getParameter(\"nombre\");
        String apellido = request.getParameter(\"apellido\");
        String email = request.getParameter(\"email\");
        String telefono = request.getParameter(\"telefono\");
        String programa = request.getParameter(\"programa\");
        int edad = Integer.parseInt(request.getParameter(\"edad\"));
        
        Estudiante estudiante = new Estudiante(nombre, apellido, email, telefono, programa, edad);
        EstudianteDAO.agregarEstudiante(estudiante);
        
        request.setAttribute(\"mensaje\", \"Estudiante registrado exitosamente\");
        request.setAttribute(\"estudiante\", estudiante);
        request.getRequestDispatcher(\"/resultado.jsp\").forward(request, response);
    }
    
    private void actualizarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter(\"id\"));
        String nombre = request.getParameter(\"nombre\");
        String apellido = request.getParameter(\"apellido\");
        String email = request.getParameter(\"email\");
        String telefono = request.getParameter(\"telefono\");
        String programa = request.getParameter(\"programa\");
        int edad = Integer.parseInt(request.getParameter(\"edad\"));
        
        Estudiante estudiante = new Estudiante(nombre, apellido, email, telefono, programa, edad);
        estudiante.setId(id);
        EstudianteDAO.actualizar(estudiante);
        
        request.setAttribute(\"mensaje\", \"Estudiante actualizado exitosamente\");
        request.setAttribute(\"estudiante\", estudiante);
        request.getRequestDispatcher(\"/resultado.jsp\").forward(request, response);
    }
    
    private void eliminarEstudiante(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter(\"id\"));
        EstudianteDAO.eliminar(id);
        response.sendRedirect(\"estudiante?accion=listar\");
    }
}
