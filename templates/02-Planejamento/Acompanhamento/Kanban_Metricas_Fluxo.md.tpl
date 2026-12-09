<!-- [Seq: 13] Kanban Avançado e Métricas de Fluxo — Prática 07 -->
<!-- [Onde Publicar]: Jira (Board Kanban, Limites de WIP e Control Chart) | Confluence (Espaço: ${PROJECT_NAME} > 04. Acompanhamento > Kanban e Métricas de Fluxo) | AVA (Entrega da atividade prática 07) -->
# Kanban Avançado e Métricas de Fluxo — ${PROJECT_NAME}

**Projeto:** ${PROJECT_NAME} (${PROJECT_CODE})  
**Contexto / Metodologia:** ${COURSE_NAME}  
**Especialista em Fluxo / Gerente de Projeto:** ${PROJECT_MANAGER}  
**Período:** ${START_DATE} a ${END_DATE}  

---

## 1. Design do Sistema Kanban Avançado (Atividade 1)

### 1.1 Mapeamento do Fluxo de Valor (Value Stream Map)
| Etapa | Tempo de Processo (Touch Time) | Tempo de Espera (Wait Time) | Gargalo Identificado? |
| :--- | :---: | :---: | :---: |
| **Backlog / Triagem** | 15 min | 4h | Não |
| **Em Desenvolvimento** | 8h | 2h | Não |
| **Code Review** | 45 min | **18h** | **Sim (Principal)** |
| **Testes / QA** | 2h | 6h | Moderado |
| **Deploy / Produção** | 30 min | 1h | Não |

```mermaid
flowchart LR
    A["Backlog / Triagem<br/>(15m | Espera: 4h)"] --> B["Ready<br/>(WIP: 4)"]
    B --> C["Em Desenvolvimento<br/>(8h | WIP: 3)"]
    C --> D["Code Review - GARGALO<br/>(45m | Espera: 18h | WIP: 2)"]
    D --> E["Testes / QA<br/>(2h | Espera: 6h | WIP: 2)"]
    E --> F["Deploy / Done<br/>(30m | Espera: 1h)"]
```

### 1.2 Colunas do Board e Limites de WIP
- **Backlog Priorizado:** Sem limite de WIP (ordenado por valor de negócio).
- **Pronto para Dev (Ready):** WIP = 4 (garante fila enxuta).
- **Em Desenvolvimento:** WIP = 3 (evita sobrecarga e troca de contexto).
- **Code Review:** WIP = 2 (força revisão antes de puxar novas tarefas).
- **Testes / QA:** WIP = 2 (garante validação contínua).
- **Concluído (Done):** Sem limite de WIP.

### 1.3 Classes de Serviço e SLAs
| Classe de Serviço | Critério de Entrada | SLA Alvo (Lead Time) | Política de Fluxo |
| :--- | :--- | :---: | :--- |
| **Expedite (Urgente)** | Bug crítico em produção / indisponibilidade | **≤ 4 horas** | Fura a fila; máximo 1 item simultâneo. |
| **Data Fixa** | Entregas vinculadas a marcos legais ou comerciais | **Na data alvo** | Prioridade alta quando próximo ao prazo. |
| **Padrão** | Features e melhorias regulares do backlog | **≤ 3 dias úteis** | Segue ordem FIFO dentro da coluna. |
| **Intangível** | Dívida técnica, refatorações e automação | **≤ 7 dias úteis** | Reserva de 15% da capacidade semanal. |

---

## 2. Implementação de Métricas de Fluxo (Atividade 2)

| Métrica | Definição | Meta ${PROJECT_NAME} | Status / Alerta |
| :--- | :--- | :---: | :--- |
| **Lead Time** | Do pedido (Backlog) até produção | ≤ 3,5 dias | Alerta se > 5 dias |
| **Cycle Time** | Do início do dev até produção | ≤ 2,0 dias | Alerta se > 3 dias |
| **Throughput** | Itens concluídos por semana | 10–12 itens/sem | Alerta se < 8 itens/sem |
| **CFD (Cumulative Flow)** | Estabilidade entre entrada e saída | Faixas paralelas | Alerta se fila de Review crescer |
| **Taxa de Defeitos** | Bugs encontrados em produção | < 5% das entregas | Alerta imediato se > 5% |

---

## 3. Análise de Gargalos e Otimização (Atividade 3)

### 3.1 Gargalos e Causa Raiz
1. **Code Review bloqueando progresso (18h de espera):**
   - *Causa Raiz:* PRs muito grandes e falta de horário dedicado para revisão.
2. **Bugs descobertos apenas em produção:**
   - *Causa Raiz:* Ausência de testes automatizados na esteira e critérios de aceitação incompletos.
3. **Sobrecarga desigual entre membros:**
   - *Causa Raiz:* Especialização excessiva sem *pair programming*.

### 3.2 Experimentos de Melhoria e Balanceamento
- **Experimento 1 (PRs menores):** Limitar Pull Requests a no máximo 300 linhas; revisão obrigatória em até 2h.
- **Experimento 2 (Pair Programming):** Rodízio semanal entre membros para eliminar silos de conhecimento.
- **Experimento 3 (Política de Pull):** Antes de iniciar nova task, o dev deve verificar se há item parado em Code Review.

---

## 4. Previsibilidade e Planejamento (Atividade 4)

- **Simulação de Monte Carlo:** Baseada no histórico de Throughput (10–12 itens/sem), projeta-se com **85% de confiança** a entrega de **20 itens em 2 semanas**.
- **Aging Chart (Idade dos Itens):** Itens com mais de 48h na mesma coluna recebem marcador visual vermelho na Daily para desbloqueio imediato.
- **Capacity Planning:** 70% Features (Padrão/Data Fixa), 15% Dívida Técnica (Intangível), 15% Buffer para Expedite/Bugs.

---

## 5. Governança e Melhoria Contínua (Atividade 5)

### 5.1 Rituais de Fluxo
- **Daily Kanban (15 min):** Foco no board da direita para a esquerda (do mais próximo de Done para trás) e itens envelhecidos.
- **Weekly Replenishment & Flow Review (45 min):** Reabastecimento do backlog e análise de Cycle Time / Throughput.
- **Monthly Service Delivery Review (1h):** Análise de SLAs, CFD e tendências com stakeholders.
- **Quarterly Strategy & Evolution (2h):** Revisão das políticas de fluxo e metas organizacionais.

### 5.2 Políticas de Mudança e Evolução
- Qualquer alteração nos limites de WIP ou classes de serviço deve ser testada por 2 semanas e validada com dados de Cycle Time/Throughput.
- **Plano de Treinamento:** Workshop prático de 1h sobre métricas de fluxo e leitura de CFD/Aging Chart para toda a equipe.
