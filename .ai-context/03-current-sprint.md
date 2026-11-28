# Status Atual das Sprints — $PROJECT_NAME

## Sprint 1 (16/11/2026 a 27/11/2026) — ✅ CONCLUÍDA
- **Sprint Goal:** *"Permitir que um cliente se cadastre, faça login e visualize restaurantes disponíveis, cardápio e carrinho."* — **100% Atingida.**
- **Entregas Concluídas (26 SP | Velocity: 26 SP | Cobertura de Testes: 83%):**
  - [x] **US001** - Cadastro de Cliente
  - [x] **US002** - Login e Autenticação (JWT)
  - [x] **US003** - Buscar Restaurantes
  - [x] **US004** - Visualizar Cardápio
  - [x] **US005** - Adicionar ao Carrinho
- **Cerimônias & Artefatos Gerados:**
  - Planning (`Sprint_01_Planning.md`), Daily & Gestão Visual (`Sprint_01_Daily_Gestao_Visual.md`), Impedimentos (`Registro_Impedimentos.md`), Review (`Sprint_01_Review_Demonstracao.md` — nota 4,6/5,0) e Retrospectiva (`Sprint_01_Retrospectiva.md`).
- **Impedimentos da Sprint 1 (`IMP001`–`IMP005`):**
  - Resolvidos/contornados: `IMP001` (Fallback ViaCEP), `IMP002` (React lockfile), `IMP004` (Buddy System), `IMP005` (Pool Hikari).
  - Em acompanhamento (escalado): `IMP003` (Credenciais de Staging com TI).

---

## Próximo Ciclo: Preparação da Sprint 2
- **Sprint Goal Preliminar:** *"Permitir que o cliente conclua o pedido, realize o pagamento e acompanhe o status até a entrega."* (26 SP)
- **Backlog Candidato:** `US006` (8 SP), `US007` (8 SP), `US008` (5 SP), `US012` (2 SP), `US013` (3 SP).
- **Experimentos de Melhoria Contínua (Retrospectiva):**
  - **EXP-01:** Contrato OpenAPI/Swagger antes do código paralelo + DoR/DoD revisados.
  - **EXP-02:** Checklist pré-Sprint de acessos/infra 48h antes da Planning + lockfiles.
  - **EXP-03:** Limite de WIP = 3 na coluna *Em Teste (QA)* do Kanban.
