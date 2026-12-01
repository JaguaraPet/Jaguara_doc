# ADR-019 · Telas que se atualizam: tempo real e consulta periódica

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 01/12/2026 |
| Autores | Ricardo Guilhen |
| Tarefa Jira | JAG-159 |

## Contexto

A [ADR-011](ADR-011-tempo-real-e-tarefas-assincronas.md) escolheu o Socket.IO para o chat e os "eventos de atualização". Na construção, o tempo real ficou só no chat e no aviso de pagamento confirmado na web Enterprise. As outras telas buscavam os dados ao abrir.

No ensaio do pitch (01/12/2026), o time viu o efeito:

- o pedido feito no app só aparecia na web Enterprise depois de F5;
- no app, a resposta da empresa só aparecia saindo da tela e voltando;
- o aviso chegava no celular e o número do sino subia, mas a lista de notificações continuava a mesma.

Faltando um dia para a banca, a mudança precisava ser pequena, segura e igual nas duas pontas.

## Decisão

1. **Tempo real só onde o segundo importa:** chat e aviso de pagamento confirmado continuam pelo Socket.IO.
2. **Consulta periódica nas listas:** as telas de pedidos, vendas, agenda, Hoje, pagamentos e notificações buscam de novo a cada 20 segundos enquanto estão abertas, pelo hook `useAtualizarSozinho`, que existe nos dois *frontends*.
3. **Sem gasto à toa:** na web, só busca com a aba à vista e busca de novo ao voltar para a aba. No app, só com a tela em foco e o app na frente, e busca de novo ao voltar para o app.
4. **Notificações:** além dos 20 segundos, a lista busca de novo quando o número do sino sobe, que é quando chega um push.
5. **Sem piscar:** a busca automática troca a lista sem voltar para "Carregando".

## Alternativas consideradas

- **Evento do Socket.IO para cada mudança (pedido criado, aceito, pago):** chega na hora, mas exige emitir eventos em cada serviço da API, salas por empresa e por tutor, reconexão no app em segundo plano e testes de tudo isso. Era grande demais para fazer com segurança antes da banca.
- **Puxar para atualizar (só manual):** já existia no app, mas depende de a pessoa lembrar, e a web não tem o gesto.
- **Server-Sent Events:** mais simples que o WebSocket, mas seria um segundo canal de tempo real ao lado do Socket.IO.

## Consequências

- Positiva: pedidos, respostas e avisos aparecem em até 20 segundos, sem F5 e sem sair da tela.
- Positiva: a mudança é a mesma em todas as telas e não mexe na API.
- Negativa: até 20 segundos de atraso, e mais chamadas à API (uma a cada 20 s por tela aberta). Com o número de empresas da v1.0, a carga é pequena; o teste de carga (TST-03) fica como referência.
- Revisão: com mais empresas, trocar as telas mais usadas (pedidos e Hoje) por eventos do Socket.IO, mantendo a consulta periódica como reserva.

## Notas

Complementa a ADR-011. Decidida e implementada em 01/12/2026, depois do ensaio do pitch.
