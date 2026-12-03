# Diário de Bordo e Próximos Passos

## Ponto de Parada Atual (Leia ao abrir o notebook)
* **Fase atual:** Fase 3 — Segurança (JWT + Cookies HttpOnly) e Regras de Negócio
* **Próxima ação imediata:** Criar os Repositories JPA e configurar o Spring Security com BCrypt e JWT
* **Bloqueios / Pendências:** Nenhum.

---

## Checklist de Execução

### Fase 1: Engenharia e Documentação Base
- [x] Criar repositório no GitHub com `.gitignore` de segurança e licença MIT
- [x] Escrever `README.md` arquitetural
- [x] Documentar ADRs (YouTube Não Listado e Isolamento Multi-tenant)
- [x] Modelar DER do banco PostgreSQL em Mermaid
- [x] **Revisão final:** Validar renderização do diagrama no GitHub e `git status` limpo

### Fase 2: Fundação do Backend e Banco de Dados 
- [ x] Criar conta gratuita no Neon ou Supabase e obter URL de conexão PostgreSQL
- [ x] Gerar projeto Spring Boot 3 (Java 21, Maven) na pasta `/backend`
- [ x] Configurar `application.yml` usando variáveis de ambiente (sem senhas no código)
- [ x] Criar migration `V1__create_schema.sql` com o Flyway e validar criação das tabelas
- [ x] Implementar entidades JPA (`Usuario`, `Professor`, `Aluno`, `Materia`, `Matricula`)

### Fase 3: Segurança (JWT + Cookies) e Regras de Negócio
- [ ] Implementar cadastro de Professor (gerando código de convite único)
- [ ] Implementar cadastro de Aluno vinculado ao código do Professor
- [ ] Configurar Spring Security + JWT em cookie `HttpOnly`
- [ ] Criar endpoints de liberação de matérias pelo Professor
- [ ] Implementar CRUD de Módulos e Aulas (extração de ID do YouTube)

### Fase 4: Storage de PDFs, IA (Gemini) e Mural de Notícias
- [ ] Integrar upload de PDF com validação de *magic bytes* e geração de *Presigned URL*
- [ ] Integrar API gratuita do Google Gemini para gerar rascunhos de Quiz
- [ ] Criar serviço agendado (`@Scheduled`) de coleta de feeds RSS de educação

### Fase 5: Frontend (React + TypeScript) e Deploy 24/7
- [ ] Inicializar projeto Vite + React + TypeScript + Tailwind em `/frontend`
- [ ] Construir telas públicas (Home com notícias, Login e Cadastro com código)
- [ ] Construir Painel do Professor e Área de Estudos do Aluno
- [ ] Escrever testes de segurança (`MockMvc`) e publicar na Cloudflare + servidor Java