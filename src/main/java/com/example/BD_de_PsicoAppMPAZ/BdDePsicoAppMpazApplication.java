package com.example.BD_de_PsicoAppMPAZ;

import com.example.BD_de_PsicoAppMPAZ.repository.UsuarioRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.security.crypto.password.PasswordEncoder;

@SpringBootApplication
public class BdDePsicoAppMpazApplication {

    public static void main(String[] args) {
        SpringApplication.run(BdDePsicoAppMpazApplication.class, args);
    }

    @Bean
    CommandLineRunner encriptarClavesIniciales(UsuarioRepository usuarioRepository, PasswordEncoder passwordEncoder) {
        return args -> {
            usuarioRepository.findAll().forEach(u -> {
                // Si la clave en data.sql no está encriptada con BCrypt, la encripta automáticamente
                if (u.getPassword() != null && !u.getPassword().startsWith("$2a$")) {
                    u.setPassword(passwordEncoder.encode(u.getPassword()));
                    usuarioRepository.save(u);
                }
            });
        };
    }
}