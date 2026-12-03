package br.com.estudiantes.backend.domain.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.util.UUID;

@Entity
@Table(
        name = "matriculas",
        uniqueConstraints = @UniqueConstraint(name = "uk_aluno_materia", columnNames = {"aluno_id", "materia_id"})
)
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Matricula {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "aluno_id", nullable = false)
    private Aluno aluno;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "materia_id", nullable = false)
    private Materia materia;

    @Column(name = "liberado_em", nullable = false, updatable = false)
    private Instant liberadoEm;

    @PrePersist
    protected void onCreate() {
        if (this.liberadoEm == null) {
            this.liberadoEm = Instant.now();
        }
    }
}