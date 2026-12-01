# ADR-017 · Notificações: push, e-mail e lembretes programados

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 19/11/2026 |
| Autores | Ricardo Guilhen, Nathan Rodrigues |
| Tarefa Jira | JAG-156, JAG-157, JAG-159 |

## Contexto

Lembrar o tutor é o coração do app (UC-31, RF32, RN37): dose de remédio, vacina, consulta, rotina, ração acabando, resposta da empresa a um pedido. A [ADR-011](ADR-011-tempo-real-e-tarefas-assincronas.md) escolheu o BullMQ num *worker* separado para tarefas atrasadas, mas não disse como o lembrete é guardado, por qual canal sai nem o que acontece numa falha.

Restrições:

- cada pessoa escolhe por tipo de compromisso o canal (celular, e-mail ou os dois) e até 5 horários de aviso;
- o lembrete precisa sobreviver a reinício do *worker* e a deploy;
- o app é distribuído como APK ([ADR-015](ADR-015-distribuicao-do-app-sem-lojas.md)), sem servidor de push próprio;
- o aviso também precisa aparecer na lista do sino, mesmo sem push.

## Decisão

1. **Lembrete é linha no banco:** cada aviso vira uma linha da tabela `notificacao` (`AGENDADA`, com data programada e canal), criada quando o compromisso nasce ou muda, e cancelada quando ele sai. O banco é a fonte da verdade, e o BullMQ só dá o ritmo.
2. **Disparo a cada minuto:** um job repetido do *worker* pega até 200 avisos vencidos, marca cada um como `ENVIADA` antes de mandar (para o push chegar com o aviso já na lista e para dois *workers* não mandarem o mesmo) e envia pelo canal.
3. **Push pelo Expo:** o *worker* chama o serviço de push do Expo, que entrega pelo FCM no Android (chave FCM V1 do projeto Firebase guardada no Expo). O aparelho registra o token ao entrar e o remove ao sair. O push leva o número de não lidas para o ícone do app e o botão "Lembrar em 15 min".
4. **E-mail pela fila:** o canal e-mail entra na fila de e-mails, que usa SMTP ou a API da Brevo, conforme a configuração do ambiente.
5. **Falhas:** até 5 tentativas com espera dobrada (1, 2, 4 e 8 minutos). Na quinta falha o aviso fica `FALHOU` e vai para a auditoria com nível de alerta.
6. **Lista do sino:** mostra os avisos recebidos nos últimos 30 dias e os próximos lembretes. A pessoa apaga um aviso ou todos os lidos, e a limpeza diária do *worker* apaga os avisos com mais de 30 dias.

## Alternativas consideradas

- **Job atrasado por aviso no BullMQ, sem tabela:** menos código, mas o lembrete some se o Redis for limpo, e mudar ou cancelar um compromisso exige achar os jobs certos.
- **Firebase Cloud Messaging direto:** sem depender do Expo, mas exige SDK e credenciais por plataforma no app e no servidor; o serviço do Expo já fala com o FCM e com o APNs.
- **SMS ou WhatsApp:** chegam a quem não abre o app, mas têm custo por mensagem (R07). O tipo `SMS` existe no modelo, mas a tela só oferece celular e e-mail.

## Consequências

- Positiva: o lembrete sobrevive a reinício e deploy, e mudar ou cancelar um compromisso refaz os avisos dele.
- Positiva: o mesmo aviso aparece no push, no e-mail e na lista do app, com o mesmo número no sino.
- Negativa: até 1 minuto de atraso entre a hora programada e o envio.
- Negativa: dependência do serviço de push do Expo; sem ele, o aviso continua na lista do app e no e-mail.
- Negativa: o app web (iPhone) não recebe push.

## Notas

Detalha a ADR-011 para as notificações. Disparo construído em 19/11/2026; a marcação antes do envio, a janela de 30 dias e o apagar entraram em 01/12/2026, depois do ensaio do pitch. Registrada em 01/12/2026.
