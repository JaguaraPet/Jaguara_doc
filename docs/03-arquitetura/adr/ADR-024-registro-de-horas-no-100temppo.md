# ADR-024 · Registro de horas no 100Temppo

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 15/11/2026 |
| Autores | Ricardo Guilhen, Micaela Dorneles |
| Tarefa Jira | — (ferramenta do processo, fora do produto) |

## Contexto

O curso avalia a gestão do tempo de cada pessoa e do time, e a referência da disciplina era o Clockify. Até a Sprint 7 o time lançou as horas nele e encontrou problemas:

- o relatório do plano gratuito travava e cortava lançamentos (em 08/11/2026, o relatório do Miguel trouxe 50 de 61);
- o lançamento não se ligava sozinho às tarefas do Jira, então comparar estimado e gasto por tarefa era trabalho manual;
- o time combinou um limite diário de horas (5 h de segunda a quinta, 7 h na sexta, 12 h no fim de semana), e o Clockify não avisava quando alguém passava dele.

Esta é uma decisão de processo, não de arquitetura do produto, mas segue o mesmo formato porque muda como o time trabalha e como a banca confere o processo ([ADR-008](ADR-008-processo-de-desenvolvimento.md)).

## Decisão

1. **Ferramenta própria:** o time passou a lançar as horas no 100Temppo (`100temppo.vercel.app`), um app web feito para o processo do Jaguara, com acesso por convite.
2. **Ligado ao Jira:** as tarefas do projeto JAG são copiadas a cada 5 minutos, só para leitura, e todo apontamento fica ligado a uma tarefa `JAG-nn`.
3. **Limite combinado:** passar do limite diário pede uma justificativa, sem aprovação.
4. **Transparência:** todos veem as horas de todos, com relatórios por pessoa, tarefa, sprint e período, gráficos e PDF.
5. **Histórico preservado:** os lançamentos do Clockify foram importados mês a mês (CSV), ligados às tarefas pelo código.
6. **Mesmo processo de código:** o app segue o fluxo do Jaguara (branch, pull request com prévia e merge na `main`).

O funcionamento está no [GES-06](../../01-gestao/GES-06-processo-do-time.md), seção 8.

## Alternativas consideradas

- **Continuar no Clockify:** referência do curso e sem trabalho de construção, mas com o relatório cortado e sem a ligação com as tarefas.
- **Registro de trabalho (worklog) do próprio Jira:** liga à tarefa, mas o time não achou no plano gratuito os relatórios por pessoa e período de que precisava, nem o aviso do limite diário.
- **Planilha compartilhada:** simples, mas sem histórico de mudanças, sem limite e fácil de quebrar.

## Consequências

- Positiva: horas ligadas às tarefas, com estimado e gasto lado a lado e relatório completo.
- Positiva: o limite diário combinado fica à vista na hora de lançar.
- Negativa: mais um sistema para o time manter, fora do escopo do produto.
- Negativa: a banca conhece o Clockify, então o time precisa mostrar o 100Temppo e o histórico importado.

## Notas

Decidida pelo time em 15/11/2026, no fim da Sprint 7. Registrada em 01/12/2026.
