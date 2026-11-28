# Guia de Exportação e Importação para o Jira (DeliveryTech)

## Objetivo
Instruir a IA a gerar estruturas de dados compatíveis com o assistente de importação via CSV nativo do Jira.

## Mapeamento de Colunas Padrão para o CSV
Sempre que o usuário solicitar um CSV para o Jira, utilize as seguintes colunas no cabeçalho:
1. `Issue Type` (Valores aceitos: `Epic`, `Story`, `Task`)
2. `Summary` (Título curto e objetivo da estória)
3. `Description` (Descrição detalhada utilizando o padrão de valor ou critérios de aceite)
4. `Priority` (Valores: `Highest`, `High`, `Medium`, `Low`)
5. `Labels` (Tags para filtragem, ex: `deliverytech`, `mvp`, `backend`)

## Exemplo de Formato CSV Esperado
Issue Type,Summary,Description,Priority,Labels
Epic,Gestão de Usuários,Épico responsável pelo cadastro e autenticação.,High,epico
Story,Cadastro de Cliente,Como um cliente, eu quero me cadastrar...,High,mvp,backend
