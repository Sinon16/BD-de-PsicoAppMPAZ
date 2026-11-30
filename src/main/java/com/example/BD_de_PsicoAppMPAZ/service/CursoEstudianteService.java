package com.example.BD_de_PsicoAppMPAZ.service;

import com.example.BD_de_PsicoAppMPAZ.model.CursoEstudiante;
import com.example.BD_de_PsicoAppMPAZ.repository.CursoEstudianteRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CursoEstudianteService {

    @Autowired
    private CursoEstudianteRepository cursoEstudianteRepository;

    public List<CursoEstudiante> obtenerTodos() {
        return cursoEstudianteRepository.findAll();
    }

    public Optional<CursoEstudiante> obtenerPorId(Long id) {
        return cursoEstudianteRepository.findById(id);
    }

    public Optional<CursoEstudiante> obtenerPorNombre(String nombre) {
        return cursoEstudianteRepository.findByNombre(nombre);
    }

    public CursoEstudiante guardar(CursoEstudiante curso) {
        return cursoEstudianteRepository.save(curso);
    }

    public void eliminar(Long id) {
        cursoEstudianteRepository.deleteById(id);
    }
}