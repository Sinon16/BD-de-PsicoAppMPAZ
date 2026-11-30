package com.example.BD_de_PsicoAppMPAZ.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "asistencias")
public class Asistencia {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private LocalDate fecha = LocalDate.now();

    @Column(nullable = false)
    private Boolean presente = false;

    @Column(nullable = false)
    private String estado = "PENDIENTE"; // "PENDIENTE" o "ASISTIDO"

    private LocalDateTime fechaInicio;

    private LocalDateTime fechaTermino;

    @ManyToOne
    @JoinColumn(name = "estudiante_id", nullable = false)
    private Estudiante estudiante;

    @ManyToOne
    @JoinColumn(name = "registrado_por_id")
    private Usuario registradoPor;

    public Asistencia() {}

    public Asistencia(Long id, LocalDate fecha, Boolean presente, String estado,
                      LocalDateTime fechaInicio, LocalDateTime fechaTermino,
                      Estudiante estudiante, Usuario registradoPor) {
        this.id = id;
        this.fecha = fecha;
        this.presente = presente;
        this.estado = estado;
        this.fechaInicio = fechaInicio;
        this.fechaTermino = fechaTermino;
        this.estudiante = estudiante;
        this.registradoPor = registradoPor;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public LocalDate getFecha() { return fecha; }
    public void setFecha(LocalDate fecha) { this.fecha = fecha; }

    public Boolean getPresente() { return presente; }
    public void setPresente(Boolean presente) { this.presente = presente; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public LocalDateTime getFechaInicio() { return fechaInicio; }
    public void setFechaInicio(LocalDateTime fechaInicio) { this.fechaInicio = fechaInicio; }

    public LocalDateTime getFechaTermino() { return fechaTermino; }
    public void setFechaTermino(LocalDateTime fechaTermino) { this.fechaTermino = fechaTermino; }

    public Estudiante getEstudiante() { return estudiante; }
    public void setEstudiante(Estudiante estudiante) { this.estudiante = estudiante; }

    public Usuario getRegistradoPor() { return registradoPor; }
    public void setRegistradoPor(Usuario registradoPor) { this.registradoPor = registradoPor; }
}