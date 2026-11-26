<!-- [Seq: 11] Sprint Review e Demonstração do Produto — Sprint 1 -->
<!-- [Onde Publicar]: Confluence (Espaço: DeliveryTech > 04. Acompanhamento > Sprint 01 - Review & Ata de Demonstração) | Jira (Relatório da Sprint / Velocity Chart + Novas Stories do Feedback) | Miro (Board de Feedback dos Stakeholders) | AVA (Encontro 14 - Prática 05) -->
# Sprint Review e Demonstração do Produto — Sprint 1: $PROJECT_NAME
## Prática 05 | Encontro 14 — Sprint Review e Demonstração do Produto

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Scrum Master / Facilitador:** $PROJECT_MANAGER  
**Sprint:** 1 (2 semanas — 16/11/2026 a 27/11/2026)  
**Data da Cerimônia:** 26/11/2026 (Duração: 60 minutos)  
**Status da Entrega:** ✅ 26 Story Points Entregues | 100% da Meta da Sprint Atingida

---

## 1. Preparação da Sprint Review (Atividade 1)

### 1.1 Agenda Detalhada da Reunião (60 minutos)

| Horário | Duração | Bloco | Responsável | Objetivo |
| :--- | :---: | :--- | :--- | :--- |
| 19h00 – 19h05 | 5 min | **Abertura & Contexto** | $PROJECT_MANAGER (SM) | Boas-vindas, regras da cerimônia e relembrar a Sprint Goal |
| 19h05 – 19h15 | 10 min | **Visão de Produto & Métricas** | Product Owner | Comparativo Planejado vs. Entregue, Burndown e Velocity |
| 19h15 – 19h35 | 20 min | **Demonstração Prática (Live Demo)** | Time Dev (Bruno, Ana, Diana) | Apresentação das US001 a US005 em fluxo real de usuário |
| 19h35 – 19h50 | 15 min | **Coleta de Feedback & Q&A** | $PROJECT_MANAGER + PO | Rodada de perguntas, reações e preenchimento de formulário |
| 19h50 – 20h00 | 10 min | **Próximos Passos & Roadmap** | Product Owner + SM | Prioridades da Sprint 2, impactos no roadmap e encerramento |

---

### 1.2 Checklist de Preparação do Ambiente e Material de Apoio

- [x] **Ambiente de Demonstração:** Aplicação Spring Boot rodando em `http://localhost:$SERVER_PORT` com banco populado com dados realistas.
- [x] **Plano de Contingência (Backup):** Vídeo gravado da demonstração completa + coleção Postman exportada caso haja instabilidade de rede.
- [x] **Material de Apoio:** Slides de contexto, gráfico Burndown atualizado, comparativo de Story Points e Roadmap de Releases.
- [x] **Gestão de Stakeholders:** Convites enviados com 48h de antecedência; formulário estruturado de feedback pronto.

### 1.3 Lista de Stakeholders Confirmados

| Stakeholder | Papel / Área | Expectativa Principal | Presença |
| :--- | :--- | :--- | :---: |
| **CEO ($PROJECT_NAME)** | Patrocinador Executivo | Ver progresso tangível, aderência ao orçamento e ROI | ✅ Confirmado |
| **Investidores Anjo** | Conselho / Capital | Validar viabilidade técnica e tração inicial do MVP | ✅ Confirmado |
| **Product Owner** | Gestão de Produto | Validar critérios de aceitação e aderência às dores do cliente | ✅ Confirmado |
| **Usuários Beta (3 clientes)** | Público-Alvo | Testar usabilidade real do cadastro, busca e carrinho | ✅ Confirmado |
| **Equipe de Marketing** | Aquisição / Growth | Coletar telas e diferenciais para material de pré-lançamento | ✅ Confirmado |

---

## 2. Roteiro e Demonstração das Funcionalidades (Atividade 2)

### 2.1 Storytelling e Persona da Demonstração
* **Persona:** *Mariana Silva, 29 anos, analista de marketing, busca pedir almoço rápido e confiável perto do escritório.*
* **Proposta de Valor:** *$VALUE_PROPOSITION*
* **Fluxo Lógico (20 minutos):** Cadastro $\rightarrow$ Login $\rightarrow$ Busca de Restaurantes $\rightarrow$ Visualização de Cardápio $\rightarrow$ Carrinho.

### 2.2 Script de Demonstração Prática (US001 a US005)

| Ordem | Story | Funcionalidade | Roteiro / Ação na Tela | Valor de Negócio Destacado | Tempo |
| :---: | :---: | :--- | :--- | :--- | :---: |
| 1 | **US001** | **Cadastro de Cliente** | Preencher nome, e-mail, CPF, telefone e CEP (com fallback ViaCEP). Validar mensagens de erro e criação de conta. | Onboarding sem fricção e dados validados na entrada. | 4 min |
| 2 | **US002** | **Login / Autenticação** | Realizar login com credenciais criadas, exibir token JWT ativo e proteção de rota privada. | Segurança LGPD e confiabilidade para pagamentos futuros. | 3 min |
| 3 | **US003** | **Buscar Restaurantes** | Pesquisar restaurantes por categoria ("Brasileira", "Pizza") e faixa de entrega; exibir lista ordenada. | Descoberta rápida de parceiros locais próximos ao cliente. | 4 min |
| 4 | **US004** | **Visualizar Cardápio** | Selecionar restaurante, navegar por categorias de pratos, fotos, descrições e preços. | Experiência visual clara que aumenta a taxa de conversão. | 4 min |
| 5 | **US005** | **Adicionar ao Carrinho** | Adicionar 2 itens, alterar quantidade, validar cálculo automático de subtotal + taxa de entrega. | Fluxo de compra intuitivo pronto para checkout na Sprint 2. | 5 min |

> **Diferencial Destacado:** Em apenas 10 dias úteis, o time saiu do zero (Sprint 0 de setup) para uma jornada navegável completa ponta a ponta (cadastro até carrinho) rodando sobre API REST (`/$ENDPOINT_NAME`) com testes automatizados.

---

## 3. Coleta, Categorização e Análise de Feedback (Atividade 3)

### 3.1 Registro Consolidado de Feedback dos Stakeholders

| ID | Origem | Categoria | Feedback / Solicitação | Impacto / Valor | Esforço | Prioridade |
| :---: | :--- | :--- | :--- | :---: | :---: | :---: |
| **FB01** | Usuário Beta 1 | 💡 Melhoria UX | Adicionar filtro por "Entrega Grátis" e "Tempo Máximo de Entrega" na busca (US003). | 🔥 Alto | 🟢 Baixo (3 SP) | **P1 (Sprint 2)** |
| **FB02** | CEO | ✨ Nova Feature | Permitir "Login com Google / OAuth2" para reduzir abandono no cadastro. | 🔥 Alto | 🟡 Médio (5 SP) | **P2 (Sprint 3)** |
| **FB03** | Investidor | ✅ Funcionalidade | Elogio à velocidade de resposta da API e clareza na arquitetura Spring Boot. | — | — | **Validado** |
| **FB04** | Usuário Beta 2 | 🛠️ Usabilidade | No carrinho (US005), exibir campo de "Observações do prato" (ex: *sem cebola*). | 🔥 Alto | 🟢 Baixo (2 SP) | **P1 (Sprint 2)** |
| **FB05** | Marketing | ✨ Nova Feature | Incluir selo "Restaurante Parceiro Destaque" na listagem para campanhas. | 🟡 Médio | 🟢 Baixo (2 SP) | **P2 (Sprint 2/3)** |
| **FB06** | PO | 🛠️ Técnica | Configurar ambiente de Staging público permanente (resolver IMP003) para testes dos betas. | 🔥 Alto | 🟡 Médio | **P1 (Imediato)** |

### 3.2 Síntese da Votação de Prioridades (Stakeholders)
1. **Checkout e Pagamento PIX/Cartão** (85% dos votos) — Essencial para fechar o ciclo do pedido.
2. **Observações no item do carrinho + Filtros na busca** (70% dos votos) — Quick wins de alta conversão.
3. **Acompanhamento de Status do Pedido em Tempo Real** (60% dos votos) — Diferencial de transparência.

---

## 4. Métricas e Indicadores de Sucesso da Sprint 1 (Atividade 4)

### 4.1 Métricas de Entrega e Qualidade

| Indicador | Planejado | Realizado | Status / Análise |
| :--- | :---: | :---: | :--- |
| **Story Points (Velocity)** | 24 SP (alvo: 20–25 SP) | **26 SP** | 🟢 **108% do previsto** (incluiu ajuste rápido de US005) |
| **User Stories Concluídas** | 5 US (US001 a US005) | **5 US (100%)** | 🟢 Todos os critérios de aceitação validados pelo PO |
| **Bugs Encontrados em Review** | $\le 3$ | **1 bug menor (UI)** | 🟢 Corrigido em hotfix durante validação de QA |
| **Cobertura de Testes Automatizados** | $\ge 80\%$ | **83%** | 🟢 Acima da meta definida no Definition of Done |
| **Taxa de Aprovação dos Stakeholders** | $\ge 4.0 / 5.0$ | **4.6 / 5.0** | 🟢 Excelente percepção de valor e confiança |

### 4.2 Burndown Resumido da Sprint 1 (Story Points Restantes)

```
SP Restantes
26 | ●
24 |   ●
20 |     ●   ● (IMP001/IMP002)
16 |           ●
12 |             ●
 8 |               ●
 4 |                 ●
 0 |___________________●___
    D1 D2 D3 D4 D5 D6 D7 D8 D9 D10
```
*Nota: Entre os dias 3 e 5 houve leve platô devido aos impedimentos IMP001 (API de CEP) e IMP002 (React), rapidamente destravados pelo Scrum Master e Pair Programming.*

### 4.3 Indicadores de Equipe e Impedimentos
* **Impedimentos Registrados:** 5 (`IMP001` a `IMP005`).
* **Impedimentos Resolvidos na Sprint:** 4 resolvidos (`IMP001`, `IMP002`, `IMP005` e contorno de `IMP004` com Buddy System); 1 escalado para solução definitiva de infra (`IMP003` — Staging TI).
* **Capacidade Efetiva Utilizada:** ~250h de 256h planejadas (97,6% de aderência).

---

## 5. Planejamento das Próximas Iterações e Ações (Atividade 5)

### 5.1 Atualização do Product Backlog e Impacto no Roadmap
* **Novas Stories Adicionadas:**
  * `US012`: Campo de observações por item no carrinho (`FB04` — 2 SP).
  * `US013`: Filtros avançados de entrega grátis e tempo estimado (`FB01` — 3 SP).
  * `US014`: Autenticação social OAuth2 Google (`FB02` — 5 SP, agendada para Sprint 3).
* **Projeção de MVP:** Mantendo a Velocity média projetada de **24–26 SP/sprint**, o MVP completo (incluindo Checkout, Pagamento e Rastreamento) tem conclusão estimada para o final da **Sprint 3** (`$END_DATE`).

### 5.2 Candidatos Preliminares para a Sprint 2

| Prioridade | Item | Descrição | Estimativa |
| :---: | :--- | :--- | :---: |
| 1 | **US006** | Finalização de Pedido (Checkout) e Endereço de Entrega | 8 SP |
| 2 | **US007** | Integração de Pagamento (PIX / Cartão Simulado) | 8 SP |
| 3 | **US008** | Acompanhamento de Status do Pedido em Tempo Real | 5 SP |
| 4 | **US012** | Observações do Prato no Carrinho (Feedback FB04) | 2 SP |
| 5 | **US013** | Filtros de Busca: Entrega Grátis e Tempo (Feedback FB01) | 3 SP |
| **Total** | — | **Sprint Goal Preliminar:** *Permitir que o cliente conclua o pedido, pague e acompanhe o status até a entrega.* | **26 SP** |

### 5.3 Plano de Comunicação Pós-Review

| Ação | Responsável | Canal | Prazo |
| :--- | :--- | :--- | :---: |
| Enviar ata consolidada + gravação da Demo aos stakeholders | $PROJECT_MANAGER (SM) | E-mail / Confluence | 27/11/2026 |
| Atualizar Product Backlog e repriorizar Sprint 2 no Jira | Product Owner | Jira / Git | 27/11/2026 |
| Realizar Sprint 1 Retrospective com o time | $PROJECT_MANAGER (SM) | Reunião Interna | 27/11/2026 |
| Sessão de Refinamento do Backlog para Sprint 2 | PO + Time Dev | Reunião Interna | 28/11/2026 |
