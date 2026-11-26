<!-- [Seq: 06] Catálogo Detalhado de User Stories & Critérios de Aceite -->
<!-- [Onde Publicar]: Jira (Descrição e Critérios de Aceitação dentro de cada Issue/User Story US001–US011) | Confluence (Espaço: DeliveryTech > 03. Backlog e Sprints > Catálogo de User Stories) | AVA (Encontro 06 - Prática 02) -->
# Catálogo Detalhado de User Stories & Critérios de Aceite — $PROJECT_NAME

**Projeto:** $PROJECT_NAME ($PROJECT_CODE)  
**Curso:** $COURSE_NAME  
**Líder / Gerente de Projetos:** $PROJECT_MANAGER  
**Segmento de Negócio:** $BUSINESS_SEGMENT  
**Público-Alvo:** $TARGET_AUDIENCE  
**Proposta de Valor:** $VALUE_PROPOSITION  
**Metodologia:** Scrum Framework & Product Management Ágil (INVEST + BDD)

---

## 1. Personas e Perfis de Usuários (User Roles)

Para assegurar que o desenvolvimento seja centrado no usuário final, foram mapeadas quatro personas essenciais:

| Persona | Perfil / Papel | Necessidade Principal | Dores / Frustrações |
| :--- | :--- | :--- | :--- |
| **👤 Cliente Final** *(Ex: Lucas, 28 anos, Analista)* | Consumidor que busca refeições rápidas e práticas pelo celular. | Agilidade na busca por proximidade, cardápio claro e pagamento instantâneo via PIX. | Falta de estimativa precisa de entrega, cardápio confuso e cobranças indevidas. |
| **🏢 Restaurante Parceiro** *(Ex: Maria, 45 anos, Dona de Pizzaria)* | Estabelecimento gastronômico local parceiro da plataforma. | Facilidade para atualizar pratos, preços, pausar operação e receber notificações de novos pedidos. | Taxas abusivas de marketplaces, atraso no repasse e perda de pedidos por instabilidade. |
| **🛵 Entregador Parceiro** *(Ex: Marcos, 24 anos, Autônomo)* | Profissional de entrega responsável pela última milha (*last mile*). | Visualização clara de rota, endereço verificado e confirmação simplificada de entrega. | Endereço com CEP incorreto, espera excessiva no balcão e rotas ineficientes. |
| **👨‍💼 Administrador do Sistema** *(Ex: Juliana, 34 anos, Ops Manager)* | Gestor operacional da plataforma DeliveryTech. | Painel centralizado para credenciar restaurantes, auditar transações e métricas do sistema. | Falta de visibilidade de erros da API, cancelamentos recorrentes e dados dispersos. |

---

## 2. Princípios de Qualidade INVEST Aplicados

Todas as histórias catalogadas neste documento foram validadas pelo acrônimo **INVEST**:
* **I (Independent):** Desenvolvidas com mínimo acoplamento mútuo.
* **N (Negotiable):** O escopo do detalhe técnico é negociável entre PO e time de engenharia.
* **V (Valuable):** Cada entrega gera valor perceptível para os clientes ou negócio.
* **E (Estimable):** Dimensões conhecidas e pontuadas pelo Planning Poker.
* **S (Small):** Dimensionadas para caber dentro de uma única Sprint (1 a 2 semanas).
* **T (Testable):** Acompanhadas de critérios de aceite objetivos e testáveis.

---

## 3. Catálogo Completo de User Stories (25 Histórias por Epic)

### 🔴 EPIC 01: Gestão de Usuários e Acesso
* **US001 — Cadastro de Cliente Final:**  
  * *Como* cliente final, *eu quero* cadastrar minha conta informando e-mail, nome e senha *para* acessar a plataforma e salvar meus dados de entrega.  
  * **MoSCoW:** Must Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 1
* **US002 — Autenticação de Usuário (Login / Logout):**  
  * *Como* usuário cadastrado, *eu quero* realizar login com e-mail/senha e logout seguro *para* proteger meus dados e histórico de pedidos.  
  * **MoSCoW:** Must Have | **Story Points:** 3 | **Prioridade:** Alta | **Sprint:** 1
* **US003 — Gestão de Perfil e Múltiplos Endereços:**  
  * *Como* cliente, *eu quero* cadastrar e editar múltiplos endereços de entrega (casa, trabalho) *para* agilizar meus pedidos futuros.  
  * **MoSCoW:** Should Have | **Story Points:** 3 | **Prioridade:** Média | **Sprint:** 2
* **US004 — Recuperação de Senha Segura:**  
  * *Como* usuário, *eu quero* redefinir minha senha através de token enviado ao meu e-mail *para* recuperar o acesso em caso de esquecimento.  
  * **MoSCoW:** Should Have | **Story Points:** 3 | **Prioridade:** Média | **Sprint:** 2
* **US005 — Exclusão de Conta e Adequação à LGPD:**  
  * *Como* usuário, *eu quero* solicitar a anonimização ou exclusão dos meus dados cadastrais *para* exercer meus direitos sob a LGPD.  
  * **MoSCoW:** Could Have | **Story Points:** 5 | **Prioridade:** Baixa | **Sprint:** 4

---

### 🏪 EPIC 02: Gestão de Restaurantes e Cardápio
* **US006 — Credenciamento de Restaurante:**  
  * *Como* administrador, *eu quero* cadastrar estabelecimentos com CNPJ, endereço e dados de contato *para* disponibilizá-los na plataforma.  
  * **MoSCoW:** Must Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 1
* **US007 — Catálogo de Produtos e Pratos:**  
  * *Como* restaurante, *eu quero* cadastrar categorias, itens, fotos e preços *para* exibir meu cardápio aos clientes.  
  * **MoSCoW:** Must Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 2
* **US008 — Gestão de Disponibilidade (Pausa Operacional):**  
  * *Como* restaurante, *eu quero* alterar o status do estabelecimento para "Aberto", "Fechado" ou "Pausado" *para* não receber pedidos quando a cozinha estiver lotada.  
  * **MoSCoW:** Must Have | **Story Points:** 2 | **Prioridade:** Alta | **Sprint:** 2
* **US009 — Gestão de Ingredientes e Adicionais:**  
  * *Como* restaurante, *eu quero* configurar opções de acompanhamentos e adicionais pagos *para* aumentar o tíquete médio das refeições.  
  * **MoSCoW:** Should Have | **Story Points:** 5 | **Prioridade:** Média | **Sprint:** 3
* **US010 — Painel Operacional de Pedidos da Cozinha (KDS):**  
  * *Como* restaurante, *eu quero* receber alertas sonoros e visuais a cada novo pedido *para* iniciar o preparo imediatamente.  
  * **MoSCoW:** Should Have | **Story Points:** 5 | **Prioridade:** Média | **Sprint:** 3

---

### 🛒 EPIC 03: Busca, Seleção e Carrinho de Compras
* **US011 — Busca Georreferenciada por CEP:**  
  * *Como* cliente, *eu quero* informar meu CEP *para* visualizar apenas os restaurantes que realizam entregas na minha região (raio de 5 km).  
  * **MoSCoW:** Must Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 1
* **US012 — Filtros de Busca por Categoria e Preço:**  
  * *Como* cliente, *eu quero* filtrar restaurantes por tipo culinário (Ex: Pizza, Hambúrguer, Saudável) e faixa de preço *para* encontrar refeições do meu interesse.  
  * **MoSCoW:** Should Have | **Story Points:** 3 | **Prioridade:** Média | **Sprint:** 2
* **US013 — Carrinho de Compras Dinâmico:**  
  * *Como* cliente, *eu quero* adicionar pratos, alterar quantidades e inserir observações *para* revisar o pedido antes do pagamento.  
  * **MoSCoW:** Must Have | **Story Points:** 3 | **Prioridade:** Alta | **Sprint:** 1
* **US014 — Validação de Pedido Monorestaurante:**  
  * *Como* sistema, *eu quero* alertar o cliente quando ele tentar adicionar itens de restaurantes distintos *para* evitar conflito logístico de entrega.  
  * **MoSCoW:** Must Have | **Story Points:** 2 | **Prioridade:** Alta | **Sprint:** 1
* **US015 — Cupom de Desconto Promocional:**  
  * *Como* cliente, *eu quero* aplicar cupons de desconto válidos *para* obter redução no valor final do pedido.  
  * **MoSCoW:** Could Have | **Story Points:** 3 | **Prioridade:** Baixa | **Sprint:** 3

---

### 💳 EPIC 04: Checkout, Pagamentos e Transações
* **US016 — Checkout e Pagamento Instantâneo via PIX:**  
  * *Como* cliente, *eu quero* pagar meu pedido gerando um QR Code / Chave Copia-e-Cola PIX *para* confirmação em tempo real sem cartão.  
  * **MoSCoW:** Must Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 2
* **US017 — Pagamento com Cartão de Crédito/Débito:**  
  * *Como* cliente, *eu quero* inserir dados de cartão de forma criptografada *para* pagar pedidos com aprovação via gateway seguro.  
  * **MoSCoW:** Should Have | **Story Points:** 8 | **Prioridade:** Média | **Sprint:** 3
* **US018 — Histórico de Pedidos e Comprovantes:**  
  * *Como* cliente, *eu quero* consultar meu histórico de compras passadas com comprovante detalhado *para* conferência financeira.  
  * **MoSCoW:** Should Have | **Story Points:** 2 | **Prioridade:** Média | **Sprint:** 2
* **US019 — Conciliação Financeira de Repasses:**  
  * *Como* administrador, *eu quero* extrair relatório de comissões e repasses aos restaurantes *para* fechamento contábil quinzenal.  
  * **MoSCoW:** Should Have | **Story Points:** 5 | **Prioridade:** Média | **Sprint:** 4
* **US020 — Estorno Automático em Cancelamentos:**  
  * *Como* cliente, *eu quero* receber o estorno imediato caso o restaurante recuse meu pedido *para* manter a confiança no serviço.  
  * **MoSCoW:** Could Have | **Story Points:** 5 | **Prioridade:** Baixa | **Sprint:** 4

---

### 🚚 EPIC 05: Logística de Entrega, Tracking e Avaliações
* **US021 — Tracking de Pedido em Tempo Real:**  
  * *Como* cliente, *eu quero* visualizar os status do meu pedido (*Recebido $\to$ Preparando $\to$ Saiu para Entrega $\to$ Entregue*) *para* acompanhar o tempo de espera.  
  * **MoSCoW:** Should Have | **Story Points:** 5 | **Prioridade:** Alta | **Sprint:** 2
* **US022 — Notificações Push / E-mail de Status:**  
  * *Como* cliente, *eu quero* receber notificações a cada mudança de status do meu pedido *para* me programar para o recebimento.  
  * **MoSCoW:** Should Have | **Story Points:** 3 | **Prioridade:** Média | **Sprint:** 3
* **US023 — Despacho e Associação de Entregadores:**  
  * *Como* restaurante, *eu quero* associar um entregador ao pedido pronto *para* registrar o início do transporte.  
  * **MoSCoW:** Should Have | **Story Points:** 3 | **Prioridade:** Média | **Sprint:** 3
* **US024 — Avaliação de Pedido e Restaurante (NPS):**  
  * *Como* cliente, *eu quero* atribuir nota (1 a 5 estrelas) e comentário após a entrega *para* dar feedback sobre a qualidade da comida e do serviço.  
  * **MoSCoW:** Could Have | **Story Points:** 2 | **Prioridade:** Baixa | **Sprint:** 3
* **US025 — Recomendações Baseadas em IA e Pedidos Anteriores:**  
  * *Como* cliente recorrente, *eu quero* receber sugestões personalizadas de pratos *para* decidir meu almoço mais rapidamente.  
  * **MoSCoW:** Won't Have (Release 3) | **Story Points:** 13 | **Prioridade:** Baixa | **Sprint:** Futura

---

## 4. Critérios de Aceite Detalhados (BDD — Given / When / Then) para as 10 Histórias Principais

### 📋 US001: Cadastro de Cliente
```gherkin
Cenário 1: Cadastro com dados válidos e senha forte
  Given que o usuário está na tela de cadastro da DeliveryTech
  When preenche nome "Lucas Silva", e-mail "lucas@email.com" e senha com 8 dígitos e caracteres especiais
  And clica no botão "Criar Conta"
  Then o sistema persiste o novo usuário com senha criptografada via BCrypt
  And autentica a sessão gerando um JWT Token válido
  And redireciona o usuário para a tela inicial logado com mensagem de boas-vindas.

Cenário 2: Tentativa de cadastro com e-mail já existente
  Given que já existe um usuário com e-mail "lucas@email.com" registrado
  When um novo cliente tenta se cadastrar utilizando "lucas@email.com"
  Then o sistema impede o salvamento
  And exibe a mensagem de validação: "Este e-mail já está em uso na plataforma".
```

### 📋 US002: Login e Logout
```gherkin
Cenário 1: Login com credenciais válidas
  Given que o usuário possui conta ativa no sistema
  When insere seu e-mail e senha cadastrados
  And clica em "Entrar"
  Then o sistema valida as credenciais
  And retorna o token JWT com validade de 24 horas
  And concede acesso às rotas autenticadas da aplicação.

Cenário 2: Credenciais inválidas
  Given que o usuário informa senha incorreta
  When clica em "Entrar"
  Then o sistema retorna HTTP 401 Unauthorized
  And apresenta a mensagem: "E-mail ou senha incorretos".
```

### 📋 US006: Credenciamento de Restaurante
```gherkin
Cenário 1: Cadastro de restaurante com CNPJ regular
  Given que o administrador do sistema acessa o painel de parceiros
  When informa Razão Social, Nome Fantasia, CNPJ válido e endereço completo com CEP
  Then o sistema valida a unicidade do CNPJ
  And grava o estabelecimento com status inicial "Inativo" aguardando configuração de cardápio.
```

### 📋 US007: Catálogo de Produtos e Cardápio
```gherkin
Cenário 1: Inclusão de novo prato no cardápio
  Given que o restaurante está logado no portal do estabelecimento
  When cria um item com título "Pizza Calabresa", descrição, preço R$ 45,00 e categoria "Pizzas"
  Then o prato é vinculado ao catálogo do restaurante
  And fica disponível para visualização imediata pelos clientes na listagem do restaurante.
```

### 📋 US008: Gestão de Status de Funcionamento
```gherkin
Cenário 1: Restaurante pausa o atendimento
  Given que o restaurante está com status "Aberto"
  When o operador clica no botão "Pausar Operação"
  Then o status no banco é atualizado para "Pausado"
  And o restaurante aparece com aviso "Temporariamente Indisponível" para novos pedidos no app.
```

### 📋 US011: Busca Georreferenciada por CEP
```gherkin
Cenário 1: Busca por CEP com estabelecimentos atendidos
  Given que o cliente digita o CEP "01310-100" na tela de busca
  When aciona a consulta
  Then a API valida o CEP via serviço ViaCEP/Fallback
  And calcula a distância geográfica dos estabelecimentos
  And lista apenas os restaurantes ativos localizados em um raio de até 5 km ordenados por proximidade.

Cenário 2: Busca por CEP sem restaurantes parceiros no raio
  Given que o cliente informa um CEP de região não coberta
  When aciona a consulta
  Then o sistema retorna lista vazia
  And apresenta a mensagem amigável: "Nenhum restaurante encontrado para a sua região no momento. Estamos expandindo em breve!".
```

### 📋 US013: Carrinho de Compras
```gherkin
Cenário 1: Adicionar itens e totalizar valores
  Given que o cliente selecionou o restaurante "Cantina Italiana"
  When adiciona 1x "Lasanha Bolonhesa" (R$ 38,00) e 1x "Refrigerante 350ml" (R$ 6,00)
  Then o carrinho totaliza os itens em R$ 44,00
  And adiciona a taxa de entrega calculada de R$ 5,00, totalizando R$ 49,00.
```

### 📋 US014: Validação de Pedido Monorestaurante
```gherkin
Cenário 1: Tentativa de misturar restaurantes no mesmo pedido
  Given que o carrinho já contém itens do "Restaurante A"
  When o cliente tenta adicionar um prato do "Restaurante B"
  Then o sistema abre um modal de confirmação: "Você já possui itens de outro restaurante. Deseja limpar o carrinho atual para iniciar um novo pedido?".
```

### 📋 US016: Checkout e Pagamento Instantâneo via PIX
```gherkin
Cenário 1: Geração de QR Code PIX
  Given que o cliente finalizou o pedido com total de R$ 49,00
  When seleciona o método "PIX" e clica em "Concluir Pedido"
  Then o sistema cria o registro do pedido com status "Aguardando Pagamento"
  And gera o payload EMV PIX (QR Code e código Copia e Cola) com expiração de 15 minutos
  And inicia a escuta do webhook de confirmação bancária.
```

### 📋 US021: Tracking de Pedido em Tempo Real
```gherkin
Cenário 1: Atualização de status pelo estabelecimento
  Given que o pedido #1042 está com status "Confirmado"
  When o restaurante avança o status para "Em Preparo"
  Then a linha do tempo do cliente atualiza instantaneamente
  And a previsão de entrega é recalculada.
```

---

## 5. Matrizes de Governança: DoR e DoD

### Definition of Ready (DoR) — Condição para entrar na Sprint
Uma User Story só entra no Sprint Planning se cumprir 100% dos critérios:
* [x] Escrita no formato padrão (*Como... Eu quero... Para...*);
* [x] Critérios de Aceite no formato BDD (*Given/When/Then*) especificados;
* [x] Dependências de arquitetura e APIs externas mapeadas e sem bloqueios;
* [x] Estimativa em Story Points aceita em consenso no Planning Poker;
* [x] Valor de negócio e prioridade MoSCoW acordados com o Product Owner;
* [x] Testabilidade garantida pelo time de Qualidade (QA).

### Definition of Done (DoD) — Condição para ser entregue
Uma User Story só é dada como concluída (*Done*) se cumprir:
* [x] Código desenvolvido e formatado conforme os padrões da arquitetura;
* [x] Testes unitários implementados com cobertura mínima de 80%;
* [x] Code Review aprovado por no mínimo um desenvolvedor sênior/par;
* [x] Pipeline de CI executado com sucesso (build e testes automatizados verdes);
* [x] Endpoints documentados na especificação OpenAPI / Swagger;
* [x] Validação funcional dos Critérios de Aceite realizada e aprovada pelo Product Owner.

---

## 6. Priorização: Matriz Valor vs. Esforço e MoSCoW

```
                  ALTO VALOR DE NEGÓCIO
                           ▲
                           │
       [QUICK WINS]        │      [MAJOR PROJECTS]
  • US002 - Login/Logout   │  • US001 - Cadastro Cliente
  • US008 - Status Rest.   │  • US011 - Busca CEP 5km
  • US014 - Regra 1-Rest.  │  • US016 - Pagamento PIX
  • US018 - Histórico      │  • US007 - Cardápio Completo
                           │  • US017 - Cartão Crédito
 ──────────────────────────┼──────────────────────────►
                           │                     ALTO ESFORÇO
       [FILL INS]          │     [THANKLESS TASKS]
  • US003 - Perfil End.    │  • US025 - Recomendações IA
  • US012 - Filtros Preço  │  • US020 - Estorno Automático
  • US024 - NPS/Avaliação  │
                           │
                  BAIXO VALOR DE NEGÓCIO
```

* **Prioridade 1 (Quick Wins):** Alto impacto com menor esforço técnico. Entram imediatamente na Sprint 1.
* **Prioridade 2 (Major Projects):** Pilares centrais do produto MVP. Desenvolvidos entre Sprint 1 e 2.
* **Prioridade 3 (Fill Ins):** Incrementos complementares para preencher capacidade residual.
* **Prioridade 4 (Thankless Tasks / Won't Have):** Alta complexidade e não críticos para o lançamento do MVP.
