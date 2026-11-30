# GES-03 · Cronograma

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | GES-03 · Cronograma e marcos |
| Versão | 1.3 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 14/11/2026 |
| Tarefa Jira | JAG-55 |
| Padrão de referência | PMBOK (cronograma por marcos) e Scrum (sprints de duas semanas) |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Versão inicial com as sprints realizadas e o planejamento até a v1.0. |
| 1.1 | 14/11/2026 | Ricardo Guilhen | Sprint 7 realizada e Sprint 8 como a última até a v1.0; sem monografia nem banca, a entrega final é o projeto com o pitch (ADR-003). |
| 1.2 | 01/12/2026 | Ricardo Guilhen | Sprint 8 e Sprint 9 (mini sprint de 27/11 a 01/12) realizadas; marcos M4 a M7 concluídos e o pitch em 02/12. |
| 1.3 | 01/12/2026 | Ricardo Guilhen | Premissa do pitch com a data definida (02/12/2026), no lugar de *a confirmar*. |

## 1. Objetivo

Registrar as sprints já executadas, os marcos do projeto e a distribuição prevista dos pacotes da [EAP (GES-02)](GES-02-EAP.md) até a entrega da versão 1.0.

## 2. Escopo e premissas

- As sprints têm duas semanas e vão de quinta a quinta-feira ([GES-06](GES-06-processo-do-time.md)).
- O cronograma operacional (tarefas, responsáveis e status) vive no Jira, board *SCRUM board* do projeto JAG. Este documento registra apenas sprints, metas e marcos.
- Não há monografia nem defesa no formato de TCC: a entrega final do curso é o projeto e um pitch para os professores avaliadores ([ADR-003](../03-arquitetura/adr/ADR-003-padrao-de-documentacao.md)), em 02/12/2026 (M8).

## 3. Sprints realizadas

| Sprint | Período | Meta registrada no Jira | Principais entregas |
|---|---|---|---|
| SCRUM Sprint 1 | 06/08 a 20/08/2026 | — | Definição do tema e do escopo |
| SCRUM Sprint 2 | 20/08 a 04/09/2026 | — | Pesquisa de mercado, SWOT, Duplo Diamante, GUT, RACI; primeiro trabalho de Tecnologias Emergentes |
| SCRUM Sprint 3 | 04/09 a 18/09/2026 | Finalizar documentação e iniciar programação | Novos requisitos (RF33 a RF45), TAP revisado, novos casos de uso |
| SCRUM Sprint 4 | 18/09 a 02/10/2026 | Concluir diagramas e criar protótipos | Diagramas de casos de uso e classes iniciados |
| SCRUM Sprint 5 | 02/10 a 16/10/2026 | — | Especificação de casos de uso no modelo Bússola |
| SCRUM Sprint 6 | 16/10 a 30/10/2026 | Entregar artefatos de documentação, iniciar repositório e projeção das telas | Repositórios criados, diagrama de casos de uso refatorado, avaliação de custos de infraestrutura |
| SCRUM Sprint 7 | 29/10 a 12/11/2026 | — | Documentação padronizada no repositório, ADRs aceitas, entrega dos artefatos (02/11) e avaliação ao vivo (10/11), backlog da v1.0 detalhado no Jira |
| SCRUM Sprint 8 | 13/11 a 26/11/2026 | Concluir a v1.0 do Jaguara (app do tutor, web Enterprise e administração), testar, publicar em produção e preparar o pitch | v1.0 implementada (tutor, Enterprise, administração e site), testes automatizados na CI, produção e prévia no ar, manuais e documentação técnica |
| SCRUM Sprint 9 (mini sprint) | 27/11 a 01/12/2026 | Concluir o que ficou pendente da v1.0, corrigir os problemas achados nos testes e fechar o pitch | Teste em produção com pagamento real por Pix e reembolso, avisos no app, preços pela administração, backup diário, monitor de disponibilidade, nova página inicial e instalação no iPhone |

## 4. Marcos

| Marco | Data | Situação |
|---|---|---|
| M1 · Escopo e TAP aprovados | 08/09/2026 | Concluído |
| M2 · Entrega de artefatos à disciplina de gestão (SWOT, GUT, RACI, pesquisa de mercado) | 28/08/2026 | Concluído |
| M3 · Entrega de artefatos à Escola de TI (avaliação de artefatos) | 02/11/2026 (entrega) e 10/11/2026 (avaliação ao vivo) | Concluído |
| M4 · Ambiente de desenvolvimento e CI/CD prontos | 12/11/2026 | Concluído na Sprint 8 |
| M5 · MVP do tutor (cadastro, pet, saúde, calendário, notificações) | 26/11/2026 | Concluído (Sprint 8) |
| M6 · MVP Enterprise (catálogo, agenda, solicitações, atendimento) | 26/11/2026 | Concluído (Sprint 8) |
| M7 · Versão 1.0 testada e implantada | 28 e 29/11/2026 | Concluído (teste em produção na Sprint 9) |
| M8 · Pitch final | 02/12/2026 | Preparação na Sprint 9 |

## 5. Sprints planejadas

Não há sprints planejadas depois da Sprint 9: a v1.0 está em produção e o projeto termina com o pitch (M8). A Sprint 9 foi uma mini sprint de cinco dias, entre o fim da Sprint 8 e o pitch.

## Questões em aberto

| ID | Questão | Encaminhamento |
|---|---|---|
| QA-01 | Data do pitch final | Resolvida: 02/12/2026 (M8) |
