<!-- [Seq: 10] Registro de Impedimentos — Sprint 1 -->
<!-- [Onde Publicar]: Confluence (Espaço: DeliveryTech > 04. Acompanhamento > Registro de Impedimentos IMP001–IMP005) | Jira (Issues marcadas com Flag "Impediment" no Active Sprint) | Miro (Matriz Impacto x Urgência no Board da Daily) | AVA (Encontro 10 - Complemento Prática 04) -->
# Registro de Impedimentos (Impediment Register) — $PROJECT_NAME
## Prática 04 | Complemento — Gestão de Impedimentos da Sprint 1

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Scrum Master:** $PROJECT_MANAGER  
**Sprint:** 1 | **Período:** 16/11/2026 a 27/11/2026  
**Última Atualização:** Dia 5 de 10 (18/11/2026)

---

## 1. Processo de Gestão de Impedimentos

O Scrum Master é o principal responsável pela identificação, priorização e remoção de impedimentos que bloqueiam o progresso da equipe. O fluxo adotado no $PROJECT_NAME segue quatro etapas:

```
IDENTIFICAÇÃO → REGISTRO → PRIORIZAÇÃO → AÇÃO/REMOÇÃO → FECHAMENTO
(Daily Scrum)   (Board)   (Impacto×Urgência)  (SM + Time)    (Follow-up)
```

---

## 2. Registro Completo de Impedimentos

### IMP001 — API de CEP Externa Instável
| Campo | Detalhe |
|---|---|
| **Status** | 🔄 Em Resolução |
| **Owner** | Bruno (Backend Developer) |
| **Dias Parado** | 2 dias |
| **Impacto** | 🔥 Alto — Bloqueia validação de endereços no cadastro e busca de restaurantes |
| **Urgência** | 🔴 Alta — Afeta tasks da Sprint Goal |
| **Descoberto em** | Daily Scrum — Dia 3 |
| **Descrição** | Serviço externo de consulta de CEP com 30% de taxa de falha. Timeouts causando falha em testes automatizados e bloqueando validações de endereço. |
| **Plano de Ação Imediato** | 1. Implementar camada de Fallback com Mock Data local para ambiente de desenvolvimento.<br>2. Substituir chamada primária para ViaCEP com circuit breaker. |
| **Plano de Longo Prazo** | Integrar biblioteca de resiliência (Resilience4j) com retry e fallback configurados no Spring Boot. |
| **Responsável pela Ação** | Bruno + Scrum Master ($PROJECT_MANAGER) |
| **Prazo** | Dia 5 — até 16h |
| **Resultado** | Fallback implementado; ViaCEP integrado como alternativa. Impedimento resolvido. |

---

### IMP002 — Conflito de Versões no Ecossistema React
| Campo | Detalhe |
|---|---|
| **Status** | ✅ Resolvido |
| **Owner** | Ana (Frontend Developer) |
| **Dias Parado** | 1 dia |
| **Impacto** | ⚠️ Médio — Ana bloqueada, frontend do cadastro parado |
| **Urgência** | 🔴 Alta — Task crítica para o Sprint Goal (US001) |
| **Descoberto em** | Daily Scrum — Dia 4 |
| **Descrição** | Incompatibilidade entre versões do React 18 e da biblioteca de formulários `react-hook-form`. Build falhando com erros de peer dependencies. |
| **Plano de Ação** | Sessão de Pair Programming entre Ana e Bruno para alinhar versões no `package.json`. Estratégia: fixar versões compatíveis e adicionar `--legacy-peer-deps` como flag de build temporária. |
| **Responsável** | Ana + Bruno |
| **Prazo** | Dia 5 — até 12h |
| **Resultado** | ✅ Conflito resolvido via fixação de versões. Build voltou a funcionar às 11h30. |

---

### IMP003 — Acesso ao Banco de Dados de Produção Negado pela TI
| Campo | Detalhe |
|---|---|
| **Status** | ⏳ Aguardando Resposta |
| **Owner** | Fernanda (DevOps) |
| **Dias Parado** | 3 dias |
| **Impacto** | 🔥 Alto — Deploy em staging bloqueado; testes integrados impossibilitados |
| **Urgência** | 🟠 Média — Staging não é bloqueante para o desenvolvimento local |
| **Descoberto em** | Kick-off da Sprint — Dia 1 |
| **Descrição** | Equipe de TI da organização não liberou credenciais de acesso ao ambiente de banco de dados de homologação (staging). Fernanda abriu chamado há 3 dias sem retorno. |
| **Plano de Ação** | 1. Escalonamento executivo: Scrum Master contata diretamente o CTO para pressionar TI.<br>2. Enquanto aguarda: usar banco H2 (em memória) para validações funcionais locais. |
| **Responsável** | Scrum Master ($PROJECT_MANAGER) + Product Owner |
| **Prazo** | Dia 5 — até 14h (reunião de escalação agendada) |
| **Resultado** | Pendente. Banco H2 adotado como contorno temporário para desenvolvimento. |

---

### IMP004 — Curva de Aprendizado de Carlos na Stack React Native
| Campo | Detalhe |
|---|---|
| **Status** | 📋 Monitorando |
| **Owner** | Carlos (Mobile Developer) |
| **Dias Parado** | 2 dias |
| **Impacto** | ⚠️ Médio — Desenvolvimento mobile mais lento que o esperado |
| **Urgência** | 🟡 Baixa — Mobile não é parte do Sprint Goal da Sprint 1 |
| **Descoberto em** | Daily Scrum — Dia 3 |
| **Descrição** | Carlos, recém-integrado ao time, encontrou dificuldade com a stack React Native + Expo. Hesita em fazer perguntas, o que piora o bloqueio. |
| **Plano de Ação** | 1. Instituir "Buddy System": Bruno como mentor técnico (1 hora/dia de mentoring).<br>2. Carlos redireciona esforço para suporte frontend web enquanto avança no aprendizado mobile.<br>3. Mobile formalmente deslocado para Sprint 2. |
| **Responsável** | Bruno (mentoring) + Scrum Master (coaching) |
| **Prazo** | Sessão agendada para Dia 6, 14h–16h |
| **Resultado** | Em andamento. Carlos contribuindo no frontend web; ritmo mobile normalizado para Sprint 2. |

---

### IMP005 — Instabilidade Intermitente do Ambiente de Homologação
| Campo | Detalhe |
|---|---|
| **Status** | ✅ Resolvido |
| **Owner** | Eduardo (QA) + Fernanda (DevOps) |
| **Dias Parado** | 1 dia |
| **Impacto** | ⚠️ Médio — Eduardo não consegue executar testes de integração de forma consistente |
| **Urgência** | 🟠 Média — Afeta a cadência de testes, mas não bloqueia desenvolvimento |
| **Descoberto em** | Daily Scrum — Dia 4 |
| **Descrição** | Containers Docker perdendo conexão com o banco de forma intermitente. Logs indicam timeout na pool de conexões do Hikari. |
| **Plano de Ação** | Fernanda reinicia os containers e ajusta as configurações de `max-pool-size` e `connection-timeout` no `application.properties`. |
| **Responsável** | Fernanda |
| **Prazo** | Dia 5 — até 11h |
| **Resultado** | ✅ Resolvido às 10h45. Pool ajustada de 5 para 10 conexões. Ambiente estável. |

---

## 3. Matriz de Priorização (Impacto × Urgência)

```
              ALTA URGÊNCIA
                    ▲
                    │
  🔥 IMP001        │ 🔥 IMP002 (✅)
  (API CEP)        │ (React Conf)
  CRÍTICO          │ CRÍTICO
                   │
 ───────────────────┼──────────────────► ALTO IMPACTO
                   │
  ⚠️ IMP005 (✅)  │ ⚠️ IMP003
  (Env. Teste)     │ (Acesso TI)
  QUICK WIN        │ IMPORTANTE
                   │
              BAIXA URGÊNCIA
                   │
  ⚠️ IMP004       │
  (Carlos)         │
  MONITORAR        │
```

| Quadrante | Impedimentos | Estratégia |
|---|---|---|
| 🔥 **Crítico** (Alto Impacto + Alta Urgência) | IMP001, IMP002 | Ação imediata — Scrum Master bloqueia agenda |
| ⚡ **Importante** (Alto Impacto + Baixa Urgência) | IMP003 | Escalonamento estruturado — reunião executiva |
| ✅ **Quick Win** (Baixo Impacto + Alta Urgência) | IMP005 | Resolução rápida — ação técnica direta |
| 👁️ **Monitorar** (Baixo Impacto + Baixa Urgência) | IMP004 | Acompanhamento diário com ação planejada |

---

## 4. Resumo Executivo — Situação dos Impedimentos (Dia 5)

| ID | Descrição | Status | Responsável | Dias |
|---|---|---|---|---|
| IMP001 | API de CEP externa instável | 🔄 Em Resolução | Bruno | 2 |
| IMP002 | Conflito de versões React | ✅ Resolvido | Ana + Bruno | 1 |
| IMP003 | Acesso ao banco de produção | ⏳ Aguardando | SM + PO | 3 |
| IMP004 | Curva de aprendizado Carlos | 📋 Monitorando | Bruno + SM | 2 |
| IMP005 | Ambiente de testes instável | ✅ Resolvido | Fernanda | 1 |

**Impedimentos Críticos em Aberto:** 1 (IMP001)  
**Impedimentos Resolvidos:** 2 (IMP002, IMP005)  
**Impedimentos sob Controle:** 2 (IMP003, IMP004)
