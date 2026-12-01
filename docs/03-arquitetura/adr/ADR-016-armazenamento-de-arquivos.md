# ADR-016 · Armazenamento de arquivos

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 16/11/2026 |
| Autores | Nathan Rodrigues |
| Tarefa Jira | JAG-149, JAG-235 |

## Contexto

A [ADR-005](ADR-005-banco-de-dados.md) decidiu guardar os arquivos (documentos, laudos, fotos do pet e da pessoa, comprovantes e termos assinados) em armazenamento de objetos compatível com S3, com o banco guardando só o endereço. Faltava decidir onde esse armazenamento roda e como o arquivo chega até ele.

Restrições:

- documentos de até 10 MB vindos do celular, muitas vezes em rede móvel;
- dados de saúde do pet e documentos do tutor, que não podem ficar públicos (ARQ-02);
- orçamento baixo (R07), sem conta em nuvem paga;
- a mesma VPS do CapRover ([ADR-006](ADR-006-hospedagem-e-implantacao.md)).

## Decisão

1. **Onde:** SeaweedFS com a interface S3, como um app do CapRover na mesma VPS, com um bucket por ambiente (`jaguara-arquivos` na produção e outro na prévia).
2. **Como o arquivo chega:** por URL assinada (AWS Signature V4) válida por 5 minutos. A API confere quem pede, assina a URL, e o aparelho envia e baixa direto do armazenamento. O arquivo não passa pela API.
3. **Acesso:** o bucket não é público. Toda leitura também usa URL assinada de curta duração, gerada depois de a API conferir a permissão (dono, responsável ou empresa com o escopo compartilhado).
4. **Porta:** a classe `Armazenamento` esconde o provedor, e qualquer serviço S3 (AWS S3, MinIO, Oracle) entra trocando as variáveis `S3_*`.

## Alternativas consideradas

- **MinIO:** a primeira escolha (16/11), com a mesma interface S3. Ficou o SeaweedFS, que roda como um único contêiner leve na VPS; como os dois falam S3, a troca não mexe no código.
- **AWS S3 ou Oracle Object Storage:** mais durável e fora da VPS, mas exige cartão (AWS) ou CNPJ (o Oracle não aceitou CPF).
- **Arquivo no banco (bytea) ou no disco da API:** sem serviço a mais, mas pesa o banco e o backup e prende a API a um único contêiner.

## Consequências

- Positiva: upload rápido e sem carregar a API, inclusive com 10 MB pela rede móvel.
- Positiva: troca de provedor sem mudar código.
- Negativa: os arquivos ficam na mesma VPS do resto. O backup cifrado do banco vai para o mesmo armazenamento ([ADR-018](ADR-018-backup-e-monitoramento.md)), então a perda da VPS leva os dois.
- Negativa: o SeaweedFS precisou de ajuste de volumes (`-volume.max=200`): com o padrão, os buckets de teste ocuparam os volumes e a produção recusou fotos.

## Notas

Detalha a ADR-005. Registrada em 01/12/2026.
