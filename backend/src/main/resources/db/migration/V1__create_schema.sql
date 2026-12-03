-- ============================================================================
-- V1: Criação do Schema Inicial - Plataforma LMS Multi-Tenant
-- ============================================================================

CREATE TABLE usuarios (
                          id UUID PRIMARY KEY,
                          nome VARCHAR(150) NOT NULL,
                          email VARCHAR(255) NOT NULL UNIQUE,
                          senha_hash VARCHAR(255) NOT NULL,
                          role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN', 'PROFESSOR', 'ALUNO')),
                          ativo BOOLEAN NOT NULL DEFAULT TRUE,
                          criado_em TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE professores (
                             id UUID PRIMARY KEY,
                             usuario_id UUID NOT NULL UNIQUE REFERENCES usuarios(id) ON DELETE CASCADE,
                             codigo_convite VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE alunos (
                        id UUID PRIMARY KEY,
                        usuario_id UUID NOT NULL UNIQUE REFERENCES usuarios(id) ON DELETE CASCADE,
                        professor_id UUID NOT NULL REFERENCES professores(id) ON DELETE RESTRICT
);

CREATE TABLE materias (
                          id UUID PRIMARY KEY,
                          professor_id UUID NOT NULL REFERENCES professores(id) ON DELETE CASCADE,
                          nome VARCHAR(30) NOT NULL CHECK (nome IN ('INGLES', 'MATEMATICA', 'PORTUGUES')),
                          CONSTRAINT uk_professor_materia UNIQUE (professor_id, nome)
);

CREATE TABLE matriculas (
                            id UUID PRIMARY KEY,
                            aluno_id UUID NOT NULL REFERENCES alunos(id) ON DELETE CASCADE,
                            materia_id UUID NOT NULL REFERENCES materias(id) ON DELETE CASCADE,
                            liberado_em TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
                            CONSTRAINT uk_aluno_materia UNIQUE (aluno_id, materia_id)
);

CREATE TABLE modulos (
                         id UUID PRIMARY KEY,
                         materia_id UUID NOT NULL REFERENCES materias(id) ON DELETE CASCADE,
                         titulo VARCHAR(200) NOT NULL,
                         ordem INT NOT NULL
);

CREATE TABLE aulas (
                       id UUID PRIMARY KEY,
                       modulo_id UUID NOT NULL REFERENCES modulos(id) ON DELETE CASCADE,
                       titulo VARCHAR(200) NOT NULL,
                       youtube_video_id VARCHAR(20) NOT NULL,
                       texto_base TEXT,
                       pdf_storage_key VARCHAR(500),
                       ordem INT NOT NULL
);

CREATE TABLE quizzes (
                         id UUID PRIMARY KEY,
                         aula_id UUID NOT NULL UNIQUE REFERENCES aulas(id) ON DELETE CASCADE,
                         titulo VARCHAR(200) NOT NULL,
                         status VARCHAR(20) NOT NULL DEFAULT 'RASCUNHO' CHECK (status IN ('RASCUNHO', 'PUBLICADO'))
);

CREATE TABLE questoes (
                          id UUID PRIMARY KEY,
                          quiz_id UUID NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
                          enunciado TEXT NOT NULL,
                          alternativas JSONB NOT NULL,
                          resposta_correta CHAR(1) NOT NULL CHECK (resposta_correta IN ('A', 'B', 'C', 'D', 'E')),
                          explicacao TEXT
);

CREATE TABLE tentativas_alunos (
                                   id UUID PRIMARY KEY,
                                   aluno_id UUID NOT NULL REFERENCES alunos(id) ON DELETE CASCADE,
                                   quiz_id UUID NOT NULL REFERENCES quizzes(id) ON DELETE CASCADE,
                                   nota NUMERIC(5,2) NOT NULL,
                                   realizado_em TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Índices para performance em consultas multi-tenant
CREATE INDEX idx_alunos_professor_id ON alunos(professor_id);
CREATE INDEX idx_materias_professor_id ON materias(professor_id);
CREATE INDEX idx_matriculas_aluno_id ON matriculas(aluno_id);
CREATE INDEX idx_matriculas_materia_id ON matriculas(materia_id);
CREATE INDEX idx_modulos_materia_id ON modulos(materia_id);
CREATE INDEX idx_aulas_modulo_id ON aulas(modulo_id);