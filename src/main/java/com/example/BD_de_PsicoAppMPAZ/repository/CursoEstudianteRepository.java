package com.example.BD_de_PsicoAppMPAZ.repository;

import com.example.BD_de_PsicoAppMPAZ.model.CursoEstudiante;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface CursoEstudianteRepository extends JpaRepository<CursoEstudiante, Long> {
    Optional<CursoEstudiante> findByNombre(String nombre);
}