package com.example.BD_de_PsicoAppMPAZ.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "estudiantes")
public class Estudiante {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String nombre;

    @ManyToOne
    @JoinColumn(name = "curso_id")
    private CursoEstudiante curso;

    private Boolean esTemporal = false;

    private LocalDateTime fechaCreacion;

    @PrePersist
    protected void onCreate() {
        if (this.fechaCreacion == null) {
            this.fechaCreacion = LocalDateTime.now();
        }
    }

    public Estudiante() {}

    public Estudiante(Long id, String nombre, CursoEstudiante curso, Boolean esTemporal) {
        this.id = id;
        this.nombre = nombre;
        this.curso = curso;
        this.esTemporal = esTemporal;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public CursoEstudiante getCurso() { return curso; }
    public void setCurso(CursoEstudiante curso) { this.curso = curso; }

    public Boolean getEsTemporal() { return esTemporal; }
    public void setEsTemporal(Boolean esTemporal) { this.esTemporal = esTemporal; }

    public LocalDateTime getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(LocalDateTime fechaCreacion) { this.fechaCreacion = fechaCreacion; }
}