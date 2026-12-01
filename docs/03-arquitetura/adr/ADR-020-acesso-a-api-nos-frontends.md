# ADR-020 · Acesso à API e componentes nos frontends

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 17/11/2026 |
| Autores | Miguel Drozino, Nathan Rodrigues |
| Tarefa Jira | JAG-247, JAG-249, JAG-267 |

## Contexto

A [ADR-007](ADR-007-stack-frontend.md) escolheu React Native com Expo no app e React com Vite na web, e previa o TanStack Query para buscar os dados e uma biblioteca de componentes acessível na web. Na construção, o time seguiu outro caminho nesses dois pontos, e a ADR precisa dizer o que de fato está no código.

O contrato da API é o [`openapi.yaml`](../api/openapi.yaml), escrito antes do código ([ADR-003](ADR-003-padrao-de-documentacao.md)). O app e a web precisam da mesma identidade visual (Selvagem, com modo claro e escuro) e de acessibilidade (WCAG, com os resultados no TST-03).

## Decisão

1. **Cliente tipado pelo contrato:** cada *frontend* copia o `openapi.yaml` do Jaguara_doc e gera os tipos com o `openapi-typescript`. As chamadas usam o `openapi-fetch`, que confere em tempo de compilação o caminho, os parâmetros e a resposta de cada rota. Mudou o contrato, o `tsc` aponta cada tela afetada.
2. **Sem TanStack Query:** cada tela busca os dados com `useEffect` e um contador de versão (`setVersao`) para buscar de novo depois de salvar, ao voltar para a tela e na atualização automática ([ADR-019](ADR-019-telas-que-se-atualizam.md)). O que várias telas dividem (sessão, número do sino) fica num módulo com `useSyncExternalStore`.
3. **Componentes próprios:** web e app têm a própria biblioteca de componentes (botão, campo, cartão, abas, diálogo, etapas, alerta), com as cores da identidade em *tokens* iguais nas duas pontas e acessibilidade testada (papéis, rótulos e contraste).
4. **Erros e rede num lugar só:** o cliente da API trata a falta de rede (no app, com nova tentativa só para pedido que não saiu do aparelho ou que não altera dados) e devolve um problema no formato `problem+json`, o mesmo da API, para a tela mostrar a mensagem.

## Alternativas consideradas

- **TanStack Query:** cache, nova busca em foco e repetição prontos. O time preferiu menos dependências e menos conceitos para quatro pessoas aprenderem no prazo; o contador de versão resolveu os casos da v1.0.
- **Biblioteca pronta (MUI, Chakra, React Native Paper):** muitos componentes prontos, mas a identidade Selvagem pedia sobrescrever quase tudo, e o app e a web ficariam com bibliotecas diferentes.
- **Cliente gerado completo (orval, openapi-generator):** gera funções por rota, mas cria muito código e esconde a chamada; o `openapi-fetch` só tipa o `fetch`.

## Consequências

- Positiva: contrato e código não se separam sem o compilador avisar.
- Positiva: o mesmo jeito de buscar dados em todas as telas, fácil de ler.
- Positiva: visual e acessibilidade iguais no app e na web.
- Negativa: sem cache entre telas; voltar para uma tela busca de novo.
- Negativa: mais código próprio de componentes para manter.

## Notas

Altera em parte a ADR-007, no TanStack Query e na biblioteca de componentes. O caminho foi seguido desde a primeira tela (17/11/2026) e consolidado no padrão de telas de 23 e 24/11/2026. Registrada em 01/12/2026.
