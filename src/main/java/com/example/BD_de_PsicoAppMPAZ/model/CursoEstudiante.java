package com.example.BD_de_PsicoAppMPAZ.model;

import jakarta.persistence.*;

@Entity
@Table(name = "cursos")
public class CursoEstudiante {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String nombre; // Ej: "4° Básico A"

    public CursoEstudiante() {}

    public CursoEstudiante(Long id, String nombre) {
        this.id = id;
        this.nombre = nombre;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
}