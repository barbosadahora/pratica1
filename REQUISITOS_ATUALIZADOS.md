# Documentação do Sistema - Quick Finnance (QFin) - v 2.0 (Atualizada)

**Alunos:** Wanessa Luna e Diego Barbosa
**Autor da Revisão:** Manus AI
**Data da Revisão:** 08 de Novembro de 2025

---

## 1. Introdução

Este documento apresenta os requisitos **atualizados** para o Sistema de Gestão Financeira Pessoal Quick Finnance (QFin). O objetivo é incorporar as novas funcionalidades desenvolvidas, que expandem significativamente a capacidade de análise e gestão do sistema.

### 1.1 Objetivo Geral do Documento

Este documento detalha os requisitos funcionais e não funcionais do sistema, incluindo as novas funcionalidades implementadas após a fase inicial de desenvolvimento.

### 1.2 Propósito do Sistema (Escopo)

a) **Identificar o sistema por um nome e sigla:** QFin – Quick Finnance.
b) O Sistema QFin visa gerenciar e controlar as finanças pessoais, permitindo que os usuários insiram, **editem**, e **visualizem** suas despesas, ganhos, e informações sobre financiamentos e metas, proporcionando uma visão clara e **analítica** de sua situação financeira.

---

## 3. Características do Sistema

### 3.1. Requisitos Funcionais (RF) - **Atualizados**

Os requisitos funcionais foram expandidos para incluir as funcionalidades de edição, visualização de dados e novas opções de relatórios.

#### 3.1.1. Módulo de Transações (RF-T)

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| RF-T.1 | O sistema deve permitir o registro de novas transações (Receita/Despesa). | Implementado |
| **RF-T.2** | **O sistema deve permitir a edição de transações existentes.** | **Implementado** |
| RF-T.3 | O sistema deve permitir a exclusão de transações. | Implementado |
| RF-T.4 | O sistema deve listar todas as transações do usuário. | Implementado |

#### 3.1.2. Módulo de Financiamentos (RF-F)

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| RF-F.1 | O sistema deve permitir o registro de novos financiamentos. | Implementado |
| **RF-F.2** | **O sistema deve permitir a edição de financiamentos existentes.** | **Implementado** |
| RF-F.3 | O sistema deve permitir a exclusão de financiamentos. | Implementado |
| RF-F.4 | O sistema deve listar todos os financiamentos do usuário. | Implementado |

#### 3.1.3. Módulo de Metas Financeiras (RF-M)

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| RF-M.1 | O sistema deve permitir o registro de novas metas financeiras. | Implementado |
| RF-M.2 | O sistema deve permitir a edição de metas existentes. | Implementado |
| RF-M.3 | O sistema deve permitir a exclusão de metas. | Implementado |
| RF-M.4 | O sistema deve listar todas as metas do usuário. | Implementado |
| **RF-M.5** | **O sistema deve apresentar o progresso das metas em um layout padronizado e visualmente aprimorado.** | **Implementado** |

#### 3.1.4. Módulo Dashboard (RF-D)

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| RF-D.1 | O Dashboard deve exibir o saldo atual do usuário. | Implementado |
| RF-D.2 | O Dashboard deve exibir um resumo das últimas transações. | Implementado |
| **RF-D.3** | **O Dashboard deve exibir um Gráfico de Linha para a Evolução do Saldo Acumulado.** | **Implementado** |
| **RF-D.4** | **O Dashboard deve exibir um Gráfico de Pizza para a Composição das Receitas por Categoria.** | **Implementado** |
| RF-D.5 | O Dashboard deve exibir um Gráfico de Barras para Receitas vs. Despesas. | Implementado |

#### 3.1.5. Módulo de Relatórios (RF-R) - **Expandido**

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| RF-R.1 | O sistema deve permitir a geração de relatórios filtrados por período. | Implementado |
| RF-R.2 | O sistema deve gerar Relatório de Transações em formato PDF. | Implementado |
| **RF-R.3** | **O sistema deve gerar Relatório de Transações em formato Excel (XLSX).** | **Implementado** |
| **RF-R.4** | **O sistema deve gerar Relatório de Financiamentos em formato PDF.** | **Implementado** |
| **RF-R.5** | **O sistema deve gerar Relatório de Metas em formato PDF.** | **Implementado** |
| **RF-R.6** | **O sistema deve gerar um Resumo Financeiro em formato PDF.** | **Implementado** |
| **RF-R.7** | **O sistema deve permitir o download de um Backup completo dos dados do usuário em formato JSON.** | **Implementado** |

#### 3.1.6. Módulo de Ajuda e Suporte (RF-A) - **Novo**

| ID | Requisito Funcional | Status |
| :--- | :--- | :--- |
| **RF-A.1** | **O sistema deve fornecer um Manual do Usuário interativo e navegável.** | **Implementado** |
| **RF-A.2** | **O Manual do Usuário deve permitir que o usuário marque seções como "Lidas" para acompanhar o progresso.** | **Implementado** |
| **RF-A.3** | **O Manual do Usuário deve permitir a exportação do conteúdo para Markdown.** | **Implementado** |

---

## 5. Casos de Uso - **Atualizados**

Os casos de uso foram atualizados para refletir as novas funcionalidades de edição e relatórios.

### 5.4 Módulo de Transações

| ID | Caso de Uso | Descrição |
| :--- | :--- | :--- |
| CU-T.1 | Registrar Transação | O usuário registra uma nova receita ou despesa. |
| **CU-T.2** | **Editar Transação** | **O usuário modifica os detalhes de uma transação existente (valor, categoria, descrição, data).** |
| CU-T.3 | Excluir Transação | O usuário remove uma transação do sistema. |

### 5.5 Módulo de Financiamentos

| ID | Caso de Uso | Descrição |
| :--- | :--- | :--- |
| CU-F.1 | Registrar Financiamento | O usuário registra um novo financiamento. |
| **CU-F.2** | **Editar Financiamento** | **O usuário modifica os detalhes de um financiamento existente.** |
| CU-F.3 | Excluir Financiamento | O usuário remove um financiamento do sistema. |

### 5.7 Módulo de Relatórios

| ID | Caso de Uso | Descrição |
| :--- | :--- | :--- |
| CU-R.1 | Gerar Relatório de Transações | O usuário gera um relatório de transações filtrado por período. |
| **CU-R.2** | **Exportar Relatório (PDF/Excel)** | **O usuário seleciona o formato (PDF ou Excel) para exportar o relatório de transações.** |
| **CU-R.3** | **Gerar Relatório de Financiamentos** | **O usuário gera um relatório de financiamentos filtrado por período.** |
| **CU-R.4** | **Gerar Relatório de Metas** | **O usuário gera um relatório de metas filtrado por período.** |
| **CU-R.5** | **Gerar Resumo Financeiro** | **O usuário gera um resumo financeiro consolidado em PDF.** |
| **CU-R.6** | **Realizar Backup de Dados** | **O usuário baixa um arquivo JSON contendo todos os seus dados (Transações, Financiamentos, Metas).** |

### 5.8 Módulo Dashboard

| ID | Caso de Uso | Descrição |
| :--- | :--- | :--- |
| CU-D.1 | Visualizar Saldo | O usuário visualiza o saldo atual. |
| CU-D.2 | Visualizar Resumo Gráfico | O usuário visualiza os gráficos de Receitas vs. Despesas, **Evolução do Saldo Acumulado** e **Composição das Receitas**. |
| CU-D.3 | Visualizar Últimas Transações | O usuário visualiza as transações mais recentes. |

---

## 10. Requisitos Não Funcionais (RNF) - **Atualizados**

### 10.1. Requisitos de Usabilidade (RUSA)

| ID | Requisito de Usabilidade | Status |
| :--- | :--- | :--- |
| RUSA.1 | O sistema deve ser intuitivo e fácil de usar. | Mantido |
| **RUSA.2** | **O sistema deve ter um Manual do Usuário interativo e de fácil acesso para guiar o usuário.** | **Implementado** |
| **RUSA.3** | **O layout da página de Metas deve ser padronizado com as demais páginas para garantir a consistência visual.** | **Implementado** |

---

## 11. Conclusão

O projeto Quick Finnance evoluiu significativamente, incorporando funcionalidades avançadas de análise e gestão. A implementação de recursos como **edição completa**, **gráficos detalhados**, **exportação Excel**, **backup de dados** e **manual interativo** eleva o sistema a um patamar de maior robustez e usabilidade, atendendo a um escopo expandido de gestão financeira pessoal.

---

## Referências

[1] Documentação Original do Projeto Quick Finnance (QFin).
[2] Requisitos de Desenvolvimento Adicionais (Edição, Gráficos, Relatórios, Backup, Ajuda).
