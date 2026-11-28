<!-- [Onde Publicar]: Jira (Backlog do Projeto: Espelho alternativo/versão B para importação de Stories) | Confluence (Espaço: $PROJECT_NAME > 03. Backlog e Sprints > Product Backlog - Versão B) -->
📦 Product Backlog & User Stories — DeliveryTech
Projeto: DeliveryTech

Metodologia: Scrum & Product Management Ágil

👤 1. Definição de Personas (User Roles)
👤 Cliente Final: Pessoa que busca restaurantes, monta pedidos, paga e acompanha a entrega pelo app.

🏢 Restaurante: Estabelecimento parceiro que gerencia cardápios, aceita pedidos e atualiza status de preparo.

🛵 Entregador: Profissional que recebe rotas, visualiza pedidos prontos e atualiza o status de entrega.

👨‍💼 Administrador: Gestor da plataforma que monitora métricas, cadastra restaurantes e gerencia usuários.

📋 2. Product Backlog Completo (User Stories por Epic)
🔴 EPIC 1: Gestão de Usuários (MVP / Must Have)
US-01: Cadastro de Cliente

User Story: "Como cliente final, eu quero criar uma conta com e-mail e senha para acessar a plataforma e salvar meus dados de entrega."

MoSCoW: Must Have | Story Points: 3 | Priority: High

Acceptance Criteria (Given/When/Then):

Given que estou na tela de cadastro,

When preencho e-mail válido, senha forte e clico em "Cadastrar",

Then o sistema cria a conta com sucesso e me redireciona para a tela inicial logado.

US-02: Login e Logout

User Story: "Como usuário, eu quero fazer login e logout na minha conta para garantir a segurança dos meus dados e histórico."

MoSCoW: Must Have | Story Points: 2 | Priority: High

US-03: Perfil do Usuário

User Story: "Como cliente, eu quero atualizar meus dados pessoais e endereços para manter minhas informações de entrega corretas."

MoSCoW: Should Have | Story Points: 2 | Priority: Medium

US-04: Recuperação de Senha

User Story: "Como usuário, eu quero recuperar minha senha via e-mail caso eu esqueça meus dados de acesso."

MoSCoW: Should Have | Story Points: 3 | Priority: Medium

🏪 EPIC 2: Gestão de Restaurantes (MVP / Must Have)
US-05: Cadastro de Restaurante

User Story: "Como administrador, eu quero cadastrar novos restaurantes parceiros para ampliar as opções no catálogo."

MoSCoW: Must Have | Story Points: 3 | Priority: High

US-06: Catálogo de Produtos e Cardápio

User Story: "Como restaurante, eu quero gerenciar meu cardápio (adicionar, editar ou remover pratos e preços) para que os clientes vejam os itens atualizados."

MoSCoW: Must Have | Story Points: 5 | Priority: High

US-07: Status de Funcionamento

User Story: "Como restaurante, eu quero alterar meu status para 'Aberto' ou 'Fechado' para evitar pedidos fora do horário de atendimento."

MoSCoW: Should Have | Story Points: 2 | Priority: Medium

🛒 EPIC 3: Sistema de Pedidos (MVP / Must Have)
US-08: Busca de Restaurantes

User Story: "Como cliente, eu quero buscar restaurantes por localização para encontrar opções de comida próximas ao meu endereço."

MoSCoW: Must Have | Story Points: 5 | Priority: High

Acceptance Criteria (Given/When/Then):

Given que estou na tela de busca,

When digito um CEP válido (ex: 01310-100),

Then o sistema deve listar os restaurantes num raio de 5km ordenados por proximidade.

US-09: Seleção de Produtos e Visualização de Cardápio

User Story: "Como cliente, eu quero visualizar os pratos de um restaurante e suas descrições para escolher o que desejo consumir."

MoSCoW: Must Have | Story Points: 3 | Priority: High

US-10: Carrinho de Compras

User Story: "Como cliente, eu quero adicionar e remover itens do carrinho de compras para revisar meu pedido antes de pagar."

MoSCoW: Must Have | Story Points: 3 | Priority: High

US-11: Finalização de Pedido

User Story: "Como cliente, eu quero finalizar o pedido selecionando o endereço de entrega para enviá-lo ao restaurante."

MoSCoW: Must Have | Story Points: 5 | Priority: High

💳 EPIC 4: Pagamentos (MVP / Must Have)
US-12: Integração PIX

User Story: "Como cliente, eu quero pagar meu pedido via PIX para ter uma aprovação rápida e sem taxas extras."

MoSCoW: Must Have | Story Points: 5 | Priority: High

US-13: Cartão de Crédito/Débito

User Story: "Como cliente, eu quero salvar e pagar com cartão de crédito/débito para ter mais comodidade nas compras."

MoSCoW: Should Have | Story Points: 8 | Priority: Medium

US-14: Histórico de Pagamentos

User Story: "Como cliente, eu quero visualizar o histórico dos pagamentos realizados para controlar meus gastos na plataforma."

MoSCoW: Could Have | Story Points: 2 | Priority: Low

🚚 EPIC 5: Entrega e Avaliação (Growth / Should Have)
US-15: Tracking de Pedido

User Story: "Como cliente, eu quero acompanhar o status do meu pedido em tempo real (preparando, a caminho, entregue)."

MoSCoW: Should Have | Story Points: 8 | Priority: Medium

US-16: Notificações de Status

User Story: "Como cliente, eu quero receber notificações push sobre a mudança de status do meu pedido."

MoSCoW: Should Have | Story Points: 5 | Priority: Medium

US-17: Avaliação da Entrega

User Story: "Como cliente, eu quero avaliar o restaurante e o entregador com notas e comentários após receber o pedido."

MoSCoW: Could Have | Story Points: 3 | Priority: Low

🗺️ 3. Story Mapping e Releases (Divisão Estratégica)
Release 1 — MVP Core (Sprints 1 a 4):

Foco: O ciclo básico de funcionamento (Cadastro, Busca básica, Catálogo, Carrinho, Pedido e PIX).

Stories Principais: US-01, US-02, US-05, US-06, US-08, US-09, US-10, US-11, US-12.

Release 2 — Growth Features (Sprints 5 a 8):

Foco: Melhoria de experiência, pagamentos diversificados e rastreio.

Stories Principais: US-03, US-04, US-07, US-13, US-15, US-16.

Release 3 — Premium Features (Sprints 9 a 12):

Foco: Fidelização, avaliações e histórico avançado.

Stories Principais: US-14, US-17.