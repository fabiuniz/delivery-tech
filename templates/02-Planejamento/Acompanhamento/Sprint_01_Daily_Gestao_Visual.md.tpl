<!-- [Seq: 08] Acompanhamento da Sprint 01: Daily Scrum, Gestão Visual & Replanning -->
<!-- [Onde Publicar]: Jira (Active Sprint Board / Burndown Chart / Flags de Impedimento) | Miro (Quadro Kanban Visual da Daily + Checklist) | Confluence (Espaço: DeliveryTech > 04. Acompanhamento > Sprint 01 - Daily & Gestão Visual) | AVA (Encontro 10 - Prática 04) -->
# Relatório de Acompanhamento da Sprint 01 — $PROJECT_NAME
## Execução, Daily Scrum, Gestão Visual & Replanning (Prática 04)

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Gerente de Projetos / Scrum Master:** $PROJECT_MANAGER  
**Marco Temporal:** Dia 5 de 10 (50% do tempo decorrido da Sprint 1)  
**Sprint Goal Original:** *"Cliente pode se cadastrar, fazer login e ver restaurantes disponíveis"*  
**Compromisso Inicial:** 22 Story Points (35 tarefas técnicas)

---

## 1. Diagnóstico da Situação Atual (Dia 5 de 10)

No meio da Sprint 1, a equipe de engenharia da **DeliveryTech** deparou-se com o atrito comum da primeira iteração (curva de aprendizado de stack, atrasos de infraestrutura e dependências externas):

* **Progresso em Tarefas:** 45% concluídas (16 de 35 tasks) — ligeiramente atrás da meta esperada de 50%;
* **Progresso em Story Points:** 10 de 22 Story Points entregues (45%);
* **Velocidade Aferida:** $2.0\text{ pts/dia}$ vs. $2.4\text{ pts/dia}$ necessários para cumprir o escopo total de 22 pts (gap de 17%);
* **Burndown:** 12 Story Points restantes no Dia 5 (linha ideal projetava 11 pts);
* **Impedimentos Ativos:** 3 bloqueios em aberto afetando frontend, backend e ambiente de banco de dados;
* **Clima da Equipe (*Team Mood*):** Misto (alguns membros sobrecarregados, outros travados por dependências).

---

## 2. Facilitação do Daily Scrum (Timebox de 15 Minutos)

A condução do Daily Scrum ocorreu pontualmente às 09:00, em pé, diante do quadro visual, com foco exclusivo em identificar bloqueios e alinhar o esforço diário ao **Sprint Goal**:

### 🗣️ Status Individual dos Integrantes:
1. **Ana (Frontend Developer):**
   * *Ontem:* Concluiu o layout da tela de cadastro; iniciou a integração do formulário de autenticação em React.
   * *Hoje:* Resolver o conflito de dependências das bibliotecas React e finalizar a validação dos formulários.
   * *Impedimento:* Conflito de versões do React com a biblioteca de componentes bloqueando o build há 24h.
2. **Bruno (Backend Developer):**
   * *Ontem:* Finalizou a API de usuários (`/api/usuarios`); iniciou o endpoint de emissão de tokens JWT.
   * *Hoje:* Concluir o filtro de autenticação Spring Security e iniciar os endpoints da entidade principal (`$MAIN_ENTITY`).
   * *Impedimento:* Instabilidade e lentidão na API externa de consulta de CEP, gerando timeout nos testes unitários.
3. **Carlos (Mobile Developer):**
   * *Ontem:* Estudou os padrões de arquitetura do React Native e iniciou a estrutura base do app.
   * *Hoje:* Avançar na configuração do ambiente mobile e prototipar a primeira tela de listagem de restaurantes.
   * *Impedimento:* Dificuldade e lentidão na curva de aprendizado da stack.
4. **Diana (UX/UI Designer):**
   * *Ontem:* Finalizou o guia de estilos e os mockups de alta fidelidade para as telas de login e busca.
   * *Hoje:* Apoiar o time de frontend nos ajustes finos de CSS/responsividade.
   * *Impedimento:* Nenhum bloqueio no momento.
5. **Eduardo (QA Engineer):**
   * *Ontem:* Elaborou a matriz de testes funcionais e iniciou a automação de testes de regressão de API via Postman/Newman.
   * *Hoje:* Executar testes integrados nos endpoints finalizados de usuários.
   * *Impedimento:* Ambiente de homologação oscilando com perda de conexão com o banco.
6. **Fernanda (DevOps Engineer):**
   * *Ontem:* Estruturou o pipeline inicial no GitHub Actions e configurou contêineres Docker do banco de dados.
   * *Hoje:* Ajustar permissões de acesso ao ambiente e estabilizar as credenciais.
   * *Impedimento:* Liberação de credenciais formais da infraestrutura de homologação pendente com a TI central há 3 dias.

---

## 3. Gestão Visual: Kanban Board Otimizado com Limites de WIP

Para eliminar os gargalos identificados na primeira metade da Sprint, o Scrum Master reestruturou o quadro visual, criando colunas explícitas para itens travados (*Blocked*) e aplicando **Limites de Trabalho em Progresso (WIP Limits)**:

| BACKLOG (∞) | TO DO (∞) | DOING (WIP $\le$ 4) | REVIEW (WIP $\le$ 2) | TESTING (WIP $\le$ 3) | DONE (∞) | BLOCKED (∞) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| T001.9 | T005.3 | **T001.2** 🔴 *(JWT)* | T001.5 *(Docs)* | T010.1 *(Config)* | T001.1 *(Model)* | **T001.6** 🚫 *(React Conf.)* |
| T002.8 | T003.1 | **T001.7** 🟡 *(Form)* | T002.5 *(Review)* | T002.6 *(Valida)* | T010.2 *(Docker)* | **IMP001** 🚫 *(API CEP)* |
| T005.4 | | **T002.2** 🟢 *(Service)* | | T001.7 *(API User)* | T010.3 *(Banco)* | **IMP003** 🚫 *(Acesso TI)* |
| | | **T005.1** 🟢 *(Mobile)* | | | T002.1 *(DTOs)* | |

*Legenda Visual:*  
🔴 = Urgente / Crítico | 🟡 = Requer Atenção | 🟢 = Ritmo Normal | 🚫 = Item Bloqueado | 👥 = Trabalho em Par (*Pair Programming*)

### Regras de Fluxo Implementadas:
* **DOING $\le$ 4:** Ninguém puxa nova tarefa sem antes concluir ou destravar a que está em andamento (evita desperdício por multitarefa);
* **REVIEW $\le$ 2:** Limite rígido para impedir que o Code Review se torne o maior funil da equipe;
* **TESTING $\le$ 3:** Respeita a capacidade operacional do QA, garantindo validação aprofundada antes do fechamento.

---

## 4. Registro e Plano de Tratamento de Impedimentos (*Impediment Register*)

| ID | Descrição do Impedimento | Responsável | Dias Parado | Impacto | Urgência | Plano de Ação Definido | Prazo |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **IMP001** | API externa de consulta de CEP instável (30% de falha). | Bruno | 2 dias | 🔥 Alto | 🔴 Alta | Implementar serviço de Fallback local com Mock Data para testes e migrar chamada para ViaCEP resiliente. | Dia 5 (16h) |
| **IMP002** | Conflito de dependências no ecossistema React (Ana travada). | Ana + Bruno | 1 dia | ⚠️ Médio | 🔴 Alta | Sessão de *Pair Programming* imediata entre Ana e Bruno para alinhar versões no `package.json`. | Dia 5 (12h) |
| **IMP003** | Acesso ao banco de dados bloqueado pela equipe de segurança/TI. | Scrum Master | 3 dias | 🔥 Alto | 🟠 Média | Escalonamento executivo formal do Scrum Master junto ao CTO para liberação de credenciais. | Dia 5 (14h) |
| **IMP004** | Curva de aprendizado acentuada de Carlos no ambiente mobile. | Carlos | 2 dias | ⚠️ Médio | 🟡 Baixa | Instituir "Buddy System" com mentoria técnica do Bruno (1 hora diária). | Dia 6 |
| **IMP005** | Instabilidade intermitente no ambiente de homologação de testes. | Fernanda | 1 dia | ⚠️ Médio | 🟠 Média | Reinicialização limpa dos serviços conteinerizados e ajuste de alocação de memória nos pods. | Dia 5 (11h) |

---

## 5. Análise de Métricas da Sprint

### 📉 Burndown Chart (Dia 5 de 10)
```
Story Points Restantes
22 ┤ ● (Início)
20 ┤   ●
18 ┤     ●
16 ┤       ●
14 ┤         ●
12 ┤           ●●● [Progresso Real: 12 pts restantes]
11 ┤           ◇   [Linha Ideal esperada: 11 pts restantes]
 8 ┤
 4 ┤
 0 └────────────────────────────► Dias da Sprint
   1   2   3   4   5   6   7   8   9   10
```

### 📊 Velocidade e Capacidade da Equipe:
* **Velocidade Real:** $10\text{ pts} \div 5\text{ dias} = 2.0\text{ pts/dia}$;
* **Velocidade Necessária:** $12\text{ pts restantes} \div 5\text{ dias restantes} = 2.4\text{ pts/dia}$;
* **Projeção sem ajuste:** Conclusão de aproximadamente 20 Story Points (déficit de 2 a 3 pontos em relação aos 22 contratados);
* **Capacidade de Horas:** Ana (88%), Bruno (113% - sobrecarga por apoio ao time), Carlos (83%), Diana (95%), Eduardo (88%), Fernanda (114% - retrabalho com infraestrutura).

### 🧪 Indicadores de Qualidade:
* **Bugs identificados:** 3 encontrados (1 corrigido, 2 em análise);
* **Cobertura de testes automatizados:** 68% (meta do DoD estabelecida em 80%);
* **Tempo médio em Code Review:** 4.2 horas (reduzindo após limite de WIP).

---

## 6. Tomada de Decisão de Ajuste de Escopo (*Sprint Replanning*)

Diante dos dados do Burndown e do risco iminente de não entregar as funcionalidades essenciais com a qualidade exigida pelo *Definition of Done*, o Scrum Master convocou reunião emergencial com o **Product Owner**:

### Opções Analisadas:
1. **Manter o escopo original (Status Quo):** Probabilidade de sucesso de apenas 70%. Risco alto de entregar código sem testes ou atrasar a Sprint. *(Rejeitado)*
2. **Redução de Escopo (*Scope Reduction*):** Remover a User Story **US003 (Gestão de Perfil / Endereços — 3 Story Points)** da Sprint 1 e transferi-la para a Sprint 2. Probabilidade de sucesso: **90%**. *(Aprovado por Consenso)*
3. **Prorrogação da Sprint (+2 dias):** Quebra a cadência dos rituais Scrum da organização. *(Rejeitado)*

### 🎯 Backlog Ajustado da Sprint 1 (Meta de 19 Story Points):
Com a redução de 3 pontos, a nova velocidade necessária passa a ser de:
$$\text{Velocidade Necessária} = \frac{19 - 10}{5} = \frac{9}{5} = 1.8\text{ pts/dia}$$
Como a equipe já está produzindo a **2.0 pts/dia**, a Sprint 1 volta à zona de previsibilidade confortável e segura, garantindo:
* [x] **US010 — Setup de Infraestrutura & Banco:** Conclusão segura (70% pronta);
* [x] **US001 — Cadastro de Clientes:** Foco em testes unitários e homologação (80% pronta);
* [x] **US002 — Autenticação & Login JWT:** Entrega robusta e segura (60% pronta);
* [x] **US011 — Busca Georreferenciada de Restaurantes:** Integração com mock e API (30% pronta);
* [ ] **US003 — Gestão de Perfil (3 pts):** Repriorizada para o topo da **Sprint 2**.

---

## 7. Plano de Comunicação e Próximos Passos
1. **Alinhamento Imediato:** Comunicação ao time de desenvolvimento durante a Daily para reduzir a ansiedade sobre a US003;
2. **Atualização aos Stakeholders:** Envio do Status Report Executivo informando que o *Sprint Goal* original (*Cadastro, Login e Busca de Restaurantes*) permanece 100% blindado e viável;
3. **Foco em Qualidade:** O tempo liberado será canalizado para elevar a cobertura de testes de 68% para 80%, cumprindo rigorosamente o *Definition of Done*.
