package br.com.estudiantes.backend.domain.entity;

import br.com.estudiantes.backend.domain.enums.NomeMateria;
import jakarta.persistence.*;
import lombok.*;

import java.util.UUID;

@Entity
@Table(
        name = "materias",
        uniqueConstraints = @UniqueConstraint(name = "uk_professor_materia", columnNames = {"professor_id", "nome"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Materia {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "professor_id", nullable = false)
    private Professor professor;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private NomeMateria nome;
}