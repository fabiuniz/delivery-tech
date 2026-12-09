<!-- [Seq: 15] DevOps e Integração Contínua em Projetos Ágeis — Prática 09 -->
<!-- [Onde Publicar]: GitHub / GitLab (Pipeline CI/CD e README) | Confluence (Espaço: ${PROJECT_NAME} > 03. Execução > DevOps e CI/CD) | AVA (Entrega da atividade prática 09) -->
# DevOps e Integração Contínua (CI/CD) — ${PROJECT_NAME}

**Código:** ${PROJECT_CODE}  
**Gerente de Projeto:** ${PROJECT_MANAGER}  
**Artefato:** `${ARTIFACT_ID}` (`${PACKAGE_BASE}`)  

## 1. Pipeline de Integração Contínua (CI)
1. **Build:** Compilação Maven (`pom.xml`).
2. **Testes Automatizados:** Execução de testes unitários e de integração.
3. **Análise Estática:** Verificação de qualidade e segurança.

## 2. Entrega Contínua (CD)
- Script de inicialização e deploy: `up.sh`
- Porta padrão da aplicação: `${SERVER_PORT}`
- Endpoint principal: `/api/${ENDPOINT_NAME}`
