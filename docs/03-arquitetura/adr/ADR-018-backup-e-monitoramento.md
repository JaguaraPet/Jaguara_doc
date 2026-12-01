# ADR-018 · Backup com teste de restauração e monitoramento

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 29/11/2026 |
| Autores | Nathan Rodrigues |
| Tarefa Jira | JAG-210, JAG-211 |

## Contexto

Os requisitos pedem backup diário (RNF07) e 99% de disponibilidade (RNF02). A [ADR-006](ADR-006-hospedagem-e-implantacao.md) previa o backup em armazenamento externo, e o plano era o Oracle Object Storage, gratuito e em São Paulo. O Oracle recusou o cadastro por CPF (só CNPJ), e o time não tem orçamento para outro serviço pago (R07).

Um backup que nunca foi restaurado não prova nada, e um site fora do ar sem ninguém saber só aparece quando o usuário reclama.

## Decisão

1. **Backup diário no *worker*:** às 3h30 de Brasília, o `pg_dump` faz a cópia completa do banco, cifrada com AES-256-GCM e guardada no armazenamento de arquivos ([ADR-016](ADR-016-armazenamento-de-arquivos.md)) como `backups/jaguara-dia-DD.dump.enc`. O nome pelo dia do mês mantém as últimas 31 cópias sem limpeza extra.
2. **Teste de restauração diário:** logo depois, o *worker* baixa a cópia, decifra e restaura num banco descartável (`jaguara_restauracao`) para conferir que ela volta inteira.
3. **Registro:** o resultado do backup e da restauração vai para a auditoria, que a administração vê em Logs.
4. **Monitoramento:** um workflow do GitHub Actions consulta a cada 5 minutos a API, o site, a web Enterprise, o app web e a prévia, e abre a issue "Fora do ar" no repositório do backend quando algum não responde (o GitHub avisa por e-mail quem acompanha o repositório). Quando tudo volta, ele comenta e fecha a issue.
5. **Ligado por variável:** `BACKUP_DIARIO=true` no *worker* da produção e no da prévia.

## Alternativas consideradas

- **Backup do provedor da VPS (snapshot):** cópia da máquina inteira, mas sem teste de restauração do banco, sem cifra própria e restaurar volta tudo, não só os dados.
- **Serviço gerenciado de banco com backup automático:** o mais seguro, mas pago, fora do orçamento.
- **Monitor externo (UptimeRobot e parecidos):** pronto, mas o alerta ficaria numa conta pessoal; a issue no GitHub fica à vista do time e no histórico do projeto.

## Consequências

- Positiva: backup e restauração conferidos todo dia, com prova na auditoria.
- Positiva: queda percebida em até 5 minutos, com histórico nas issues.
- Negativa: a cópia fica na mesma VPS do banco. Se a VPS for perdida, o backup vai junto. Copiar para fora (outro S3 compatível) é o próximo passo assim que houver conta.
- Negativa: o monitor do GitHub Actions pode atrasar alguns minutos quando a fila do GitHub está cheia.

## Notas

Altera em parte a ADR-006, no trecho do backup externo. Backup e monitor ligados em 29/11/2026. Registrada em 01/12/2026.
