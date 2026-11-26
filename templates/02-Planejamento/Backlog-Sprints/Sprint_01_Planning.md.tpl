<!-- [Seq: 09] Sprint Planning — Sprint 1 -->
<!-- [Onde Publicar]: Jira (Sprint 1: Sprint Goal, Capacity, Stories comprometidas e Subtasks) | Confluence (Espaço: DeliveryTech > 03. Backlog e Sprints > Sprint 01 - Planning) | Miro (Board de Planning Poker / Capacity) | AVA (Encontro 08 - Prática 03) -->
# Sprint Planning — Sprint 1: $PROJECT_NAME
## Prática 03 | Sprint Planning e Estimativas — Planejamento Ágil Eficaz

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Scrum Master / Gerente de Projetos:** $PROJECT_MANAGER  
**Duração da Sprint:** 2 semanas — 10 dias úteis (16/11/2026 a 27/11/2026)  
**Metodologia:** Scrum Framework — Sprint Planning Meeting (Partes 1 e 2)

---

## 1. Sprint Goal (Meta da Sprint)

> *"Ao final desta Sprint, um cliente será capaz de **se cadastrar, fazer login e visualizar restaurantes disponíveis** para começar a validar a proposta de valor da $PROJECT_NAME com usuários reais."*

### Critérios de Sucesso da Sprint Goal:
* [x] Sistema de cadastro de clientes funcionando com validações completas;
* [x] Autenticação JWT (Login/Logout) operacional e segura;
* [x] Lista de restaurantes visível para o cliente logado;
* [x] Infraestrutura de desenvolvimento e banco de dados configurados;
* [x] Deploy em ambiente de staging com CI/CD básico;
* [x] Código com cobertura de testes automatizados $\ge 80\%$.

---

## 2. Capacity Planning — Disponibilidade da Equipe

| Membro | Papel | Disponibilidade | Capacidade Real (h) |
| :--- | :--- | :--- | :--- |
| Ana | Full-Stack Developer (Frontend Lead) | 80% — 2 dias de férias | 64h |
| Bruno | Full-Stack Developer (Backend Lead) | 100% | 80h |
| Carlos | Mobile Developer | 90% — treinamento parcial | 72h |
| Diana | UX/UI Designer | 100% | 80h |
| Eduardo | QA Engineer | 100% | 80h |
| Fernanda | DevOps / Infraestrutura | 70% — alocação parcial outros projetos | 56h |

### Cálculo de Capacidade Efetiva:
* **Total Teórico:** $6 \times 80\text{h} = 480\text{h}$
* **Total Real (disponibilidade declarada):** $64+80+72+80+80+56 = 432\text{h}$
* **Buffer de Incerteza (20%):** $432\text{h} \times 0.8 = 346\text{h}$
* **Deduções:**
  * Cerimônias e reuniões: $-40\text{h}$
  * Setup inicial e configurações: $-30\text{h}$
  * Curva de aprendizado (primeira Sprint): $-20\text{h}$
* **Capacidade Final para Desenvolvimento:** $\approx 256\text{h}$
* **Velocity Alvo (1ª Sprint):** 20 a 25 Story Points
* **Ratio de Referência:** $\approx 10$–$12\text{h}$ por Story Point

---

## 3. Seleção das User Stories — Sprint Backlog Comprometido

### Processo de Seleção (Sprint Planning Parte 1):
O Product Owner apresentou as histórias do topo do backlog priorizado. A equipe analisou os Critérios de Aceite, mapeou dependências técnicas e ajustou o escopo até que o comprometimento ficasse dentro da capacidade real.

**Backlog candidato inicial (overcommitment detectado):**
| ID | User Story | Story Points | MoSCoW |
|---|---|---|---|
| US010 | Setup ambiente de desenvolvimento (original) | 13 | Must Have |
| US001 | Cadastro de cliente | 5 | Must Have |
| US002 | Login/Logout | 3 | Must Have |
| US005 | Lista de restaurantes | 5 | Must Have |
| US003 | Perfil básico do usuário | 3 | Should Have |
| **Total inicial** | | **34 pts** | ⚠️ Acima da capacidade |

**Ajuste de escopo decidido em reunião (Scope Negotiation):**
* `US010` simplificado: apenas setup do banco, Docker e pipeline mínimo → **8 pts** (antes: 13);
* `US005` simplificada: lista básica sem filtros → **3 pts** (antes: 5);
* `US003` mantida com escopo reduzido (apenas campos essenciais).

### Sprint Backlog Final Comprometido — 22 Story Points:
| ID | User Story | SP | Owner Principal | Status |
|---|---|---|---|---|
| **US010** | Setup infra: ambiente dev, Docker, banco de dados e CI/CD básico | 8 | Fernanda + Bruno | 🔵 To Do |
| **US001** | Cadastro de cliente com validação e criptografia de senha | 5 | Ana + Bruno | 🔵 To Do |
| **US002** | Login e Logout com token JWT e controle de sessão | 3 | Ana + Bruno | 🔵 To Do |
| **US005** | Listagem básica de restaurantes por localização (CEP) | 3 | Ana + Carlos | 🔵 To Do |
| **US003** | Perfil básico do usuário (nome, e-mail, endereço principal) | 3 | Diana + Ana | 🔵 To Do |
| **Total** | | **22 SP** | | ✅ Dentro da capacidade |

> **Stories de backup** (puxar se houver folga): `US006 — Detalhes do restaurante` (3 pts), `US009 — Filtros básicos de busca` (2 pts).

---

## 4. Decomposição em Tasks — Task Breakdown Structure

### US001 — Cadastro de Cliente (5 Story Points | ~37h estimadas)

| Task ID | Descrição | Tipo | Estimativa | Responsável |
|---|---|---|---|---|
| T001.1 | Criar tela de cadastro (wireframe → HTML/CSS) | Frontend | 4h | Diana |
| T001.2 | Implementar formulário React com estado controlado | Frontend | 6h | Ana |
| T001.3 | Validações frontend (e-mail, senha forte, campos obrigatórios) | Frontend | 3h | Ana |
| T001.4 | Integração formulário com API REST | Frontend | 2h | Ana |
| T001.5 | Criar entidade `Usuario` e mapeamento JPA | Backend | 2h | Bruno |
| T001.6 | Endpoint `POST /api/usuarios` com persistência | Backend | 4h | Bruno |
| T001.7 | Validações backend com Bean Validation (`@Valid`) | Backend | 3h | Bruno |
| T001.8 | Hash de senha com BCrypt (`PasswordEncoder`) | Backend | 2h | Bruno |
| T001.9 | Escrever casos de teste unitário (JUnit) | QA | 3h | Eduardo |
| T001.10 | Testes automatizados da API (Postman/Newman) | QA | 4h | Eduardo |
| T001.11 | Testes manuais do fluxo completo de cadastro | QA | 2h | Eduardo |
| T001.12 | Configurar banco de dados MySQL e migrations (Flyway) | DevOps | 2h | Fernanda |

### US002 — Login e Logout com JWT (3 Story Points | ~27h estimadas)

| Task ID | Descrição | Tipo | Estimativa | Responsável |
|---|---|---|---|---|
| T002.1 | Criar tela de login e página de acesso | Frontend | 3h | Diana |
| T002.2 | Formulário de login React + gerenciamento de token | Frontend | 4h | Ana |
| T002.3 | Interceptor Axios para injeção do JWT no header | Frontend | 3h | Ana |
| T002.4 | Funcionalidade de logout com limpeza do storage | Frontend | 2h | Ana |
| T002.5 | Endpoint `POST /api/auth/login` com autenticação | Backend | 4h | Bruno |
| T002.6 | Geração e validação de JWT Token (Spring Security) | Backend | 3h | Bruno |
| T002.7 | Filtro de autenticação para rotas protegidas | Backend | 3h | Bruno |
| T002.8 | Casos de teste de autenticação (sucesso e falha) | QA | 2h | Eduardo |
| T002.9 | Testes de segurança: acesso sem token, token expirado | QA | 3h | Eduardo |

### US010 — Setup de Infraestrutura (8 Story Points | ~40h estimadas)

| Task ID | Descrição | Tipo | Estimativa | Responsável |
|---|---|---|---|---|
| T010.1 | Configurar ambiente local: JDK 17, Maven, Node.js | DevOps | 4h | Fernanda |
| T010.2 | Configurar Docker Compose (MySQL + Spring Boot) | DevOps | 6h | Fernanda |
| T010.3 | Configurar banco de dados de desenvolvimento e schemas iniciais | DevOps | 4h | Fernanda |
| T010.4 | Pipeline CI/CD básico no GitHub Actions (build + testes) | DevOps | 6h | Fernanda |
| T010.5 | Deploy em staging (`up.sh` + configurações SFTP) | DevOps | 4h | Fernanda |
| T010.6 | Validar `application.properties` e variáveis de ambiente | Backend | 3h | Bruno |
| T010.7 | Testar pipeline end-to-end com build e deploy automático | QA | 5h | Eduardo |
| T010.8 | Documentar processo de setup no `README.md` | Documentação | 3h | Bruno |

---

## 5. Mapeamento de Dependências e Sequência de Execução

```
US010 (Setup Infra) ──→ BLOQUEADOR → TODAS AS STORIES
        │
        ▼
US001 (Cadastro) ──→ PRÉ-REQUISITO ──→ US002 (Login/JWT)
                                              │
                                              ▼
                        US005 (Lista Restaurantes) ◄──► US003 (Perfil) [paralelo]
```

### Plano de Execução por Fase:
| Dias | Foco | Responsáveis |
|---|---|---|
| **Dias 1–3** | Setup total de infraestrutura, Docker, banco e pipeline | Fernanda (100%), Bruno (suporte) |
| **Dias 4–6** | Desenvolvimento paralelo: Cadastro (Ana+Bruno) + Design (Diana) | Ana, Bruno, Diana |
| **Dias 7–9** | Login/JWT, listagem de restaurantes e perfil | Ana, Bruno, Carlos |
| **Dia 10** | Testes integrados, ajustes finais e preparação da Demo | Eduardo, Todo o time |

---

## 6. Registro de Riscos da Sprint

| ID | Risco | Probabilidade | Impacto | Plano de Mitigação | Gatilho |
|---|---|---|---|---|---|
| R001 | Setup do ambiente mais demorado que o esperado | Alta | Alto | Fernanda dedicada 100% nos dias 1–3; Bruno em standby para suporte DevOps | Dia 3 sem ambiente funcional |
| R002 | Problemas de integração frontend ↔ backend (CORS, contratos) | Média | Médio | Definir contratos de API (OpenAPI) antes do desenvolvimento; mock de endpoints | Erros de integração no Dia 5 |
| R003 | Ana em férias 2 dias reduz capacidade frontend | Certa | Médio | Pair programming com Bruno antes das férias para transferir contexto | Início das férias (Dia 3) |
| R004 | Carlos com curva de aprendizado React Native | Alta | Baixo | Focar Carlos em web primeiro; mobile deslocado para Sprint 2 | Velocidade < 50% esperada até Dia 5 |
| R005 | Equipe nova — falhas de comunicação | Média | Alto | Daily Scrum rigoroso; canal de comunicação ativo no Slack/Teams; Scrum Master atento | Ausência em Daily ou tarefas sem atualização |
| R006 | Stories mais complexas do que estimado | Alta | Alto | Buffer de 20% na capacidade; stories de backup prontas; ajuste de escopo com PO | Velocity < 1.5 pts/dia no Dia 5 |

---

## 7. Sprint Backlog Visual — Kanban Inicial

| TO DO | IN PROGRESS | CODE REVIEW | TESTING | DONE |
|---|---|---|---|---|
| T001.2 (Ana) | T010.1 (Fernanda) | — | — | — |
| T001.3 (Ana) | T010.2 (Fernanda) | — | — | — |
| T001.5 (Bruno) | | | | |
| T001.6 (Bruno) | | | | |
| T002.5 (Bruno) | | | | |
| T001.1 (Diana) | | | | |
| T001.9 (Eduardo) | | | | |

> **WIP Limits (após ajuste Prática 04):** Doing $\le 4$ | Review $\le 2$ | Testing $\le 3$

---

## 8. Termo de Comprometimento da Equipe

> *"Nós, como Scrum Team da $PROJECT_NAME, nos comprometemos a entregar um sistema onde clientes possam se cadastrar, fazer login e visualizar restaurantes, trabalhando de forma colaborativa, transparente e mantendo alta qualidade em cada entrega."*

| Membro | Papel | Comprometimento |
|---|---|---|
| Fabiano Rocha ($PROJECT_MANAGER) | Scrum Master | ✅ Facilitação e remoção de impedimentos |
| Ana | Frontend Developer | ✅ Formulários, validações e integração com API |
| Bruno | Backend Developer | ✅ APIs REST, JWT e modelagem do banco |
| Carlos | Mobile Developer | ✅ Apoio frontend e setup do app mobile |
| Diana | UX/UI Designer | ✅ Telas, mockups e suporte em CSS |
| Eduardo | QA Engineer | ✅ Testes automatizados e casos de uso |
| Fernanda | DevOps Engineer | ✅ Infraestrutura, Docker e CI/CD |

**Definition of Done (DoD) acordado:**
* [x] Código revisado por pelo menos 1 par (Code Review aprovado);
* [x] Testes unitários com cobertura $\ge 80\%$;
* [x] Endpoint documentado no Swagger/OpenAPI;
* [x] Build do CI/CD passando (verde) no GitHub Actions;
* [x] Critérios de aceite validados e aprovados pelo Product Owner;
* [x] Deploy realizado em ambiente de staging.
