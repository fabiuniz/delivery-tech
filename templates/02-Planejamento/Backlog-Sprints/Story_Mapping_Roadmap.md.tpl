<!-- [Seq: 07] User Story Mapping & Roadmap Estratégico de Releases -->
<!-- [Onde Publicar]: Miro (Board: User Story Mapping & Roadmap de Releases MVP/V1/V2) | Confluence (Espaço: DeliveryTech > 03. Backlog e Sprints > Story Mapping & Roadmap) | Jira (Timeline / Releases) | AVA (Encontro 06 - Prática 02) -->
# User Story Mapping & Roadmap Estratégico de Releases — $PROJECT_NAME

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Líder / Gerente de Projetos:** $PROJECT_MANAGER  
**Segmento:** $BUSINESS_SEGMENT  
**Metodologia:** Story Mapping de Jeff Patton & Planejamento por Ondas Sucessivas (*Rolling Wave Planning*)

---

## 1. Estrutura do Story Mapping (Jornada do Usuário)

O Story Mapping organiza o backlog de maneira bidimensional:
* **Eixo Horizontal (Jornada do Cliente):** Sequência cronológica das atividades do consumidor na experiência de pedir comida.
* **Eixo Vertical (Nível de Sofisticação / Prioridade):** Fatiamento das histórias em incrementos funcionais (*Releases*), separando o essencial do desejável.

```mermaid
flowchart LR
    A["1. Descoberta"] --> B["2. Cadastro"]
    B --> C["3. Exploração"]
    C --> D["4. Seleção"]
    D --> E["5. Pagamento"]
    E --> F["6. Acompanhamento"]
    F --> G["7. Recebimento"]
    G --> H["8. Avaliação"]
    H --> I["9. Retenção"]
```

---

## 2. Matriz Completa de Story Mapping

| Etapa da Jornada | 🟥 Release 1: MVP Core (Sprints 1–4) | 🟨 Release 2: Growth Features (Sprints 5–8) | 🟩 Release 3: Premium / Inovação (Sprints 9–12) |
| :--- | :--- | :--- | :--- |
| **1. Descoberta** | Landing page simples com explicação do produto e links de acesso web. | Otimização para SEO local e compartilhamento de link do restaurante via WhatsApp. | Campanha integrada de indicação (*Member-Get-Member*) com código promocional. |
| **2. Cadastro** | **US001:** Cadastro básico com e-mail/senha.<br>**US002:** Login simples e JWT. | **US003:** Múltiplos endereços salvos.<br>**US004:** Recuperação de senha por e-mail. | Login social (Google / Apple ID) e autenticação biométrica no mobile. |
| **3. Exploração** | **US011:** Busca simples por CEP (raio de 5 km) e listagem básica de restaurantes abertos. | **US012:** Filtros por categoria (pizzas, burgers, etc.), tempo de entrega e frete grátis. | **US025:** Recomendações personalizadas via Machine Learning baseadas em histórico. |
| **4. Seleção** | **US007:** Cardápio com nome, preço e foto simples.<br>**US013:** Carrinho e **US014:** Regra monorestaurante. | **US009:** Customização de pratos com adicionais, ingredientes e campo de observação. | Montagem de combos inteligentes e comparação de preços entre estabelecimentos similares. |
| **5. Pagamento** | **US016:** Checkout instantâneo com geração de PIX (QR Code dinâmico). | **US017:** Pagamento via Cartão de Crédito e Débito com tokenização segura. | Pagamento com carteira digital (Apple Pay / Google Pay) e divisão de conta (*split*). |
| **6. Acompanhamento** | **US021:** Linha do tempo visual estática (*Confirmado $\to$ Pronto $\to$ A caminho*). | **US022:** Notificações push automáticas no celular a cada mudança de etapa. | Rastreamento do entregador em mapa interativo via GPS em tempo real. |
| **7. Recebimento** | Confirmação manual de entrega pelo próprio cliente ou restaurante. | **US023:** Código de segurança de 4 dígitos informado ao entregador na entrega. | Registro de foto da entrega e suporte ágil via chat no app em caso de extravio. |
| **8. Avaliação** | Registro simplificado de sucesso/erro via suporte de atendimento. | **US024:** Avaliação por estrelas (1 a 5) com comentário opcional sobre comida e entrega. | Selos de destaque ("Top Restaurante") concedidos aos estabelecimentos melhor avaliados. |
| **9. Retenção** | Possibilidade de realizar novo pedido manualmente. | **US018:** Histórico de pedidos anteriores com opção de "Pedir Novamente em 1 Clique". | Clube de assinaturas com frete gratuito mensal e cupons de fidelidade progressivos. |

---

## 3. Planejamento das Três Releases Estratégicas

### 🟥 Release 1 — MVP Core (Sprints 1 a 4)
* **Objetivo de Negócio:** Lançar a operação mínima viável no mercado, validando a aderência técnica da arquitetura Spring Boot, o fluxo transacional de ponta a ponta e a liquidação via PIX.
* **Escopo Funcional:**
  * Autenticação e perfis essenciais (US001, US002, US006);
  * Busca geolocalizada básica por CEP num raio de 5 km (US011);
  * Catálogo de pratos e carrinho com regra monorestaurante (US007, US013, US014);
  * Integração de checkout com PIX (US016);
  * Gestão de status de pedidos pelo painel do restaurante (US008, US021).
* **Métricas de Sucesso:**
  * 🎯 **50 pedidos/semana** no primeiro mês de operação piloto;
  * ⏱️ Taxa de conclusão de pedidos no checkout $\ge 75\%$;
  * ⚡ Tempo de resposta médio das APIs REST $\le 250\text{ ms}$.

---

### 🟨 Release 2 — Growth & Scale (Sprints 5 a 8)
* **Objetivo de Negócio:** Aprimorar a experiência do consumidor, reduzir atritos de checkout introduzindo cartões de crédito e otimizar a logística com notificações push e múltiplos endereços.
* **Escopo Funcional:**
  * Gestão de múltiplos endereços e recuperação de senha (US003, US004);
  * Filtros avançados por categoria, preço e tempo de entrega (US012);
  * Checkout com cartão de crédito/débito e tokenização (US017);
  * Histórico de pedidos com recurso "Pedir Novamente" (US018);
  * Notificações de mudança de status em tempo real (US022);
  * Avaliação pós-entrega com notas e comentários (US024).
* **Métricas de Sucesso:**
  * 🎯 **200 pedidos/semana**;
  * ⭐ NPS da plataforma $\ge 60$;
  * 🔄 Taxa de recompra mensal $\ge 30\%$.

---

### 🟩 Release 3 — Premium, Retenção & IA (Sprints 9 a 12)
* **Objetivo de Negócio:** Fidelizar a base de clientes, diferenciar o produto da concorrência através de algoritmos de inteligência artificial e automatizar a conciliação financeira de repasses.
* **Escopo Funcional:**
  * Motor de recomendação inteligente de pratos baseado em IA e comportamento (US025);
  * Conciliação financeira automatizada e relatórios contábeis de repasse (US019);
  * Políticas de estorno automático e gestão de cupons avançados (US015, US020);
  * Rastreamento de entregador com mapa ao vivo e código de confirmação.
* **Métricas de Sucesso:**
  * 🎯 **500 pedidos/semana**;
  * 💰 Redução do Custo de Aquisição de Clientes (CAC) em 25%;
  * 📈 Aumento do Lifetime Value (LTV) em 35%.

---

## 4. Indicadores e Rituais de Refinamento (Backlog Refinement Schedule)

Para garantir que o fluxo de entrega permaneça previsível e as histórias sempre atendam ao *Definition of Ready (DoR)* antes de entrarem nas Sprints, adota-se o seguinte cronograma contínuo:

| Ritual | Frequência | Participantes | Objetivo Principal |
| :--- | :--- | :--- | :--- |
| **Refinamento Técnico (Backlog Grooming)** | Semanal (Quartas, 17h) | PO, Scrum Master, Tech Lead | Esclarecer arquitetura, quebrar épicos em histórias e validar dependências de APIs. |
| **Sessão de Planning Poker** | Quinzenal (Pré-Sprint Planning) | PO e Time de Desenvolvimento | Atribuir pontuação Fibonacci (Story Points) com base no consenso da equipe. |
| **Revisão de Release & Burn-up** | Mensal (Fim de cada Ciclo) | PO, Scrum Master, Stakeholders | Avaliar a curva de progresso real contra a linha de escopo total da Release. |
| **Atualização do Story Map** | Quinzenal | Product Owner | Reorganizar histórias entre as raias conforme feedbacks coletados na Sprint Review. |
