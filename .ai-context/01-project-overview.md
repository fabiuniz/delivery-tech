# $PROJECT_NAME - Visão Geral do Projeto

## Descrição
Plataforma inteligente de delivery de alimentos e refeições focada em conectar clientes, estabelecimentos locais e entregadores autônomos com transparência, segurança e agilidade.

## Stack Tecnológica
- **Backend:** Java 17+ / Spring Boot (Maven, padrão MVC/DAO, API REST)
- **Banco de Dados:** MySQL (produção/staging) e H2 (testes locais)
- **Automação & Templates:** `MakeProject.sh` + `projeto.cfg` + `templates/` (renderização UTF-8 BOM para `.md` e UTF-8 puro para código Java/XML)
- **Versionamento:** Git + GitHub
- **Metodologia & Ferramentas:** Scrum, Kanban, SAFe, DevOps (CI/CD), **Jira**, **Confluence**, **Miro** e **AVA (Fundação FAT)**

## Estrutura de Entrega e Documentação
- **`templates/`**: Fonte oficial dos templates `.tpl` (cada `.md.tpl` possui um comentário oculto `<!-- [Onde Publicar]: ... -->` indicando o destino no Confluence, Jira, Miro, Git ou AVA).
- **`delivery-tech-complete/`**: Projeto renderizado automaticamente pelo `MakeProject.sh` (com proteção contra sobrescrita):
  - `01-Iniciacao/` (TAP)
  - `02-Planejamento/` (`Governanca/`, `Escopo/`, `Arquitetura-Tecnica/`, `Backlog-Sprints/`, `Acompanhamento/`, `Riscos/`, `Stakeholders/`)
  - `03-Execucao/` (Código-fonte Spring Boot)

## Objetivos do Projeto
- Entregar um MVP funcional validado com stakeholders até `17/12/2026` (`$END_DATE`).
- Manter rastreabilidade completa entre código, gestão ágil (Jira/Confluence/Miro) e entregas acadêmicas (AVA).
