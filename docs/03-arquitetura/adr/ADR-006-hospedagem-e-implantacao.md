# ADR-006 · Hospedagem e implantação

| Campo | Valor |
|---|---|
| Status | Aceita; alterada em parte pelas [ADR-015](ADR-015-distribuicao-do-app-sem-lojas.md), [ADR-018](ADR-018-backup-e-monitoramento.md) e [ADR-023](ADR-023-ambientes-previa-e-producao.md) |
| Data | 01/11/2026 |
| Autores | Ricardo Guilhen |
| Tarefa Jira | JAG-38, JAG-39 |

## Contexto

O orçamento é reduzido (risco R07). O time avaliou o Microsoft Azure (JAG-7) e planejou um servidor com CapRover (JAG-31) e uma esteira de deploy (JAG-32, JAG-42). Os requisitos pedem disponibilidade de 99% (RNF02) e backup diário (RNF07).

## Decisão

Aplicações empacotadas em **contêineres Docker** e implantadas em uma **VPS gerenciada pelo CapRover** (API, *worker*, Redis e web), com **PostgreSQL** no mesmo provedor e backup diário automatizado em armazenamento externo. Dois ambientes: **homologação** (deploy automático a cada merge na `main`) e **produção** (deploy por *tag* de versão). O app mobile é distribuído pelo **Expo EAS** (builds de teste e lojas). O Azure fica como alternativa de crescimento, já que os contêineres rodam em qualquer provedor.

## Alternativas consideradas

- Azure App Service e Azure Database for PostgreSQL: serviços gerenciados e créditos para estudantes, mas custo recorrente maior depois dos créditos e mais configuração.
- Plataformas *serverless* (Vercel, Render): simples, mas com limites de *worker* em segundo plano e de conexões ao banco.

## Consequências

- Positiva: custo previsível e baixo; deploy com um comando a partir da CI.
- Positiva: portabilidade, pois os mesmos contêineres sobem localmente com Docker Compose.
- Negativa: o time administra a VPS (atualizações, monitoramento, backup).

## Notas

Proposta pela padronização; conferir com a avaliação de custos do JAG-7.

Aceita pelo time em 01/11/2026, na revisão das ADRs (JAG-39).

## Revisão em 29/11/2026 (entrega da v1.0)

A hospedagem ficou como decidida (contêineres no CapRover, numa VPS, com PostgreSQL, Redis e o armazenamento de arquivos S3 no mesmo servidor). A forma de implantar mudou na entrega:

| Ponto | Decidido em 01/11 | Como ficou | Por quê |
|---|---|---|---|
| Ambientes | Homologação e produção | **Produção** e **prévia** (demonstração pública com dados fictícios); a homologação foi desligada (0 instâncias, banco e arquivos guardados) | A prévia já cumpre o papel de conferir antes, com a mesma versão e o mesmo servidor da produção, e a VPS não comporta três ambientes |
| Gatilho da produção | *Tag* de versão | Cada merge na `main` vira uma imagem da API e do worker no GHCR (`ghcr.io/jaguarapet/jaguara-backend:<sha>`) pela esteira de CD; produção e prévia passam a usar a mesma imagem. A web e o app web são construídos pelo CapRover a partir da `main` | Na reta final as correções do teste em produção precisavam subir no mesmo dia; a `main` protegida por pull request e CI já garante o que a *tag* garantiria |
| App mobile | Expo EAS (lojas) | APK de produção gerado com `eas build --local` e publicado na release `v1.0.0` do repositório do app; no iPhone, o app web instalado pelo Safari na tela de início | A publicação nas lojas fica para depois da v1.0 |
| Backup | Diário em armazenamento externo | Diário às 3h30, cifrado (AES-256-GCM), no armazenamento S3 do servidor, com restauração conferida todo dia ([ENT-01](../../07-entrega/ENT-01-implantacao.md), seção 8) | Primeiro passo do RNF07; levar a cópia para fora do servidor é a próxima melhoria |
| Disponibilidade | Monitor externo | GitHub Actions a cada 5 minutos, com a issue "Fora do ar" aberta e fechada sozinha | Sem custo; o agendamento do GitHub tem intervalo mínimo de 5 minutos |

A esteira continua aceitando *tags* `vX.Y.Z` para gerar uma imagem com a versão, e a implantação manual de uma imagem anterior é o caminho de volta em caso de falha.
