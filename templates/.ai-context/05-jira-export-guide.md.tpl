# Guia de Exportação e Importação para o Jira ($PROJECT_NAME)

## Objetivo
Gerar arquivos CSV compatíveis com o assistente de importação nativa do Jira para o projeto **$PROJECT_NAME** (`$PROJECT_CODE`).

## Mapeamento de Colunas Padrão para o CSV
Sempre que o usuário solicitar um CSV para o Jira, utilize as seguintes colunas no cabeçalho:
1. `Issue Type` (Valores aceitos: `Epic`, `Story`, `Task`)
2. `Summary` (Título curto e objetivo da estória)
3. `Description` (Descrição detalhada utilizando o padrão *Como/Quero/Para* e critérios *Given/When/Then*)
4. `Priority` (Valores: `Highest`, `High`, `Medium`, `Low`)
5. `Labels` (Tags para filtragem, ex: `mvp`, `backend`, `$ARTIFACT_ID`)

## Exemplo de Formato CSV Esperado
Issue Type,Summary,Description,Priority,Labels
Epic,Gestão de $MAIN_ENTITY,Épico responsável pelo ciclo completo de $MAIN_ENTITY.,High,epico
Story,Cadastro de $MAIN_ENTITY,"Como usuário de $PROJECT_NAME, eu quero gerenciar $MAIN_ENTITY...",High,mvp,backend
