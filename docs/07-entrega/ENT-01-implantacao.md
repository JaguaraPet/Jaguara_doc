# ENT-01 · Guia de implantação e operação

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | ENT-01 · Guia de implantação e operação |
| Versão | 1.5 |
| Status | Em revisão |
| Autores | Ricardo Guilhen, Micaela Dorneles |
| Data | 01/12/2026 |
| Tarefa Jira | JAG-77 |
| Padrão de referência | arc42, seção 7 (visão de implantação) |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 0.5 | 01/11/2026 | Ricardo Guilhen | Procedimentos previstos a partir da ADR-006. Validar após a criação do CapRover (JAG-31) e da esteira (JAG-32, JAG-42). |
| 1.0 | 01/12/2026 | Micaela Dorneles | Variáveis de ambiente da v1.0 (pagamento, push, Google Agenda, IA, arquivos), esteira real dos três repositórios, migrações, contas externas e verificação depois da implantação. |
| 1.1 | 27/11/2026 | Micaela Dorneles | Prévia e demonstração pública (seção 11); variáveis do cadastro seguro, da verificação em duas etapas, dos planos e do pagamento direto à empresa. |
| 1.2 | 01/12/2026 | Micaela Dorneles | Conta Mercado Pago do Jaguara configurada e trocada na administração (Recebimentos do Jaguara); as variáveis MP_* do servidor viram plano B. |
| 1.3 | 01/12/2026 | Nathan Rodrigues | Saem `GOOGLE_CLIENT_ID` e `GOOGLE_CLIENT_SECRET` e o retorno do Google Agenda: o UC-09 não usa credencial. |
| 1.4 | 01/12/2026 | Nathan Rodrigues | Variável BACKUP_DIARIO do backup diário com teste de restauração (RNF07, JAG-210). |
| 1.5 | 01/12/2026 | Ricardo Guilhen | Implantação como está na entrega: produção e prévia a partir da `main` (imagem do GHCR para API e worker, build no CapRover para web e app web), homologação desligada, APK na release; backup diário cifrado com restauração conferida todo dia e monitor do GitHub Actions a cada 5 minutos. |

## 1. Objetivo

Descrever como colocar o Jaguara no ar, atualizar versões, fazer backup e restaurar, e monitorar a operação.

## 2. Visão da implantação

| Peça | Onde roda | Imagem ou artefato |
|---|---|---|
| API | App `api` do CapRover | `ghcr.io/jaguarapet/jaguara-backend` (comando padrão `node dist/main`) |
| Worker (filas de e-mail, notificações e webhooks) | App `worker` do CapRover | A mesma imagem, com o comando `node dist/worker` |
| Web Enterprise e administração | App `web` do CapRover | `ghcr.io/jaguarapet/jaguara-web` (nginx com o build estático) |
| PostgreSQL 16 e Redis 7 | *One-click apps* do CapRover | — |
| Arquivos (documentos, laudos, fotos) | *Bucket* S3 compatível | — |
| App do tutor | Lojas ou link de instalação do Expo | Build do EAS (JAG-212) |

## 3. Pré-requisitos

| Item | Detalhe |
|---|---|
| VPS | Linux com Docker, 2 vCPU e 4 GB de RAM no mínimo |
| CapRover | Instalado na VPS, com domínio e certificado TLS automático |
| Domínios | `api.<dominio>`, `app.<dominio>` (web) e `homologacao.<dominio>` |
| Armazenamento S3 | *Bucket* de arquivos e *bucket* de backups |
| Contas externas | Veja a seção 5 |

## 4. Variáveis de ambiente

### 4.1 API e worker (app do CapRover)

| Variável | Exemplo ou formato | Obrigatória | Sem valor |
|---|---|---|---|
| `NODE_ENV` | `production` | Sim | — |
| `PORT` | `3000` | Não | 3000 |
| `DATABASE_URL` | `postgresql://jaguara:***@srv-captain--postgres:5432/jaguara` | Sim | — |
| `REDIS_URL` | `redis://:***@srv-captain--redis:6379` | Sim | — |
| `JWT_SECRET` | 48 bytes aleatórios em base64 | Sim | — |
| `JWT_EXPIRACAO_MINUTOS`, `SESSAO_INATIVIDADE_HORAS` | `15`, `4` | Não | 15 min e 4 h |
| `CHAVE_CRIPTOGRAFIA` | 32 bytes aleatórios em base64 (AES-256-GCM do CPF e das credenciais) | Sim | — |
| `S3_ENDPOINT`, `S3_REGIAO`, `S3_BUCKET`, `S3_ACCESS_KEY`, `S3_SECRET_KEY` | *Bucket* de arquivos | Sim | — |
| `EMAIL_PROVEDOR`, `EMAIL_REMETENTE`, `EMAIL_API_KEY` | `api`, `Jaguara <nao-responda@dominio>` e a chave do provedor | Sim | — |
| `SMTP_HOST`, `SMTP_PORTA` | Servidor SMTP, quando `EMAIL_PROVEDOR=smtp` (o Mailpit, em desenvolvimento) | Não | `localhost` e `1025` |
| `URL_WEB` | `https://app.<dominio>` (origem do CORS e base dos links de e-mail; o primeiro endereço da lista é o da Enterprise, usado no link do termo do cliente, `/termo/<código>`) | Sim | — |
| `URL_SITE` | `https://<dominio>` (endereço do site, usado no link e no QR Code do pet perdido) | Não | O primeiro `URL_WEB` sem o `app.` |
| `URL_APP` | `jaguara://` | Sim | — |
| `URL_API_PUBLICA` | `https://api.<dominio>` (webhook do pagamento e retorno do Mercado Pago) | Sim em produção | Webhook e conexão do Mercado Pago não funcionam fora do ambiente local |
| `MP_ACCESS_TOKEN`, `MP_WEBHOOK_SEGREDO` | Plano B das credenciais do Mercado Pago do Jaguara. O normal é configurar na administração, em **Recebimentos do Jaguara** (cifradas no banco; valem antes destas) | Não | Pagamentos e assinaturas simulados, aprovados na hora |
| `MP_CLIENT_ID`, `MP_CLIENT_SECRET` | Plano B do aplicativo de marketplace (OAuth das empresas), também configurável na administração. URL de retorno: `<URL_API_PUBLICA>/v1/recebimentos/mercado-pago/retorno` | Não | As empresas não conectam a conta e os tutores pagam no local |
| `MP_TAXA_PLATAFORMA` | Taxa inicial do Jaguara em cada pagamento às empresas, em %; a administração muda depois | Não | 0 |
| `MP_PAGADOR_TESTE` | Só no ambiente de teste do Mercado Pago: e-mail da compradora de teste, usado como pagador (lá, pagador e recebedor precisam ser contas de teste) | Não; vazio em produção | Vale o e-mail da conta |
| `EXIGIR_2FA_EMPRESA` | `true` em homologação e produção | Não | A segunda etapa fica opcional |
| `CONSULTA_CNPJ`, `GEOCODIFICADOR` | `simulada` / `simulado` só sem internet | Não | BrasilAPI (CNPJ e coordenadas do CEP) |
| `DEMONSTRACAO_HABILITADA`, `DEMONSTRACAO_HORAS`, `URL_TUTOR_WEB`, `URL_FORMULARIO_OPINIAO` | Ver a seção 11 | Não | Demonstração desligada |
| `PUSH_EXPO`, `EXPO_ACCESS_TOKEN` | `true` e o token do Expo | Não | O push vai só para o log |
| `BACKUP_DIARIO` | `true` só no worker | Não | Sem o backup diário do banco (RNF07): às 3h30 o worker guarda a cópia cifrada no armazenamento (`backups/jaguara-dia-DD.dump.enc`, 30 dias) e restaura num banco descartável para conferir; o resultado fica em Logs da administração |
| `GOOGLE_LOGIN_CLIENT_IDS` | IDs de cliente OAuth do app (Android, iOS e web), separados por vírgula | Não | Login com Google desligado (503) |
| `APPLE_CLIENT_ID` | Bundle ID do app (`br.com.jaguarapet.app`) | Não | Login com Apple desligado (503) |
| `ANTHROPIC_API_KEY`, `IA_MODELO`, `IA_LIMITE_DIARIO` | Chave e modelo do provedor de IA; limite de perguntas por dia | Não | Respostas simuladas do assistente |
| `PANTERA_PRECO_MENSAL` | `14.90` | Não | 14,90 |

Os valores vazios contam como não informados. Segredos ficam apenas nas variáveis do CapRover e nos *secrets* do GitHub, nunca no repositório; quem cadastra é o time.

### 4.2 Web e app

| Variável | Onde | Valor |
|---|---|---|
| `VITE_API_URL` | Variável `vars` do repositório da web (entra no build) | `https://api.<dominio>/v1` |
| `VITE_URL_APK` | Variável do app da web no CapRover (passa para o build pelo Dockerfile) | Link do APK do EAS para o botão "Baixar para Android" do site; sem ela, o site mostra "Android em breve" |
| `EXPO_PUBLIC_API_URL` | Perfil do EAS ou `.env` do app | `https://api.<dominio>/v1` |
| `EXPO_PUBLIC_MP_CHAVE_PUBLICA` | Perfil do EAS | Chave pública do Mercado Pago (tokenização do cartão) |
| `EXPO_PUBLIC_GOOGLE_CLIENT_ID_ANDROID`, `_IOS`, `_WEB` | Perfil do EAS | IDs de cliente OAuth do Google por plataforma; sem o da plataforma, o botão do Google não aparece |

### 4.3 Variáveis da esteira no GitHub

| Repositório | `vars` | `secrets` |
|---|---|---|
| Jaguara_backend | `CAPROVER_URL`, `CAPROVER_APP_API`, `CAPROVER_APP_WORKER` | `CAPROVER_APP_TOKEN_API`, `CAPROVER_APP_TOKEN_WORKER` |
| Jaguara_frontend_enterprise | `CAPROVER_URL`, `CAPROVER_APP_WEB`, `VITE_API_URL` | `CAPROVER_APP_TOKEN_WEB` |

Sem `CAPROVER_URL`, os jobs de imagem e implantação ficam pulados e não gastam minutos do GitHub Actions. Os ambientes `homologacao` e `producao` do GitHub guardam valores diferentes para cada um.

## 5. Contas externas

| Serviço | Para quê | Onde configurar |
|---|---|---|
| Mercado Pago | PIX e cartão (UC-44); webhook em `<URL_API_PUBLICA>/v1/webhooks/pagamentos` | Credenciais de teste em homologação e de produção na produção |
| Provedor de e-mail (API) | Confirmação de conta, recuperação de senha, convites e avisos | `EMAIL_API_KEY` e domínio do remetente verificado |
| Expo e EAS | Build do app e push | Projeto no EAS (`extra.eas.projectId`) e `EXPO_ACCESS_TOKEN` |
| Google Cloud | Login com Google (RF46) | Credenciais OAuth Android (pacote e SHA-1 do EAS), iOS (bundle ID) e web para o login; o Google Agenda (UC-09) não precisa de credencial |
| Apple Developer | Login com Apple (RF46) | Capacidade *Sign in with Apple* no bundle ID `br.com.jaguarapet.app` |
| Provedor de IA | Assistente do plano PANTERA | Chave e modelo nas variáveis da seção 4.1 |

## 6. Implantação

| Peça | Gatilho | Como chega à produção e à prévia |
|---|---|---|
| API e worker | Merge na `main` | A esteira de CD (GitHub Actions) publica a imagem `ghcr.io/jaguarapet/jaguara-backend:<sha>`; os apps `api`, `worker`, `previa-api` e `previa-worker` do CapRover passam a usar essa imagem (método "imagem" do CapRover, ou `npx caprover deploy --imageName`) |
| Web (site e Enterprise) | Merge na `main` | O CapRover constrói os apps `web` e `previa-web` a partir da `main` (Dockerfile que clona o repositório e roda `npm run build`), com `VITE_URL_APK` apontando para o APK da release |
| App do tutor na web | Merge na `main` | O CapRover constrói `tutor` e `previa-tutor` a partir da `main` (`expo export --platform web`), cada um com o `EXPO_PUBLIC_API_URL` do seu ambiente |
| App Android | Manual | `eas build --local --platform android --profile producao` e envio do APK para a release `v1.0.0` do repositório do app |

A homologação (`api-homologacao`, `worker-homologacao` e `web-homologacao`) está desligada, com 0 instâncias; o banco e os arquivos dela continuam guardados. Correções urgentes podem subir o branch do pull request na produção antes do merge; depois do merge, a produção volta a ser construída da `main`.

**Migrações do banco:** a API aplica as migrações pendentes sozinha ao subir (`prisma migrate deploy` antes de `node dist/main`), então uma versão nova nunca sobe com o banco atrasado. O worker usa a mesma imagem com o comando `node dist/worker` e não mexe no banco. Migração destrutiva exige backup imediatamente antes de implantar.

**Primeira implantação:** criar os apps `api`, `worker` e `web`; cadastrar as variáveis; implantar (a API cria as tabelas e os perfis ao subir). O seed de demonstração (`npm run prisma:seed`) não roda com `NODE_ENV=production`; dados reais entram pelo cadastro.

**Primeira conta de administração:** no contêiner da API, rode `node dist/criar-admin <e-mail> "<nome>"`. O comando cria a conta sem senha e imprime um link de uso único, válido por 2 horas, para a pessoa definir a própria senha na tela de redefinição; ninguém digita a senha de outra pessoa. Rodar de novo com o mesmo e-mail só gera um link novo. Pelo servidor: `docker exec -w /app $(docker ps -q -f name=<app>.) node dist/criar-admin admin@<dominio> "Administração Jaguara"`.

Implantação manual de emergência: `npx caprover deploy --appName api --imageName ghcr.io/jaguarapet/jaguara-backend:X.Y.Z`.

## 7. Verificação depois da implantação

1. `GET https://api.<dominio>/v1/health` responde `{"status":"ok"}`.
2. A web abre o login e entra com uma conta de empresa.
3. O app entra com uma conta de tutor e lista os pets.
4. Um PIX de teste em homologação muda para confirmado depois do webhook.
5. O worker aparece rodando no CapRover e a fila de e-mails não acumula falhas.

## 8. Backup e recuperação (RNF07)

| Item | Procedimento |
|---|---|
| Backup | `pg_dump` completo todo dia às 3h30 (horário de Brasília) no worker (`BACKUP_DIARIO=true`), cifrado com AES-256-GCM e guardado no armazenamento S3 como `backups/jaguara-dia-DD.dump.enc`: um arquivo por dia do mês, ou seja, 30 dias de cópias (JAG-210) |
| Teste de restauração | Todo dia, logo depois do backup: a cópia é restaurada no banco descartável `jaguara_restauracao` e as tabelas são conferidas; o resultado (BACKUP_FEITO ou BACKUP_FALHOU) aparece em Logs da administração |
| Restauração | 1. Parar API e worker; 2. criar banco vazio; 3. `pg_restore` do último backup; 4. `npx prisma migrate deploy`; 5. subir API e worker; 6. conferir `/v1/health` |
| Metas | RPO ≤ 24 h e RTO ≤ 4 h |

## 9. Monitoramento (RNF02)

| Item | Ferramenta | Alerta |
|---|---|---|
| Disponibilidade | GitHub Actions (`monitoramento.yml` no repositório do backend) a cada 5 minutos: API, site, Enterprise, app web e a prévia, com três tentativas por endereço (JAG-211) | Abre a issue "Fora do ar" no repositório (o GitHub avisa por e-mail) e fecha sozinha quando tudo volta |
| Erros da API | Logs JSON do CapRover e a tela Monitoramento e logs da administração (UC-25) | Taxa de 5xx acima de 1% em 5 minutos |
| Filas | Logs do worker | E-mails ou webhooks falhados acumulados |
| Disco e memória | Painel do CapRover | Uso acima de 80% |

## 10. Atualização de versões

1. Conferir as [notas de versão](ENT-04-notas-de-versao.md) e mesclar o pull request na `main` (CI verde).
2. Esperar a imagem da API na esteira de CD e apontar `api`, `worker`, `previa-api` e `previa-worker` para ela; implantar de novo `web`, `tutor`, `previa-web` e `previa-tutor`.
3. As migrações rodam sozinhas quando a API sobe.
4. Fazer a verificação da seção 7, na prévia e na produção.
5. Em caso de falha, apontar a API e o worker para a imagem anterior (o SHA do commit anterior) e reconstruir a web do commit anterior.

## 11. Prévia e demonstração pública

A prévia é um ambiente à parte, com a mesma versão da produção (recebe toda publicação junto com ela), e serve de demonstração pública (o link enviado a veterinários e a quem visita o site). Só tem dados fictícios.

| Peça | App do CapRover | Domínio | Como é construída |
|---|---|---|---|
| API | `previa-api` | `api.previa.<dominio>` | Deploy pelo Git: `backend/captain-definition` |
| Worker | `previa-worker` | sem domínio | O mesmo `backend/captain-definition`, com o comando `node dist/worker` |
| Site e Enterprise | `previa-web` | `previa.<dominio>` e `app.previa.<dominio>` | `web/captain-definition` |
| App do tutor na web | `previa-tutor` | `tutor.previa.<dominio>` | `app/captain-definition` (`Dockerfile.web`) |

Diferenças para a homologação:

- Banco `jaguara_previa`, Redis com o índice 2 e *bucket* `jaguara-arquivos-previa`.
- `DEMONSTRACAO_HABILITADA=true`: o botão "Experimentar a demonstração" cria uma clínica por visitante, que expira em `DEMONSTRACAO_HORAS` (48 h).
- `URL_WEB` com as três origens: `https://app.previa.<dominio>,https://previa.<dominio>,https://tutor.previa.<dominio>`.
- `URL_TUTOR_WEB=https://tutor.previa.<dominio>` liga o "Ver como tutor"; `URL_FORMULARIO_OPINIAO` mostra o "Dar minha opinião".
- `EXIGIR_2FA_EMPRESA=true`, como em produção; a clínica de demonstração fica de fora da obrigação.
- Sem `MP_CLIENT_ID`, as clínicas da demonstração recebem pelo gateway simulado.

O site e a Enterprise são o mesmo build: o domínio decide o que aparece. A web e o app na web descobrem a API pelo próprio domínio (`app.X` e `tutor.X` falam com `api.X`), então nenhuma variável de build é necessária.
