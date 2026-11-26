<!-- [Seq: 12] Sprint Retrospective e Melhoria Contínua — Sprint 1 -->
<!-- [Onde Publicar]: Miro (Board: Start/Stop/Continue, 5 Porquês, Ishikawa e Kaizen Board) | Confluence (Espaço: DeliveryTech > 04. Acompanhamento > Sprint 01 - Retrospectiva & PDCA) | Jira (Tasks de Melhoria Contínua KZN-01..05 e atualização do DoD) | AVA (Encontro 16 - Prática 06) -->
# Sprint Retrospective e Melhoria Contínua — Sprint 1: $PROJECT_NAME
## Prática 06 | Encontro 16 — Sprint Retrospective e Melhoria Contínua

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Scrum Master / Facilitador:** $PROJECT_MANAGER  
**Sprint:** 1 (16/11/2026 a 27/11/2026)  
**Data da Cerimônia:** 27/11/2026 (Duração: 60 minutos)  
**Foco:** *Como podemos melhorar nossa maneira de construir o produto?*

---

## 1. Preparação e Estrutura da Retrospectiva (Atividade 1)

### 1.1 Prime Directive e Regras de Segurança Psicológica
> **Prime Directive (Norm Kerth):** *"Independentemente do que descobrirmos, compreendemos e acreditamos verdadeiramente que todos fizeram o melhor trabalho possível, considerando o que sabiam naquele momento, suas habilidades e capacidades, os recursos disponíveis e a situação atual."*

* **Regras:** Foco em processos e fatos (não em culpados), confidencialidade da sala, fala equilibrada para todos e saída obrigatória com **ações mensuráveis**.
* **Técnica Escolhida:** **Start / Stop / Continue** combinada com **5 Porquês**, **Diagrama de Ishikawa** e ciclo **PDCA + Kaizen**.

### 1.2 Agenda Detalhada (60 minutos)

| Fase | Duração | Atividade | Ferramenta / Dinâmica |
| :--- | :---: | :--- | :--- |
| **1. Set the Stage** | 5 min | Prime Directive + Check-in emocional da equipe (1 a 5) | Termômetro de Humor |
| **2. Gather Data** | 15 min | Coleta estruturada de fatos da Sprint 1 (dados + percepções) | Start / Stop / Continue |
| **3. Generate Insights** | 15 min | Investigação de causas raiz e padrões dos problemas | 5 Porquês + Ishikawa |
| **4. Decide What to Do** | 15 min | Priorização Impacto $\times$ Esforço e desenho de experimentos | PDCA + Kaizen + Kanban |
| **5. Close Retrospective** | 10 min | Compromissos, atualização do DoD e rituais de follow-up | Plano de Ação & Métricas |

---

## 2. Coleta de Insights — Start / Stop / Continue (Atividade 2)

### 2.1 Check-in da Equipe (Média: 4,0 / 5,0)
* **Sucessos Celebrados:** 26 Story Points entregues (108% da meta), Demo aprovada pelos stakeholders (nota 4,6/5,0), união do time no *Pair Programming* (IMP002) e *Buddy System* (IMP004).

### 2.2 Quadro Start / Stop / Continue

| 🟢 **CONTINUE (O que funcionou bem)** | 🔴 **STOP (O que devemos parar)** | 🚀 **START (O que vamos começar)** |
| :--- | :--- | :--- |
| Pair Programming rápido para destravar bloqueios críticos (ex: React). | Iniciar desenvolvimento de stories sem validar acessos e dependências de infra antes. | Checklist pré-Sprint de acessos, credenciais e variáveis de ambiente (Pré-Kickoff). |
| Buddy System (1h/dia de mentoria técnica entre Bruno e Carlos). | Deixar dúvidas de integração Front $\times$ Back para o fim da sprint. | **Contract-First (Swagger/OpenAPI)** alinhado entre Front e Back antes do código. |
| Daily Scrum focado em impedimentos e gestão visual no board. | Considerar tarefa "Pronta" sem rodar testes de integração locais e revisão de DoD. | **WIP Limit** no Kanban (máx. 2 itens por pessoa / 3 em QA) + revisão formal do DoD. |

---

## 3. Análise de Impedimentos, 5 Porquês e Ishikawa (Atividade 3)

### 3.1 Mapeamento Consolidado dos Impedimentos da Sprint 1

| ID | Impedimento | Categoria | Tempo Parado | Recorrente? | Causa Aparente |
| :--- | :--- | :--- | :---: | :---: | :--- |
| `IMP001` | API de CEP externa instável | Técnico | 2 dias | Potencial | Dependência direta sem fallback |
| `IMP002` | Conflito de versões React | Técnico | 1 dia | Potencial | Falta de lockfile / padrão de versão |
| `IMP003` | Acesso ao banco de Staging negado | Organizacional | 3 dias | **Sim** | Solicitação tardia à TI sem SLA |
| `IMP004` | Curva de aprendizado React Native | Pessoal / Skill | 2 dias | Não | Onboarding técnico sem mentoria prévia |
| `IMP005` | Instabilidade do ambiente de homologação | Técnico / Infra | 1 dia | Potencial | Pool Hikari subdimensionada (5 conexões) |

### 3.2 Investigação de Causa Raiz — Técnica dos 5 Porquês (`IMP003` e Ruído Front/Back)

**Problema A: Atraso de 3 dias para acesso ao ambiente de Staging (`IMP003`)**
1. *Por quê?* A TI não liberou as credenciais do banco até o Dia 4.
2. *Por quê?* O chamado foi aberto apenas no Dia 1 da Sprint (Kick-off).
3. *Por quê?* Não sabíamos quais acessos externos seriam necessários antes de começar a codificar.
4. *Por quê?* O Refinamento do Backlog não verifica pré-requisitos de infraestrutura e segurança.
5. **Por quê? (Causa Raiz):** Falta um **Checklist de Definition of Ready (DoR)** exigindo acessos/infra aprovados antes de a story entrar na Sprint.

**Problema B: Estimativas imprecisas e retrabalho entre Frontend e Backend**
1. *Por quê?* Algumas tasks levaram 30% mais tempo que o estimado na Planning.
2. *Por quê?* O Frontend precisou ajustar payloads após a API já estar pronta.
3. *Por quê?* Os contratos JSON dos endpoints (`/$ENDPOINT_NAME`) não estavam formalizados antes do desenvolvimento paralelo.
4. *Por quê?* A Definition of Done (DoD) não exigia contrato Swagger validado no início da task.
5. **Por quê? (Causa Raiz):** Ausência de **alinhamento prévio de contrato (OpenAPI) e critérios claros de DoR/DoD**.

### 3.3 Diagrama de Ishikawa (Espinha de Peixe) — Atrasos e Atritos na Sprint 1

```
  PESSOAS                          PROCESSO
  ├── Curva de aprendizado (IMP004)├── DoR sem checagem de acessos
  └── Hesitação inicial em pedir   └── DoD ambíguo para "Pronto"
      ajuda                                  │
                                             ▼
 ════════════════════════════════════════════╬══► ATRASOS & RETRABALHO
                                             ▲    NA SPRINT 1
  TECNOLOGIA                       AMBIENTE  │
  ├── Dependência externa sem mock ├── Staging sem credenciais (IMP003)
  └── Conflito libs React (IMP002) └── Pool de conexões baixa (IMP005)
```

---

## 4. Experimentos de Melhoria — PDCA, Kaizen e Matriz Impacto × Esforço (Atividade 4)

### 4.1 Priorização (Matriz Impacto $\times$ Esforço)

| Melhoria Proposta | Impacto | Esforço | Tipo | Decisão |
| :--- | :---: | :---: | :--- | :---: |
| **EXP-01:** DoD e DoR revisados + Contrato OpenAPI antes de codar | 🔥 Alto | 🟢 Baixo | **Kaizen** | ✅ **Selecionado (Sprint 2)** |
| **EXP-02:** Checklist pré-Sprint de Infra/Acessos + `.nvmrc`/`lockfile` | 🔥 Alto | 🟢 Baixo | **Kaizen** | ✅ **Selecionado (Sprint 2)** |
| **EXP-03:** Limite de WIP no Kanban (máx. 3 itens em QA) | 🔥 Alto | 🟢 Baixo | **Kanban** | ✅ **Selecionado (Sprint 2)** |
| **EXP-04:** Automação completa de E2E com Cypress | 🟡 Médio | 🔴 Alto | Projeto | ⏳ Backlog Técnico (Sprint 3) |

### 4.2 Design dos Experimentos (Ciclo PDCA)

#### 🧪 Experimento 1 (`EXP-01`): Contrato OpenAPI + DoD/DoR Claros
* **Hipótese (Plan):** Se definirmos o contrato Swagger/OpenAPI e validarmos o DoR antes de iniciar o código paralelo, reduziremos o retrabalho entre Front e Back em pelo menos 50%.
* **Execução (Do):** Obrigatório publicar o payload no Swagger no Dia 1 de cada story da Sprint 2; checklist de DoD atualizado no Jira/Confluence.
* **Métrica de Sucesso (Check):** $\le 1$ ajuste de contrato após início do Front; acurácia de estimativa $\ge 85\%$.
* **Critério de Decisão (Act):** Manter definitivamente no processo se atingir $\ge 85\%$ de acurácia; ajustar formato caso gere burocracia excessiva.
* **Responsáveis:** Bruno (Back) + Ana (Front) + Eduardo (QA) | **Prazo:** Início da Sprint 2.

#### 🧪 Experimento 2 (`EXP-02`): Checklist Pré-Sprint de Infra & Lock de Ambiente
* **Hipótese (Plan):** Se rodarmos um checklist de acessos 48h antes da Planning e travarmos versões (`package-lock.json` / `pom.xml`), zeraremos bloqueios de setup e acesso na Sprint 2.
* **Execução (Do):** Fernanda e $PROJECT_MANAGER revisam pré-requisitos de ambiente no Refinamento (48h antes da Planning).
* **Métrica de Sucesso (Check):** **0 dias perdidos** por falta de acesso ou conflito de dependência na Sprint 2 (vs. 4 dias na Sprint 1).
* **Responsáveis:** Fernanda (DevOps) + $PROJECT_MANAGER (SM) | **Prazo:** 48h antes da Planning da Sprint 2.

#### 🧪 Experimento 3 (`EXP-03`): Limite de WIP no Quadro Kanban
* **Hipótese (Plan):** Limitando o WIP da coluna *Em Teste (QA)* a 3 itens simultâneos, evitaremos gargalo no final da sprint e reduziremos o *Cycle Time*.
* **Execução (Do):** Quando *Em Teste* atingir 3 cards, desenvolvedores ajudam Eduardo nos testes antes de puxar novas tasks.
* **Métrica de Sucesso (Check):** Redução do *Cycle Time* médio de 3,2 dias para $\le 2,2$ dias e zero acúmulo de cards no Dia 9/10.
* **Responsáveis:** Eduardo (QA) + Todo o Time | **Prazo:** Imediato (Sprint 2).

---

## 5. Artefatos de Acompanhamento e Métricas Ágeis (Atividade 5)

### 5.1 Board de Melhorias Contínuas (Kaizen Board)

| ID | Ação de Melhoria | Responsável | Prazo | Status |
| :---: | :--- | :--- | :---: | :---: |
| **KZN-01** | Publicar DoR e DoD revisados no repositório e Jira | $PROJECT_MANAGER + PO | 28/11/2026 | 🔄 Em Andamento |
| **KZN-02** | Criar template Swagger/OpenAPI padrão para endpoints | Bruno | 28/11/2026 | 📋 A Fazer |
| **KZN-03** | Fixar `package-lock.json` e `.nvmrc` no Front | Ana | 27/11/2026 | ✅ Concluído |
| **KZN-04** | Configurar limite de WIP = 3 na coluna QA do Kanban | Eduardo + SM | 28/11/2026 | 📋 A Fazer |
| **KZN-05** | Checklist de acessos de Staging 48h antes da Sprint 2 | Fernanda | 28/11/2026 | 🔄 Em Andamento |

### 5.2 Painel Comparativo de Métricas Ágeis (Baseline Sprint 1 $\rightarrow$ Meta Sprint 2)

| Métrica Ágil | Baseline (Sprint 1) | Meta (Sprint 2) | Ferramenta de Medição |
| :--- | :---: | :---: | :--- |
| **Velocity** | 26 SP | 24–26 SP (estável) | Jira / Burndown |
| **Dias Perdidos por Impedimentos** | 9 dias (acumulados) | $\le 2$ dias | Registro de Impedimentos |
| **Cycle Time Médio por Story** | 3,2 dias | $\le 2,2$ dias | Quadro Kanban |
| **Cobertura de Testes Automatizados** | 83% | $\ge 85\%$ | Maven / Jacoco |
| **Satisfação / Moral da Equipe** | 4,0 / 5,0 | $\ge 4,4 / 5,0$ | Check-in Retrospectiva |

### 5.3 Rituais de Follow-up
* **Check-in de Meio de Sprint (Dia 5 da Sprint 2):** 10 minutos após a Daily para checar o andamento de `EXP-01`, `EXP-02` e `EXP-03` (etapa *Check* do PDCA).
* **Próxima Retrospectiva:** Final da Sprint 2 — avaliar métricas dos 3 experimentos e decidir pela padronização (*Act*) ou ajuste.
