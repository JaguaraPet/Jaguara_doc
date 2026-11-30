# GES-06 · Processo do time

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | GES-06 · Processo do time: cerimônias, fluxo de trabalho, DoR e DoD |
| Versão | 1.2 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 01/11/2026 |
| Tarefa Jira | JAG-57 |
| Padrão de referência | Scrum Guide (2020) |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Registro do processo praticado desde a Sprint 1 e das definições de pronto. |
| 1.1 | 01/12/2026 | Ricardo Guilhen | Registro de horas no 100Temppo, app próprio do time, no lugar do Clockify a partir de 15/11/2026 (seções 7 e 8). |
| 1.2 | 01/12/2026 | Ricardo Guilhen | Papéis definidos pelo time: Micaela Dorneles *Product Owner*, Nathan Rodrigues *Tech Lead*, Ricardo Guilhen arquiteto de software e Miguel Drozino DevOps (QA-01 resolvida). |

## 1. Objetivo

Registrar como o time Jaguara planeja, executa e entrega trabalho, para que qualquer integrante saiba quando uma tarefa pode começar e quando ela está pronta. A justificativa das escolhas de processo de desenvolvimento (branches, CI e revisão) está na [ADR-008](../03-arquitetura/adr/ADR-008-processo-de-desenvolvimento.md).

## 2. Papéis

| Papel | Quem | Responsabilidade |
|---|---|---|
| *Product Owner* | Micaela Dorneles | Prioriza o backlog, aceita as entregas e representa o produto junto aos orientadores |
| *Tech Lead* | Nathan Rodrigues | Padrões de código, revisão técnica dos PRs e decisões técnicas do dia a dia |
| Arquiteto de software | Ricardo Guilhen | Arquitetura, ADRs, modelagem e contrato da API |
| DevOps | Miguel Drozino | Ambientes, implantação, monitoramento e backup |
| Time de desenvolvimento | Micaela Dorneles, Miguel Drozino, Nathan Rodrigues, Ricardo Guilhen | Planejam, executam e revisam as tarefas da sprint |

O time não tem Scrum Master dedicado; a facilitação das cerimônias é rotativa.

## 3. Sprints e cerimônias

| Cerimônia | Quando | Duração máxima | Saída |
|---|---|---|---|
| Planejamento da sprint | Quinta-feira de início da sprint | 1 h | Meta da sprint e tarefas na sprint do Jira |
| Alinhamento diário | Assíncrono, no grupo do time | — | Bloqueios registrados como status *impedido* |
| Revisão da sprint | Quinta-feira de fim da sprint | 30 min | Entregas demonstradas; tarefas não concluídas voltam ao backlog ou seguem para a próxima sprint |
| Retrospectiva | Logo após a revisão | 30 min | Uma ação de melhoria para a próxima sprint |
| Refinamento do backlog | Meio da sprint | 30 min | Tarefas da próxima sprint com DoR cumprida |

As sprints duram duas semanas, de quinta a quinta-feira, e são nomeadas "SCRUM Sprint N" no Jira.

## 4. Fluxo de trabalho no Jira

Projeto **JAG**, tipos de item **Tarefa** e **História**.

```mermaid
stateDiagram-v2
    [*] --> ag_desenvolvimento
    ag_desenvolvimento --> em_desenvolvimento: responsável inicia
    em_desenvolvimento --> impedido: bloqueio
    impedido --> em_desenvolvimento: bloqueio resolvido
    em_desenvolvimento --> ag_analise: pronto para revisão
    ag_analise --> em_analise: revisor inicia
    em_analise --> em_desenvolvimento: ajustes pedidos
    em_analise --> ag_deploy: aprovado (código)
    em_analise --> fechado: aprovado (documentação)
    ag_deploy --> fechado: implantado
    fechado --> [*]
```

| Status | Significado |
|---|---|
| ag. desenvolvimento | No backlog ou na sprint, ainda não iniciada |
| em desenvolvimento | Em execução pelo responsável |
| impedido | Bloqueada por dependência externa ou decisão pendente |
| ag. analise | Concluída pelo responsável, aguardando revisão |
| em analise | Em revisão por outro integrante |
| ag. deploy | Código aprovado aguardando implantação |
| fechado | Pronto segundo a DoD |

## 5. Definition of Ready (DoR)

Uma tarefa entra na sprint quando:

- [ ] tem título no infinitivo e descrição com objetivo e entregável;
- [ ] tem critérios de aceite verificáveis;
- [ ] as dependências estão concluídas ou na mesma sprint;
- [ ] cabe em uma sprint (caso contrário, é dividida);
- [ ] o padrão de referência está indicado, quando for documentação.

## 6. Definition of Done (DoD)

Uma tarefa vai para *fechado* quando:

- [ ] todos os critérios de aceite foram atendidos;
- [ ] passou por revisão de outro integrante (pull request aprovado);
- [ ] **código:** build e testes automatizados passando na CI, cobertura das regras de negócio tocadas e implantado em homologação;
- [ ] **documentação:** cumpre a [DoD da documentação](../_modelos/DoD-documentacao.md);
- [ ] o link do pull request ou do documento está na tarefa.

## 7. Estimativa

O time não usa *story points*. O tempo estimado é registrado na descrição da tarefa durante o planejamento, e o tempo gasto é lançado no 100Temppo (seção 8).

## 8. Registro de horas (100Temppo)

Até a Sprint 7 as horas eram lançadas no Clockify, que travava e cortava os relatórios. Em 15/11/2026 o time passou a usar o **100Temppo**, um app web próprio de apontamento de horas (`100temppo.vercel.app`), feito para o processo do Jaguara:

| O que faz | Como |
|---|---|
| Tarefas | Cópia das tarefas do Jira (projeto JAG), atualizada a cada 5 minutos, só leitura; cada apontamento fica ligado a uma tarefa `JAG-nn` |
| Apontamento | Início e fim ou duração, com edição livre e histórico de cada mudança; funciona no celular e sem internet (fila que envia quando a conexão volta) |
| Limite diário | 5 h de segunda a quinta, 7 h na sexta e 12 h no sábado e no domingo; passar do limite pede uma justificativa, sem aprovação |
| Transparência | Todos do time veem as horas de todos |
| Relatórios | Por pessoa, tarefa, sprint e período, com gráficos e exportação em PDF |
| Histórico | As horas do Clockify foram importadas mês a mês (CSV), ligadas às tarefas pelo código `JAG-nn` |

O acesso é por convite, com e-mail e senha. O app segue o mesmo fluxo de desenvolvimento do Jaguara: branch por mudança, pull request com prévia e merge na `main`.

## Questões em aberto

| ID | Questão | Encaminhamento |
|---|---|---|
| QA-01 | Quem exerce formalmente o papel de *Tech Lead* | Resolvida: papéis definidos pelo time na seção 2 (Micaela PO, Nathan Tech Lead, Ricardo arquiteto, Miguel DevOps) |
