package com.example.BD_de_PsicoAppMPAZ.controller;

import com.example.BD_de_PsicoAppMPAZ.model.Asistencia;
import com.example.BD_de_PsicoAppMPAZ.model.CursoEstudiante;
import com.example.BD_de_PsicoAppMPAZ.model.Estudiante;
import com.example.BD_de_PsicoAppMPAZ.repository.AsistenciaRepository;
import com.example.BD_de_PsicoAppMPAZ.service.CursoEstudianteService;
import com.example.BD_de_PsicoAppMPAZ.service.EstudianteService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api/estudiantes")
public class EstudianteController {

    private final EstudianteService estudianteService;
    private final CursoEstudianteService cursoEstudianteService;
    private final AsistenciaRepository asistenciaRepository;

    public EstudianteController(EstudianteService estudianteService,
                                CursoEstudianteService cursoEstudianteService,
                                AsistenciaRepository asistenciaRepository) {
        this.estudianteService = estudianteService;
        this.cursoEstudianteService = cursoEstudianteService;
        this.asistenciaRepository = asistenciaRepository;
    }

    // --- ENDPOINTS DE CURSOS ---

    @GetMapping("/cursos")
    public ResponseEntity<List<CursoEstudiante>> listarCursos() {
        return ResponseEntity.ok(cursoEstudianteService.obtenerTodos());
    }

    @PostMapping("/cursos")
    public ResponseEntity<CursoEstudiante> crearCurso(@RequestBody CursoEstudiante curso) {
        return ResponseEntity.ok(cursoEstudianteService.guardar(curso));
    }

    @DeleteMapping("/cursos/{id}")
    public ResponseEntity<Void> eliminarCurso(@PathVariable Long id) {
        cursoEstudianteService.eliminar(id);
        return ResponseEntity.noContent().build();
    }

    // --- ENDPOINTS DE ESTUDIANTES ---

    @GetMapping
    public ResponseEntity<List<Estudiante>> listarTodos() {
        return ResponseEntity.ok(estudianteService.obtenerTodos());
    }

    @GetMapping("/curso/{curso}")
    public ResponseEntity<List<Estudiante>> listarPorCurso(@PathVariable String curso) {
        return ResponseEntity.ok(estudianteService.obtenerPorCurso(curso));
    }

    @PostMapping
    public ResponseEntity<Estudiante> crearEstudiante(@RequestBody Estudiante estudiante) {
        if (estudiante.getCurso() != null && estudiante.getCurso().getId() != null) {
            CursoEstudiante cursoBD = cursoEstudianteService.obtenerPorId(estudiante.getCurso().getId())
                    .orElse(null);
            estudiante.setCurso(cursoBD);
        }

        Estudiante guardado = estudianteService.guardar(estudiante);

        if (Boolean.TRUE.equals(guardado.getEsTemporal())) {
            Asistencia asistenciaInicial = new Asistencia();
            asistenciaInicial.setEstudiante(guardado);
            asistenciaInicial.setFecha(LocalDate.now());
            asistenciaInicial.setPresente(false);
            asistenciaInicial.setEstado("PENDIENTE");
            asistenciaInicial.setFechaInicio(LocalDateTime.now());
            asistenciaInicial.setFechaTermino(null);
            asistenciaRepository.save(asistenciaInicial);
        }

        return ResponseEntity.ok(guardado);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> eliminarEstudiante(@PathVariable Long id) {
        estudianteService.eliminar(id);
        return ResponseEntity.noContent().build();
    }
}