package com.gestion.dao;

import com.gestion.modelo.Estudiante;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

public class EstudianteDAO {
    private static List<Estudiante> estudiantes = new ArrayList<>();
    private static AtomicInteger contador = new AtomicInteger(1);
    
    static {
        // Datos de prueba
        agregarEstudiante(new Estudiante("Juan", "Pérez", "juan.perez@email.com", 
                                       "3001234567", "Sistemas", 20));
        agregarEstudiante(new Estudiante("María", "García", "maria.garcia@email.com", 
                                       "3007654321", "Industrial", 22));
    }
    
    public static void agregarEstudiante(Estudiante estudiante) {
        estudiante.setId(contador.getAndIncrement());
        estudiantes.add(estudiante);
    }
    
    public static List<Estudiante> obtenerTodos() {
        return new ArrayList<>(estudiantes);
    }
    
    public static Estudiante obtenerPorId(int id) {
        return estudiantes.stream()
                .filter(e -> e.getId() == id)
                .findFirst()
                .orElse(null);
    }
    
    public static boolean eliminar(int id) {
        return estudiantes.removeIf(e -> e.getId() == id);
    }
    
    public static void actualizar(Estudiante estudiante) {
        for (int i = 0; i < estudiantes.size(); i++) {
            if (estudiantes.get(i).getId() == estudiante.getId()) {
                estudiantes.set(i, estudiante);
                break;
            }
        }
    }
}
